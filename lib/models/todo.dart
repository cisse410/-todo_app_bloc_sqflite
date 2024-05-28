// ignore_for_file: public_member_api_docs, sort_constructors_first
class Todos {
  final String name;
  final DateTime createdAt;
  Todos({
    required this.name,
    required this.createdAt,
  });

  @override
  String toString() => 'Todos(name: $name, createdAt: $createdAt)';
}
