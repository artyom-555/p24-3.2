import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';

void registerCustomFontLicense() {
  LicenseRegistry.addLicense(() async* {
    yield LicenseEntryWithLineBreaks(
      ['Custom Font'],
      'Font license text must be replaced with the exact license supplied by the font author.',
    );
  });
}

void showAppLicenses(BuildContext context) {
  showLicensePage(context: context, applicationName: 'Dependency Lab');
}
