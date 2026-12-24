import 'package:collection/collection.dart' show IterableExtension;
import 'package:logging/logging.dart';
import 'package:meta/meta.dart';
import 'package:smtpd/src/mail_models.dart';
import 'package:smtpd/src/smtpd_base.dart';

final _logger = Logger('smtpd_commands');

typedef InProgressReader = Future<SmtpStatusMessage?> Function(String line);

/// The reply to a command, and how the connection continues after it.
sealed class const Result(final SmtpStatusMessage status);

class const ResultSuccess(super.status) extends Result;

class const ResultError(super.status) extends Result;

/// All following lines are passed to [readLine], until it returns a status.
class const ResultInProgress(
  super.status, {
  required final InProgressReader readLine,
}) extends Result;

class const ResultCloseConnection(super.status) extends Result;

abstract class SmtpCommand {
  String get name;
  String get description => '';
  @protected
  late SmtpServer server;
  String get syntax => '$name $description';

  void init(SmtpServer server) {
    this.server = server;
  }

  Future<Result> execute(SmtpClient client, String argument);
}

class CommandEhlo extends SmtpCommand {
  @override
  String get name => 'EHLO';

  @override
  Future<Result> execute(SmtpClient client, String argument) async {
    if (argument.isEmpty) {
      await client.writeCrLf('501 Syntax: EHLO hostname');
      return const ResultError(SmtpStatusMessage.errorSyntaxParameter);
    }
    client.remoteHostName = argument;
    await client.writeCrLf('250-${server.config.hostname}');
    await client.writeCrLf('250-8BITMIME');
    await client.writeCrLf('250-SMTPUTF8');
    await client.writeCrLf('250-${server.config.hostname}');
    return ResultSuccess(
      SmtpStatusMessage.successCompleted.withMessage('HELP'),
    );
  }
}

class CommandHelp extends SmtpCommand {
  @override
  String get name => 'HELP';

  @override
  Future<Result> execute(SmtpClient client, String argument) async {
    var code = SmtpStatusMessage.successCompleted;
    if (argument.isNotEmpty) {
      final command = server.commands.firstWhereOrNull(
        (element) => element.name == argument,
      );
      if (command != null) {
        return ResultSuccess(
          SmtpStatusMessage.successCompleted.withMessage(
            'Syntax: ${command.syntax}',
          ),
        );
      }
      code = SmtpStatusMessage.errorParameterNotImplemented;
    }
    final names = server.commands.map((e) => e.name).join(' ');
    return ResultSuccess(code.withMessage('Supported commands: $names'));
  }
}

class CommandQuit extends SmtpCommand {
  @override
  String get name => 'QUIT';

  @override
  Future<Result> execute(SmtpClient client, String argument) async =>
      ResultCloseConnection(
        SmtpStatusMessage.successServerClose.withMessage('Bye'),
      );
}

class CommandMail extends SmtpCommand {
  @override
  String get name => 'MAIL';

  @override
  String get description => 'MAIL FROM: <address>';

  @override
  Future<Result> execute(SmtpClient client, String argument) async {
    final syntaxError = ResultError(
      SmtpStatusMessage.errorSyntaxParameter.withMessage(
        'Syntax: MAIL FROM: <address>',
      ),
    );
    final arg = _stripCommandKeyword(argument, 'FROM:');
    if (arg == null || arg.isEmpty) {
      return syntaxError;
    }
    final (:address, :rest) = _readEmailAddress(arg);
    if (address == null) {
      return syntaxError;
    }
    _logger.info('From: {$address}');
    client.mailSetSender(address, params: _parseParams(rest));
    return const ResultSuccess(SmtpStatusMessage.successCompleted);
  }
}

Map<String, String> _parseParams(String arg) => {
  for (final param in arg.toUpperCase().split(' ').map((e) => e.split('=')))
    param.first: param.length == 2 ? param.last : '',
};

String? _stripCommandKeyword(String command, String keyword) {
  assert(keyword == keyword.toUpperCase());
  if (keyword.length > command.length) {
    return null;
  }
  if (command.substring(0, keyword.length).toUpperCase() == keyword) {
    return command.substring(keyword.length).trim();
  }
  return null;
}

({String? address, String rest}) _readEmailAddress(String arg) {
  final bracketIndex = arg.indexOf('>');
  if (!arg.startsWith('<') || bracketIndex < 0) {
    _logger.warning('Invalid argument to read email: $arg');
    return (address: null, rest: '');
  }
  return (
    address: arg.substring(1, bracketIndex),
    rest: arg.substring(bracketIndex + 1).trim(),
  );
}

class CommandRcpt extends SmtpCommand {
  @override
  String get name => 'RCPT';

  @override
  Future<Result> execute(SmtpClient client, String argument) async {
    final arg = _stripCommandKeyword(argument, 'TO:')!;
    final (:address, rest: _) = _readEmailAddress(arg);
    if (address == null) {
      return ResultError(
        SmtpStatusMessage.errorSyntaxParameter.withMessage(
          'Syntax: RCPT TO: <address>',
        ),
      );
    }
    final response = await client.mailHandler.verifyAddress(client, address);
    if (response.isSuccess) {
      client.mailAddRecipient(address);
      return ResultSuccess(response);
    }
    return ResultError(response);
  }
}

class CommandData extends SmtpCommand {
  @override
  String get name => 'DATA';

  @override
  Future<Result> execute(SmtpClient client, String argument) async {
    final data = StringBuffer();
    return ResultInProgress(
      SmtpStatusMessage.additionalDataRequired.withMessage(
        '354 End data with <CR><LF>.<CR><LF>',
      ),
      readLine: (line) async {
        if (line == '.') {
          _logger.fine('Finished reading data for mail.');
          return await client.mailFinished(data.toString());
        }
        data
          ..write(line.startsWith('.') ? line.substring(1) : line)
          ..write('\r\n');
        return null;
      },
    );
  }
}

class CommandRset extends SmtpCommand {
  @override
  String get name => 'RSET';

  @override
  Future<Result> execute(SmtpClient client, String argument) async {
    client.reset();
    return const ResultSuccess(SmtpStatusMessage.successCompleted);
  }
}
