import 'dart:convert';

class ProviderList {
  final List<ProviderItem> listado;
  ProviderList({required this.listado});

  factory ProviderList.fromJson(Map<String, dynamic> json) {
    final raw = json['Proveedores Listado'] ??
        json['Listado Proveedores'] ??
        json['Listado'] ??
        json['listado'] ??
        json['data'] ??
        json['results'] ??
        [];
    final list = raw is String ? _decodeList(raw) : raw;
    return ProviderList(
      listado: (list as List)
          .whereType<Map<String, dynamic>>()
          .map(ProviderItem.fromJson)
          .toList(),
    );
  }
}

class ProviderItem {
  final int? id;
  final String? nombre;
  final String? apellido;
  final String? mail;
  final String? estado;

  ProviderItem({this.id, this.nombre, this.apellido, this.mail, this.estado});

  factory ProviderItem.fromJson(Map<String, dynamic> json) {
    return ProviderItem(
      id: _asInt(json['provider_id'] ?? json['providerid'] ?? json['id']),
      nombre: json['provider_name']?.toString(),
      apellido: json['provider_last_name']?.toString(),
      mail: json['provider_mail']?.toString(),
      estado: json['provider_state']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'provider_id': id,
        'provider_name': nombre,
        'provider_last_name': apellido,
        'provider_mail': mail,
        'provider_state': estado,
      };
}

int? _asInt(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  if (v is double) return v.toInt();
  return int.tryParse(v.toString());
}

List<dynamic> _decodeList(String s) {
  try {
    final x = s.isEmpty ? '[]' : s;
    final parsed = jsonDecode(x);
    return parsed is List ? parsed : [];
  } catch (_) {
    return [];
  }
}