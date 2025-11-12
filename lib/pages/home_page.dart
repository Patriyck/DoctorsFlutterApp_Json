import 'package:flutter/material.dart';
import '../widgets/user_header_widget.dart';
import '../widgets/search_bar_widget.dart';
import '../widgets/service_card_widget.dart';
import '../widgets/specialty_chip_widget.dart';
import '../widgets/doctor_card_widget.dart';
import '../models/doctor.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Doctor> _doctors = DoctorData.getDoctors();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header - User Info
              UserHeaderWidget(
                name: "Tanvir Ahassan",
                location: "Mirpur, Dhaka",
                avatarPath: "assets/images/user.jpg",
                onNotificationTap: () {
                },
                onAvatarTap: () {
                },
              ),

              const SizedBox(height: 16),

              /// Search bar
              SearchBarWidget(
                hintText: "Search...",
                showFilterButton: true,
                onChanged: (value) {
                },
                onFilterTap: () {
                },
              ),

              const SizedBox(height: 20),

              /// Top service cards (Book Appointment & Video Consult)
              Row(
                children: [
                  Expanded(
                    child: ServiceCardWidget(
                      title: "Book Appointment",
                      imagePath: "assets/images/appoiment.jpg",
                      onTap: () {
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ServiceCardWidget(
                      title: "Instant Video Consult",
                      imagePath: "assets/images/video.jpg",
                      onTap: () {
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              /// Bottom service cards (Medicines, Lab Tests, Emergency)
              Row(
                children: [
                  Expanded(
                    child: ServiceCardWidget(
                      title: "Medicines",
                      imagePath: "assets/images/medicines.jpg",
                      height: 80,
                      onTap: () {
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ServiceCardWidget(
                      title: "Lab Tests",
                      imagePath: "assets/images/lab.jpeg",
                      height: 80,
                      onTap: () {
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ServiceCardWidget(
                      title: "Emergency",
                      imagePath: "assets/images/emergency.jpg",
                      height: 80,
                      onTap: () {
                      },
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              /// Specialities Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text(
                    "Specialities most relevant to you",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              /// Horizontal scrollable specialties
              SizedBox(
                height: 110,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    SpecialtyChipWidget(
                      title: "Eye Specialist",
                      iconPath: "assets/images/eye.png",
                      backgroundColor: const Color(0xFFB2EBF2),
                      onTap: () {

                      },
                    ),
                    SpecialtyChipWidget(
                      title: "Dentist",
                      iconPath: "assets/images/dentist.png",
                      backgroundColor: const Color(0xFFB2DFDB),
                      onTap: () {

                      },
                    ),
                    SpecialtyChipWidget(
                      title: "Cardiologist",
                      iconPath: "assets/images/heart.png",
                      backgroundColor: const Color(0xFFF8BBD0),
                      onTap: () {

                      },
                    ),
                    SpecialtyChipWidget(
                      title: "Pulmonologist",
                      iconPath: "assets/images/lungs.png",
                      backgroundColor: const Color(0xFFC5CAE9),
                      onTap: () {

                      },
                    ),
                    SpecialtyChipWidget(
                      title: "Physician",
                      iconPath: "assets/images/heart.png",
                      backgroundColor: const Color(0xFFFFCCBC),
                      onTap: () {

                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 24),

              /// Specialists Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Specialists",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      // Navigare la lista completă
                    },
                    child: const Text(
                      "View all >",
                      style: TextStyle(
                        color: Color(0xFF00897B),
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              /// Horizontal scrollable doctors list
              SizedBox(
                height: 200,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _doctors.length,
                  itemBuilder: (context, index) {
                    final doctor = _doctors[index];
                    return DoctorCardWidget(
                      name: doctor.name,
                      specialty: doctor.specialty,
                      imagePath: doctor.imagePath,
                      isFavorite: doctor.isFavorite,
                      onTap: () {
                        Navigator.pushNamed(context, '/doctor');
                      },
                      onFavoriteChanged: (isFavorite) {
                        setState(() {
                          _doctors[index] = doctor.copyWith(isFavorite: isFavorite);
                        });
                      },
                    );
                  },
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
