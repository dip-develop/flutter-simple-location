import 'package:built_value/serializer.dart';
import 'package:built_value/standard_json_plugin.dart';

import 'location_accuracy.dart';
import 'location_data.dart';
import 'location_settings.dart';

part 'serializers.g.dart';

@SerializersFor([LocationAccuracy, LocationData, LocationSettings])
final Serializers _baseSerializers = _$_serializers;

/// Serializers configured with the standard JSON plugin for wire formats.
final Serializers standardSerializers =
    (_baseSerializers.toBuilder()..addPlugin(StandardJsonPlugin())).build();
