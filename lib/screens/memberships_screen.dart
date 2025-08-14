import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MembershipsScreen extends StatelessWidget {
  const MembershipsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final plans = [
      {
        'title': 'Plan Básico',
        'price': '\$20/mes',
        'description': 'Acceso ilimitado a las áreas de entrenamiento básico.',
        'color': Colors.blueAccent,
      },
      {
        'title': 'Plan Premium',
        'price': '\$50/mes',
        'description':
            'Incluye clases grupales, zona de pesas y cardio avanzado.',
        'color': Colors.purpleAccent,
      },
      {
        'title': 'Plan VIP',
        'price': '\$80/mes',
        'description': 'Acceso total, entrenador personal y spa incluido.',
        'color': Colors.orangeAccent,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: Text(
          'Membresías',
          style: GoogleFonts.poppins(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: ListView.builder(
          itemCount: plans.length,
          itemBuilder: (context, index) {
            final plan = plans[index];
            return Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              margin: const EdgeInsets.symmetric(vertical: 10),
              elevation: 4,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      plan['color'] as Color,
                      (plan['color'] as Color).withOpacity(0.6),
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        plan['title'] as String,
                        style: GoogleFonts.poppins(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        plan['price'] as String,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                          color: Colors.yellow[200],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        plan['description'] as String,
                        style: GoogleFonts.poppins(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.9),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: plan['color'] as Color,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        onPressed: () {
                          // Aquí solo simulamos acción visual
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'Has seleccionado el ${plan['title']}',
                                style: GoogleFonts.poppins(),
                              ),
                              backgroundColor: plan['color'] as Color,
                            ),
                          );
                        },
                        child: Text(
                          'Seleccionar',
                          style:
                              GoogleFonts.poppins(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
