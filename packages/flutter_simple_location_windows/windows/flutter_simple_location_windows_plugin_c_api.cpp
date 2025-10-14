#include "include/flutter_simple_location_windows/flutter_simple_location_windows_plugin_c_api.h"

#include <flutter/plugin_registrar_windows.h>

#include "flutter_simple_location_windows_plugin.h"

void FlutterSimpleLocationWindowsPluginCApiRegisterWithRegistrar(
    FlutterDesktopPluginRegistrarRef registrar) {
  flutter_simple_location_windows::FlutterSimpleLocationWindowsPlugin::RegisterWithRegistrar(
      flutter::PluginRegistrarManager::GetInstance()
          ->GetRegistrar<flutter::PluginRegistrarWindows>(registrar));
}
