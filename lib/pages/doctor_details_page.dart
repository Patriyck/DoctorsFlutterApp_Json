import 'package:flutter/material.dart';
import '../widgets/info_item_widget.dart';
import '../widgets/tab_item_widget.dart';
import '../widgets/day_chip_widget.dart';
import '../widgets/time_slot_widget.dart';
import '../widgets/timing_item_widget.dart';
import '../widgets/location_item_widget.dart';

class DoctorDetailsPage extends StatelessWidget {
  const DoctorDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Cardiologist",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.w500),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.star_border, color: Colors.black),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// Doctor Profile Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage("assets/images/doctor_f.png"),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Dr. Emma Kathrin",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          "Cardiologist",
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        const Text(
                          "MBBS",
                          style: TextStyle(color: Colors.grey, fontSize: 14),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          children: const [
                            InfoItemWidget(
                              icon: Icons.star,
                              value: "4.3",
                              label: "Rating & Review",
                              color: Colors.amber,
                            ),
                            SizedBox(width: 20),
                            InfoItemWidget(
                              icon: Icons.work_outline,
                              value: "14",
                              label: "Years of work",
                              color: Colors.blue,
                            ),
                            SizedBox(width: 20),
                            InfoItemWidget(
                              icon: Icons.people_outline,
                              value: "125",
                              label: "No. of patients",
                              color: Colors.green,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            /// Tab Bar
            Container(
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.grey.shade300),
                ),
              ),
              child: Row(
                children: const [
                  TabItemWidget(title: "Info", isSelected: true),
                  TabItemWidget(title: "History", isSelected: false),
                  TabItemWidget(title: "Review", isSelected: false),
                ],
              ),
            ),

            const SizedBox(height: 16),

            /// Appointment Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFE0F2F1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          "In-Clinic Appointment",
                          style: TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          "৳1,000",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Color(0xFF00897B),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Evercare Hospital Ltd.",
                          style: TextStyle(
                            color: Color(0xFF00897B),
                            fontSize: 13,
                          ),
                        ),
                        InkWell(
                          onTap: () {},
                          child: const Text(
                            "2 More clinic",
                            style: TextStyle(
                              color: Color(0xFF00BCD4),
                              fontSize: 12,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Bashundhara, Dhaka",
                      style: TextStyle(color: Colors.black54, fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "20 mins or less wait time",
                      style: TextStyle(color: Colors.black54, fontSize: 12),
                    ),
                    const SizedBox(height: 16),

                    /// Day Selection
                    Row(
                      children: const [
                        DayChipWidget(
                          day: "Today",
                          slots: "(No Slot)",
                          isSelected: false,
                        ),
                        SizedBox(width: 8),
                        DayChipWidget(
                          day: "Tomorrow",
                          slots: "(20 Slot)",
                          isSelected: true,
                        ),
                        SizedBox(width: 8),
                        DayChipWidget(
                          day: "17 Oct",
                          slots: "(14 Slot)",
                          isSelected: false,
                        ),
                      ],
                    ),

                    const SizedBox(height: 16),

                    /// Time Slots
                    Row(
                      children: const [
                        TimeSlotWidget(time: "06:00 - 06:30"),
                        SizedBox(width: 8),
                        TimeSlotWidget(time: "06:30 - 07:00"),
                        SizedBox(width: 8),
                        TimeSlotWidget(time: "07:00 - 07:30"),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            /// Timing Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Timing",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: const [
                      Expanded(
                        child: TimingItemWidget(
                          day: "Monday",
                          time: "09:00 AM - 05:00 PM",
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: TimingItemWidget(
                          day: "Tuesday",
                          time: "09:00 AM - 05:00 PM",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            /// Location Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Location",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Expanded(
                        child: LocationItemWidget(
                          area: "Sholbag",
                          hospital: "BSMMU - Bangladesh",
                        ),
                      ),
                      SizedBox(width: 16),
                      Expanded(
                        child: LocationItemWidget(
                          area: "Boshundhara",
                          hospital: "Evercare Hospital Ltd.",
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}