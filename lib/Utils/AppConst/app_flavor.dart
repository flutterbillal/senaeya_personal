/// Detects which store this build was compiled for.
/// Set via --dart-define=APP_FLAVOR=playstore|huawei|samsung
/// at build time, or falls back to 'playstore'.
class AppFlavor {
  // Injected at build time via --dart-define
  static const String _flavor =
      String.fromEnvironment('APP_FLAVOR', defaultValue: 'playstore');

  static bool get isPlayStore => _flavor == 'playstore';
  static bool get isHuawei => _flavor == 'huawei';
  static bool get isSamsung => _flavor == 'samsung';
  static bool get isXiaomi => _flavor == 'xiaomi';
  static bool get isHonor => _flavor == 'honor';

  static String get name => _flavor;

  /// Returns the correct Android store URL for this flavor
  static String get androidStoreUrl {
    switch (_flavor) {
      case 'huawei':
        return 'https://appgallery.huawei.com/app/C116338049';
      case 'samsung':
        return 'https://galaxystore.samsung.com/detail/com.fahadalfayez.senaeya';
      case 'playstore':
      default:
        return 'https://play.google.com/store/apps/details?id=com.fahadalfayez.senaeya';
    }
  }

  static const String iosStoreUrl =
      'https://apps.apple.com/app/senaeya-الصناعية/id6756404472';
}
