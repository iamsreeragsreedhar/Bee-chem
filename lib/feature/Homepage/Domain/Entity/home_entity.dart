class HomeEntity {
  final String name;
  final String address;
  final String contact_number;
  final String status;
  final List<role_details> role;

  HomeEntity({
    required this.name,
    required this.address,
    required this.contact_number,
    required this.status,
    required this.role,
  });
}

class role_details {
  final int id;
  final String role;

  role_details({required this.id, required this.role});
}
