import '../components/config.provider.dart';
import 'package:get/get.dart';

class SettingsController extends GetxController {
  RxString serverAddress = "".obs;
  @override
  void onInit() {
    super.onInit();
    load();
  }
  final ConfigProvider provider = ConfigProvider();
  Future<void> load() async {
    String? s = await provider.getServer();
    if(s != null) serverAddress.value = s;
  }
  Future<void> setServer(String server) async {
    await provider.setServer(server);
  }
}