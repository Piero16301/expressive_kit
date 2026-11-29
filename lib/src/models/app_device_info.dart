import 'package:equatable/equatable.dart';

/// {@template app_device_info}
/// Modelo de datos para la información del dispositivo.
/// {@endtemplate}
class AppDeviceInfo extends Equatable {
  /// {@macro app_device_info}
  const AppDeviceInfo({
    required this.id,
    this.platform,
    this.versionRelease,
    this.osBuild,
    this.securityPatch,
    this.model,
    this.brand,
    this.architecture,
    this.processor,
    this.cpuCores,
    this.physicalRamMb,
    this.availableRamMb,
    this.isLowRamDevice,
    this.isPhysicalDevice,
  });

  /// Crea una instancia de [AppDeviceInfo] a partir de un [Map].
  factory AppDeviceInfo.fromJson(Map<String, dynamic> json) {
    return AppDeviceInfo(
      id: json['id'] as String? ?? '',
      platform: json['platform'] as String?,
      versionRelease: json['versionRelease'] as String?,
      osBuild: (json['osBuild'] as num? ?? json['sdkInt'] as num?)?.toInt(),
      securityPatch: json['securityPatch'] as String?,
      model: json['model'] as String?,
      brand: json['brand'] as String?,
      architecture: json['architecture'] as String?,
      processor: json['processor'] as String?,
      cpuCores: (json['cpuCores'] as num?)?.toInt(),
      physicalRamMb:
          (json['physicalRamMb'] as num? ?? json['physicalRamSize'] as num?)
              ?.toInt(),
      availableRamMb:
          (json['availableRamMb'] as num? ?? json['availableRamSize'] as num?)
              ?.toInt(),
      isLowRamDevice: json['isLowRamDevice'] as bool?,
      isPhysicalDevice: json['isPhysicalDevice'] as bool?,
    );
  }

  /// Crea un [Map] a partir de una instancia de [AppDeviceInfo],
  /// omitiendo los campos con valor `null` para mantener limpio Firestore.
  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      if (platform != null) 'platform': platform,
      if (versionRelease != null) 'versionRelease': versionRelease,
      if (osBuild != null) 'osBuild': osBuild,
      if (securityPatch != null) 'securityPatch': securityPatch,
      if (model != null) 'model': model,
      if (brand != null) 'brand': brand,
      if (architecture != null) 'architecture': architecture,
      if (processor != null) 'processor': processor,
      if (cpuCores != null) 'cpuCores': cpuCores,
      if (physicalRamMb != null) 'physicalRamMb': physicalRamMb,
      if (availableRamMb != null) 'availableRamMb': availableRamMb,
      if (isLowRamDevice != null) 'isLowRamDevice': isLowRamDevice,
      if (isPhysicalDevice != null) 'isPhysicalDevice': isPhysicalDevice,
    };
  }

  /// Crea una copia de este [AppDeviceInfo] con los campos actualizados.
  AppDeviceInfo copyWith({
    String? id,
    String? platform,
    String? versionRelease,
    int? osBuild,
    String? securityPatch,
    String? model,
    String? brand,
    String? architecture,
    String? processor,
    int? cpuCores,
    int? physicalRamMb,
    int? availableRamMb,
    bool? isLowRamDevice,
    bool? isPhysicalDevice,
  }) {
    return AppDeviceInfo(
      id: id ?? this.id,
      platform: platform ?? this.platform,
      versionRelease: versionRelease ?? this.versionRelease,
      osBuild: osBuild ?? this.osBuild,
      securityPatch: securityPatch ?? this.securityPatch,
      model: model ?? this.model,
      brand: brand ?? this.brand,
      architecture: architecture ?? this.architecture,
      processor: processor ?? this.processor,
      cpuCores: cpuCores ?? this.cpuCores,
      physicalRamMb: physicalRamMb ?? this.physicalRamMb,
      availableRamMb: availableRamMb ?? this.availableRamMb,
      isLowRamDevice: isLowRamDevice ?? this.isLowRamDevice,
      isPhysicalDevice: isPhysicalDevice ?? this.isPhysicalDevice,
    );
  }

  /// ID único del dispositivo.
  final String id;

  /// Plataforma del sistema operativo (`wearos`, `android`, `ios`, `windows`, `macos`, `linux`).
  final String? platform;

  /// Versión del sistema operativo.
  final String? versionRelease;

  /// Número de compilación o nivel de API del sistema operativo (p. ej. `sdkInt` en Android/WearOS o `buildNumber` en Windows).
  final int? osBuild;

  /// Parche de seguridad (principalmente Android/WearOS).
  final String? securityPatch;

  /// Modelo o nombre del dispositivo.
  final String? model;

  /// Marca o fabricante del dispositivo.
  final String? brand;

  /// Arquitectura de CPU (p. ej. `arm64-v8a`, `arm64`, `x86_64`).
  final String? architecture;

  /// Nombre o identificador del procesador / hardware.
  final String? processor;

  /// Cantidad de núcleos de CPU.
  final int? cpuCores;

  /// Tamaño de la memoria RAM física en megabytes (MB).
  final int? physicalRamMb;

  /// Tamaño de la memoria RAM disponible en megabytes (MB).
  final int? availableRamMb;

  /// Indica si el dispositivo es de gama baja / poca RAM.
  final bool? isLowRamDevice;

  /// Indica si el dispositivo es físico.
  final bool? isPhysicalDevice;

  @override
  List<Object?> get props => [
    id,
    platform,
    versionRelease,
    osBuild,
    securityPatch,
    model,
    brand,
    architecture,
    processor,
    cpuCores,
    physicalRamMb,
    availableRamMb,
    isLowRamDevice,
    isPhysicalDevice,
  ];
}
