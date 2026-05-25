// 1. Model untuk menampung data Menu/Layanan Barbershop

class BarberService {
  final String id;
  final String name;
  final int price;

  BarberService({required this.id, required this.name, required this.price});
}

// 2. Model untuk menampung data Kapster/Barber
class BarberStaff {
  final String id;
  final String name;

  BarberStaff({required this.id, required this.name});
}
