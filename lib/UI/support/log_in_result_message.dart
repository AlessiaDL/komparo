import 'package:flutter/widgets.dart';
import 'package:komparo/UI/behaviors/app_localizations.dart';
import 'package:komparo/model/support/log_in_result.dart';

String logInResultMessage(BuildContext context, LogInResult result) {
  final key = switch (result) {
    LogInResult.logged => null,
    LogInResult.errorWrongCredentials => 'error_wrong_credentials',
    LogInResult.errorEmailAlreadyInUse => 'error_email_already_in_use',
    LogInResult.errorCredentialAlreadyInUse =>
      'error_credential_already_in_use',
    LogInResult.errorWeakPassword => 'error_weak_password',
    LogInResult.errorInvalidEmail => 'error_invalid_email',
    LogInResult.errorNetwork => 'error_network',
    LogInResult.errorTooManyRequests => 'error_too_many_requests',
    LogInResult.errorUnknown => 'error_unknown',
  };
  if (key == null) return '';
  return AppLocalizations.of(context)!.translate(key);
}
