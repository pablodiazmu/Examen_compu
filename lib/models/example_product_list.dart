class ExampleProductList {
  final List<Listado> listado;

  ExampleProductList({required this.listado});

  factory ExampleProductList.fromJson(Map<String, dynamic> json) {
    final list = (json['Listado'] ?? json['listado'] ?? json['data'] ?? json['results'] ?? []) as List;
    return ExampleProductList(
      listado: list.map((e) => Listado.fromJson(e as Map<String, dynamic>)).toList(),
    );
  }

  Map<String, dynamic> toJson() => {
        'listado': listado.map((e) => e.toJson()).toList(),
      };
}

class Listado {
  final int? id;
  final String? nombre;
  final double? precio;
  final String? imagen;
  final String? descripcion;
  final String? estado;

  Listado({
    this.id,
    this.nombre,
    this.precio,
    this.imagen,
    this.descripcion,
    this.estado,
  });

  factory Listado.fromJson(Map<String, dynamic> json) {
    return Listado(
      id: _asInt(json['product_id'] ?? json['id']),
      nombre: (json['product_name'] ?? json['nombre'])?.toString(),
      precio: _asDouble(json['product_price'] ?? json['precio']),
      imagen: (json['product_image'] ?? json['imagen'])?.toString(),
      descripcion: (json['product_description'] ?? json['descripcion'])?.toString(),
      estado: (json['product_state'] ?? json['estado'])?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
        'product_id': id,
        'product_name': nombre,
        'product_price': precio,
        'product_image': imagen,
        'product_description': descripcion,
        'product_state': estado,
      };
}

int? _asInt(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  if (v is double) return v.toInt();
  return int.tryParse(v.toString());
}

double? _asDouble(dynamic v) {
  if (v == null) return null;
  if (v is double) return v;
  if (v is int) return v.toDouble();
  return double.tryParse(v.toString());
}