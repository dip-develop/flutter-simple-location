#ifndef FLUTTER_PLUGIN_FLUTTER_SIMPLE_LOCATION_WINDOWS_PLUGIN_H_
#define FLUTTER_PLUGIN_FLUTTER_SIMPLE_LOCATION_WINDOWS_PLUGIN_H_

#include <flutter/method_channel.h>
#include <flutter/plugin_registrar_windows.h>

#include <memory>

namespace flutter_simple_location_windows {

class FlutterSimpleLocationWindowsPlugin : public flutter::Plugin {
 public:
  static void RegisterWithRegistrar(flutter::PluginRegistrarWindows *registrar);

  FlutterSimpleLocationWindowsPlugin();

  virtual ~FlutterSimpleLocationWindowsPlugin();

  // Disallow copy and assign.
  FlutterSimpleLocationWindowsPlugin(const FlutterSimpleLocationWindowsPlugin&) = delete;
  FlutterSimpleLocationWindowsPlugin& operator=(const FlutterSimpleLocationWindowsPlugin&) = delete;

  // Called when a method is called on this plugin's channel from Dart.
  void HandleMethodCall(
      const flutter::MethodCall<flutter::EncodableValue> &method_call,
      std::unique_ptr<flutter::MethodResult<flutter::EncodableValue>> result);
};

}  // namespace flutter_simple_location_windows

#endif  // FLUTTER_PLUGIN_FLUTTER_SIMPLE_LOCATION_WINDOWS_PLUGIN_H_
