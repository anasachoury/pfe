class SoilData {
  final double moisture;
  final double temperature;
  final double pH;
  final double ec;

  SoilData({
    required this.moisture,
    required this.temperature,
    required this.pH,
    required this.ec,
  });

  factory SoilData.fromJson(Map<String, dynamic> json) {
    return SoilData(
      moisture: (json['moisture'] as num).toDouble(),
      temperature: (json['temperature'] as num).toDouble(),
      pH: (json['pH'] as num).toDouble(),
      ec: (json['ec'] as num).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'moisture': moisture,
      'temperature': temperature,
      'pH': pH,
      'ec': ec,
    };
  }
}

class EnvironmentData {
  final double temperature;
  final int humidity;
  final int pressure;
  final int lightIntensity;
  final int uvIndex;

  EnvironmentData({
    required this.temperature,
    required this.humidity,
    required this.pressure,
    required this.lightIntensity,
    required this.uvIndex,
  });

  factory EnvironmentData.fromJson(Map<String, dynamic> json) {
    return EnvironmentData(
      temperature: (json['temperature'] as num).toDouble(),
      humidity: json['humidity'] as int,
      pressure: json['pressure'] as int,
      lightIntensity: json['lightIntensity'] as int,
      uvIndex: json['uvIndex'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'temperature': temperature,
      'humidity': humidity,
      'pressure': pressure,
      'lightIntensity': lightIntensity,
      'uvIndex': uvIndex,
    };
  }
}

class WaterData {
  final int tankLevel;
  final double flowRate;
  final double pH;
  final int tds;

  WaterData({
    required this.tankLevel,
    required this.flowRate,
    required this.pH,
    required this.tds,
  });

  factory WaterData.fromJson(Map<String, dynamic> json) {
    return WaterData(
      tankLevel: json['tankLevel'] as int,
      flowRate: (json['flowRate'] as num).toDouble(),
      pH: (json['pH'] as num).toDouble(),
      tds: json['tds'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'tankLevel': tankLevel,
      'flowRate': flowRate,
      'pH': pH,
      'tds': tds,
    };
  }
}

class PlantData {
  final int height;
  final double canopyTemperature;
  final int chlorophyllIndex;
  final int leafWetness;

  PlantData({
    required this.height,
    required this.canopyTemperature,
    required this.chlorophyllIndex,
    required this.leafWetness,
  });

  factory PlantData.fromJson(Map<String, dynamic> json) {
    return PlantData(
      height: json['height'] as int,
      canopyTemperature: (json['canopyTemperature'] as num).toDouble(),
      chlorophyllIndex: json['chlorophyllIndex'] as int,
      leafWetness: json['leafWetness'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'height': height,
      'canopyTemperature': canopyTemperature,
      'chlorophyllIndex': chlorophyllIndex,
      'leafWetness': leafWetness,
    };
  }
}

class PestsData {
  final bool movementDetected;
  final String? imageCaptureUrl;

  PestsData({
    required this.movementDetected,
    this.imageCaptureUrl,
  });

  factory PestsData.fromJson(Map<String, dynamic> json) {
    return PestsData(
      movementDetected: json['movementDetected'] as bool,
      imageCaptureUrl: json['imageCaptureUrl'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'movementDetected': movementDetected,
      'imageCaptureUrl': imageCaptureUrl,
    };
  }
}

class SensorReading {
  final String id;
  final DateTime timestamp;
  final SoilData soil;
  final EnvironmentData environment;
  final WaterData water;
  final PlantData plant;
  final PestsData pests;

  SensorReading({
    required this.id,
    required this.timestamp,
    required this.soil,
    required this.environment,
    required this.water,
    required this.plant,
    required this.pests,
  });

  factory SensorReading.fromJson(Map<String, dynamic> json) {
    return SensorReading(
      id: json['_id'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      soil: SoilData.fromJson(json['soil'] as Map<String, dynamic>),
      environment: EnvironmentData.fromJson(json['environment'] as Map<String, dynamic>),
      water: WaterData.fromJson(json['water'] as Map<String, dynamic>),
      plant: PlantData.fromJson(json['plant'] as Map<String, dynamic>),
      pests: PestsData.fromJson(json['pests'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'timestamp': timestamp.toIso8601String(),
      'soil': soil.toJson(),
      'environment': environment.toJson(),
      'water': water.toJson(),
      'plant': plant.toJson(),
      'pests': pests.toJson(),
    };
  }
}
