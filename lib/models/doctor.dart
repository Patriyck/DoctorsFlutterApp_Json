/// Model pentru Doctor
class Doctor {
  final String id;
  final String name;
  final String specialty;
  final String imagePath;
  final double rating;
  final int yearsOfExperience;
  final int numberOfPatients;
  final bool isFavorite;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.imagePath,
    this.rating = 0.0,
    this.yearsOfExperience = 0,
    this.numberOfPatients = 0,
    this.isFavorite = false,
  });

  /// Copie cu modificări (pentru state management)
  Doctor copyWith({
    String? id,
    String? name,
    String? specialty,
    String? imagePath,
    double? rating,
    int? yearsOfExperience,
    int? numberOfPatients,
    bool? isFavorite,
  }) {
    return Doctor(
      id: id ?? this.id,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      imagePath: imagePath ?? this.imagePath,
      rating: rating ?? this.rating,
      yearsOfExperience: yearsOfExperience ?? this.yearsOfExperience,
      numberOfPatients: numberOfPatients ?? this.numberOfPatients,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

/// Date mock pentru doctori
class DoctorData {
  static List<Doctor> getDoctors() {
    return [
      Doctor(
        id: '1',
        name: 'Dr. John Smith',
        specialty: 'General Practitioner',
        imagePath: 'assets/images/doctor1.jpg',
        rating: 4.5,
        yearsOfExperience: 10,
        numberOfPatients: 200,
      ),
      Doctor(
        id: '2',
        name: 'Dr. Alex Brown',
        specialty: 'General Practitioner',
        imagePath: 'assets/images/doctor2.jpeg',
        rating: 4.2,
        yearsOfExperience: 8,
        numberOfPatients: 150,
      ),
      Doctor(
        id: '3',
        name: 'Dr. Emma Kathrin',
        specialty: 'Cardiologist',
        imagePath: 'assets/images/doctor_f.png',
        rating: 4.3,
        yearsOfExperience: 14,
        numberOfPatients: 125,
      ),
    ];
  }
}