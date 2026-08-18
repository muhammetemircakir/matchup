import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../constants/app/app_constants.dart';

extension ImagePathExtension on String {
  String get toSVG => '${ApplicationConstants.SVG_ASSET_PATH}$this.svg';
}

extension ImagePngPathExtension on String {
  String get toPNG => '${ApplicationConstants.IMAGE_ASSET_PATH}$this.png';
  String get toIconsPNG => '${ApplicationConstants.IMAGE_ICON_ASSET_PATH}$this.png';
  String get toJPG => '${ApplicationConstants.IMAGE_ASSET_PATH}$this.jpg';
  String get toJPEG => '${ApplicationConstants.IMAGE_ASSET_PATH}$this.jpeg';
  String get toAssets => '${ApplicationConstants.IMAGE_ASSET_PATH}$this';
  String get toAssetsVideoImages => '${ApplicationConstants.VIDEO_IMAGES_ASSET_PATH}$this';
}
extension VideoPathExtension on String? {
  String get toPathVideo => '${ApplicationConstants.VIDEO_ASSET_PATH}$this';
}
extension SoundPathExtension on String? {
  String get toPathTool => '${ApplicationConstants.SOUND_ASSET_PATH}$this';
  String get toMp3 => '${ApplicationConstants.SOUND_ASSET_PATH}$this.mp3';
  String get toWav => '${ApplicationConstants.SOUND_ASSET_PATH}$this.wav';
}

extension LottiesPathExtension on String? {
  String get toLottie=> '${ApplicationConstants.LOTTIE_ASSET_PATH}$this.json';
}

extension StringExtention on String {
  String getFirstWords(String? sentence, int wordCounts) {
    try {
      return sentence!.split(" ").sublist(0, wordCounts).join(" ");
    } catch (e) {
      return sentence!;
    }
  }
}

extension EnglishTranslation on String {
  String get trEn => Get.translations["${"en"}_${"US"}"]![this]!;
}
