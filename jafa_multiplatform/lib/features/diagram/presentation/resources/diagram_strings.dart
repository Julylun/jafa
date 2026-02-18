import 'package:flutter/widgets.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../l10n/app_localizations.dart';

export '../../../../l10n/app_localizations.dart'; // Export để các file khác có thể dùng type AppLocalizations nếu cần

// Export để các file khác có thể dùng type AppLocalizations nếu cần
// export 'package:flutter_gen/gen_l10n/app_localizations.dart';

// Giữ nguyên extension này để không phải sửa code ở các Widget
extension DiagramStringsExt on BuildContext {
  AppLocalizations get strings => AppLocalizations.of(this)!;
}
