/// https://tools.ietf.org/html/rfc3463
class const MailSystemStatusCodes._(
  final String classCode,
  final String subjectCode,
  final String detailCode, {
  final String message = '',
}) {
  static const success = MailSystemStatusCodes._(classSuccess, other, other);
  static const errorNotAcceptingNetworkMessages = MailSystemStatusCodes._(
    classPermanentFailure,
    routingMailSystemStatus,
    '2',
  );
  static const errorNetworkMisc = MailSystemStatusCodes._(
    classPermanentFailure,
    routingOther,
    other,
  );
  static const failureBadDestinationAddress = MailSystemStatusCodes._(
    classPermanentFailure,
    '1',
    '1',
    message: 'Bad destination address.',
  );

  static const classSuccess = '2';
  static const classPersistentTransientError = '4';
  static const classPermanentFailure = '5';

  static const routingMailSystemStatus = '3';
  static const routingOther = '4';

  static const other = '0';

  /// Only contains the given [message], never [MailSystemStatusCodes.message].
  @override
  String toString({String? message}) =>
      '$classCode.$subjectCode.$detailCode'
      '${message == null ? '' : ' $message'}';

  String toSmtpResponse() => '$classCode$subjectCode$detailCode $message';

  bool get isSuccess => classCode == classSuccess;

  MailSystemStatusCodes withMessage(String message) => MailSystemStatusCodes._(
    classCode,
    subjectCode,
    detailCode,
    message: message,
  );
}
