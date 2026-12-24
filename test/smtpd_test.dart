import 'dart:convert';
import 'dart:io';

import 'package:smtpd/smtpd.dart';
import 'package:test/test.dart';

void main() {
  test('receives a mail and answers each command', () async {
    final handler = _RecordingMailHandler();
    final replies = await _talk(handler, [
      'NOPE',
      'EHLO',
      'EHLO client.example.com',
      'HELP MAIL',
      'HELP',
      'MAIL FROM:',
      'MAIL FROM:<sender@example.com> SIZE=100 BODY=8BITMIME',
      'RCPT TO:<unknown@example.com>',
      'RCPT TO:<a@example.com>',
      'rcpt to:<b@example.com>',
      'RCPT to:<b@example.com>',
      'DATA',
      'Subject: Hi',
      '',
      '..leading dot',
      '.',
      'MAIL FROM:<second@example.com>',
      'RSET',
      'QUIT',
    ]);
    expect(replies, [
      '220 mail.example.com dart smtpd',
      '500 Error: command "NOPE" not recognized',
      '501 Syntax: EHLO hostname',
      '501 ',
      '250-mail.example.com',
      '250-8BITMIME',
      '250-SMTPUTF8',
      '250-mail.example.com',
      '250 HELP',
      '250 Syntax: MAIL MAIL FROM: <address>',
      '250 Supported commands: EHLO HELP EHLO QUIT MAIL RCPT DATA RSET',
      '501 Syntax: MAIL FROM: <address>',
      '250 OK',
      '550 mailbox not found',
      '250 OK',
      '500 Error: command "rcpt" not recognized',
      '250 OK',
      '354 354 End data with <CR><LF>.<CR><LF>',
      '250 OK',
      '250 OK',
      '250 OK',
      '221 Bye',
    ]);
    expect(handler.mails, const [
      MailObject(
        envelope: MailEnvelope(
          sender: 'sender@example.com',
          params: {'SIZE': '100', 'BODY': '8BITMIME'},
          recipient: ['a@example.com', 'b@example.com'],
        ),
        content: 'Subject: Hi\r\n\r\n.leading dot\r\n',
      ),
    ]);
  });
}

Future<List<String>> _talk(MailHandler handler, List<String> lines) async {
  final free = await ServerSocket.bind(InternetAddress.loopbackIPv4, 0);
  final port = free.port;
  await free.close();
  final server = SmtpServer(
    SmtpConfig(
      address: InternetAddress.loopbackIPv4,
      port: port,
      hostname: 'mail.example.com',
    ),
    mailHandler: handler,
  );
  // Never completes, the server runs until the end of the process.
  server.start().ignore();
  late final Socket socket;
  for (var attempt = 0; ; attempt++) {
    try {
      socket = await Socket.connect(InternetAddress.loopbackIPv4, port);
      break;
    } on SocketException {
      if (attempt >= 50) {
        rethrow;
      }
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
  }
  socket.add(utf8.encode(lines.map((line) => '$line\r\n').join()));
  final replies = await utf8.decoder
      .bind(socket)
      .transform(const LineSplitter())
      .toList();
  socket.destroy();
  return replies;
}

class _RecordingMailHandler extends MailHandler {
  final List<MailObject> mails = [];

  @override
  Future<SmtpStatusMessage> verifyAddress(
    SmtpClient client,
    String address,
  ) async => address.startsWith('unknown')
      ? SmtpStatusMessage.errorMailboxUnavailable
      : SmtpStatusMessage.successCompleted;

  @override
  Future<SmtpStatusMessage> handleMail(
    SmtpClient client,
    MailObject mailObject,
  ) async {
    mails.add(mailObject);
    return SmtpStatusMessage.successCompleted;
  }
}
