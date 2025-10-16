class CategoryList {
  final List<CategoryItem> listado;
  CategoryList({required this.listado});

  factory CategoryList.fromJson(Map<String, dynamic> json) {
    final list = (json['Listado'] ?? json['listado'] ?? json['data'] ?? json['results'] ?? []) as List;
    return CategoryList(listado: list.map((e) => CategoryItem.fromJson(e as Map<String, dynamic>)).toList());
  }
}

class CategoryItem {
  final int? id;
  final String? nombre;
  final String? estado;

  CategoryItem({this.id, this.nombre, this.estado});

  factory CategoryItem.fromJson(Map<String, dynamic> json) {
    return CategoryItem(
      id: _asInt(json['category_id'] ?? json['id']),
      nombre: json['category_name']?.toString(),
      estado: json['category_state']?.toString(),
    );
  }

  Map<String, dynamic> toJson() => {
    'category_id': id,
    'category_name': nombre,
    'category_state': estado,
  };
}

int? _asInt(dynamic v) {
  if (v == null) return null;
  if (v is int) return v;
  if (v is double) return v.toInt();
  return int.tryParse(v.toString());
}