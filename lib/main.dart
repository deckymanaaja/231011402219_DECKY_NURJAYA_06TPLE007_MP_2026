import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Workshop Kampus',
      theme: ThemeData(
        fontFamily: 'Roboto',
      ),
      home: const WorkshopPage(),
    );
  }
}

class WorkshopPage extends StatelessWidget {
  const WorkshopPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF4F7FE),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Workshop Kampus",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xff4A90E2),
                Color(0xff6A5AE0),
              ],
            ),
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Workshop Populer Di Universitas Pamulang",
            style: TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            "Tingkatkan skill dan pengalamanmu bersama workshop kampus",
            style: TextStyle(
              fontSize: 15,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 25),

          workshopCard(
            context,
            title: "Workshop Flutter",
            date: "10 Mei 2026",
            location: "Lab Komputer",
            quota: "30 Peserta",
            color1: const Color(0xff6A5AE0),
            color2: const Color(0xff8E7CFF),
            icon: Icons.phone_android,
          ),

          const SizedBox(height: 20),

          workshopCard(
            context,
            title: "Workshop UI/UX",
            date: "15 Mei 2026",
            location: "Aula Kampus",
            quota: "50 Peserta",
            color1: const Color(0xffFF8A65),
            color2: const Color(0xffFFB74D),
            icon: Icons.design_services,
          ),

          const SizedBox(height: 20),

          workshopCard(
            context,
            title: "Workshop AI",
            date: "20 Mei 2026",
            location: "Ruang Seminar",
            quota: "40 Peserta",
            color1: const Color(0xff26A69A),
            color2: const Color(0xff66BB6A),
            icon: Icons.smart_toy,
          ),
        ],
      ),
    );
  }

  Widget workshopCard(
    BuildContext context, {
    required String title,
    required String date,
    required String location,
    required String quota,
    required Color color1,
    required Color color2,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(25),
        gradient: LinearGradient(
          colors: [color1, color2],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: [
          BoxShadow(
            color: color1.withOpacity(0.4),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              CircleAvatar(
                radius: 25,
                backgroundColor: Colors.white.withOpacity(0.2),
                child: Icon(
                  icon,
                  color: Colors.white,
                  size: 28,
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          infoRow(Icons.calendar_today, date),
          const SizedBox(height: 10),

          infoRow(Icons.location_on, location),
          const SizedBox(height: 10),

          infoRow(Icons.people, quota),

          const SizedBox(height: 25),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {

                // POP UP KONFIRMASI
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),

                      title: const Text("Konfirmasi"),

                      content: const Text(
                        "Apakah anda yakin ingin mendaftar?",
                      ),

                      actions: [

                        // TOMBOL TIDAK
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: const Text("Tidak"),
                        ),

                        // TOMBOL YA
                        ElevatedButton(
                          onPressed: () {

                            Navigator.pop(context);

                            // POP UP BERHASIL
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),

                                  title: const Text(
                                    "Pendaftaran Berhasil 🎉",
                                  ),

                                  content: Text(
                                    "Kamu berhasil mendaftar $title",
                                  ),

                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },
                                      child: const Text("OK"),
                                    ),
                                  ],
                                );
                              },
                            );
                          },

                          child: const Text("Ya"),
                        ),
                      ],
                    );
                  },
                );
              },

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: color1,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),

              child: const Text(
                "Daftar Sekarang",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(
          icon,
          color: Colors.white,
          size: 20,
        ),

        const SizedBox(width: 10),

        Text(
          text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
          ),
        ),
      ],
    );
  }
}