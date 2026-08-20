import 'package:shared_preferences/shared_preferences.dart';

class ConfigProvider{


  final asyncPrefs = SharedPreferencesAsync();
  Future<String?> getServer() async {
    return await asyncPrefs.getString("server");
  }
  Future<void> setServer(String server) async {
    await asyncPrefs.setString("server", server);
  }
  deleteServer() async {
    await asyncPrefs.remove("server");
  }

}
