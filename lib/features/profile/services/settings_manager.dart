import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../core/providers/storage_providers.dart';

class SettingsManager {
  final SharedPreferences _prefs;

  SettingsManager(this._prefs);

  // --- Profile Visibility ---
  bool get privateProfile => _prefs.getBool('private_profile') ?? false;
  Future<void> setPrivateProfile(bool value) => _prefs.setBool('private_profile', value);

  bool get searchPrivacy => _prefs.getBool('search_privacy') ?? false;
  Future<void> setSearchPrivacy(bool value) => _prefs.setBool('search_privacy', value);

  // --- Social Permissions ---
  bool get allowComments => _prefs.getBool('allow_comments') ?? true;
  Future<void> setAllowComments(bool value) => _prefs.setBool('allow_comments', value);

  bool get filterMyComments => _prefs.getBool('filter_my_comments') ?? false;
  Future<void> setFilterMyComments(bool value) => _prefs.setBool('filter_my_comments', value);

  bool get filterOthersComments => _prefs.getBool('filter_others_comments') ?? false;
  Future<void> setFilterOthersComments(bool value) => _prefs.setBool('filter_others_comments', value);

  bool get showSimilarProducts => _prefs.getBool('show_similar_products') ?? true;
  Future<void> setShowSimilarProducts(bool value) => _prefs.setBool('show_similar_products', value);

  bool get videoPinDownloads => _prefs.getBool('video_pin_downloads') ?? false;
  Future<void> setVideoPinDownloads(bool value) => _prefs.setBool('video_pin_downloads', value);

  bool get autoplayVideos => _prefs.getBool('autoplay_videos') ?? true;
  Future<void> setAutoplayVideos(bool value) => _prefs.setBool('autoplay_videos', value);

  // --- Privacy & Data ---
  bool get useInfoFromSites => _prefs.getBool('ads_use_info_sites') ?? true;
  Future<void> setUseInfoFromSites(bool value) => _prefs.setBool('ads_use_info_sites', value);

  bool get usePartnerInfo => _prefs.getBool('ads_use_partner_info') ?? true;
  Future<void> setUsePartnerInfo(bool value) => _prefs.setBool('ads_use_partner_info', value);

  bool get adsAboutPinterest => _prefs.getBool('ads_about_pinterest') ?? true;
  Future<void> setAdsAboutPinterest(bool value) => _prefs.setBool('ads_about_pinterest', value);

  bool get activityForAdsReporting => _prefs.getBool('ads_activity_reporting') ?? true;
  Future<void> setActivityForAdsReporting(bool value) => _prefs.setBool('ads_activity_reporting', value);

  bool get sharingInfoWithPartners => _prefs.getBool('ads_share_partners') ?? true;
  Future<void> setSharingInfoWithPartners(bool value) => _prefs.setBool('ads_share_partners', value);

  bool get adsOffPinterest => _prefs.getBool('ads_off_pinterest') ?? true;
  Future<void> setAdsOffPinterest(bool value) => _prefs.setBool('ads_off_pinterest', value);

  bool get useDataToTrainCanvas => _prefs.getBool('genai_train_canvas') ?? true;
  Future<void> setUseDataToTrainCanvas(bool value) => _prefs.setBool('genai_train_canvas', value);

  // --- Security ---
  bool get twoFactorAuth => _prefs.getBool('two_factor_auth') ?? false;
  Future<void> setTwoFactorAuth(bool value) => _prefs.setBool('two_factor_auth', value);

  bool get logInWithGoogle => _prefs.getBool('login_google') ?? true;
  Future<void> setLogInWithGoogle(bool value) => _prefs.setBool('login_google', value);
}

final settingsManagerProvider = Provider<SettingsManager>((ref) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return SettingsManager(prefs);
});
