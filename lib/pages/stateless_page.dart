import 'package:flutter/material.dart';
import '../widgets/bubble_background.dart';
import 'stateful_page.dart';

class StatelessPage extends StatelessWidget {
  const StatelessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: BubbleBackground(
        child: SafeArea(
          child: Column(
            children: [
              // ── Widget 1: AppBar Custom (Row + Icon + Text) ──────────
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Home icon button
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: const Color(0xFF3D5AF1),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.home_rounded,
                        color: Colors.white,
                        size: 26,
                      ),
                    ),
                    // Title
                    const Text(
                      'Stateless Page',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF1A237E),
                        letterSpacing: 0.5,
                      ),
                    ),
                    // Favorite icon
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.7),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: const Color(0xFF3D5AF1).withOpacity(0.2),
                        ),
                      ),
                      child: const Icon(
                        Icons.favorite_border_rounded,
                        color: Color(0xFF3D5AF1),
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // ── Widget 2: Icon dekoratif (Container + Icon) ──────────
              Container(
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.8),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF3D5AF1).withOpacity(0.2),
                      blurRadius: 20,
                      spreadRadius: 4,
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.menu_book_rounded,
                  color: Color(0xFF3D5AF1),
                  size: 40,
                ),
              ),

              const SizedBox(height: 24),

              // ── Widget 3: Card utama (Container + Text) ──────────────
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 40),
                padding: const EdgeInsets.symmetric(
                  horizontal: 32,
                  vertical: 22,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFF3D5AF1),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF3D5AF1).withOpacity(0.4),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: const Text(
                  'Medicine',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 26,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const SizedBox(height: 28),

              // ── Widget 4: Info Row (Row + Icon + Text) ───────────────
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 40),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.info_outline_rounded,
                      color: Color(0xFF3D5AF1),
                      size: 20,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'This is a Stateless Page',
                      style: TextStyle(
                        fontSize: 14,
                        color: Color(0xFF5C6BC0),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 10),

              // ── Widget 5: Deskripsi (Text) ───────────────────────────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 50),
                child: Text(
                  'UI bersifat statis. Tidak menggunakan state atau setState().',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: const Color(0xFF3D5AF1).withOpacity(0.7),
                    height: 1.5,
                  ),
                ),
              ),

              const SizedBox(height: 32),

              // ── Widget 6 & 7: Tombol Like & Next (ElevatedButton) ────
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40),
                child: Row(
                  children: [
                    // Like button
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.favorite_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                        label: const Text(
                          'Like',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFE53935),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 4,
                          shadowColor: const Color(0xFFE53935).withOpacity(0.4),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    // Next → navigasi ke StatefulPage
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const StatefulPage(),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3D5AF1),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 4,
                          shadowColor: const Color(0xFF3D5AF1).withOpacity(0.4),
                        ),
                        child: const Text(
                          'Next',
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(),

              // ── Widget 8: Chip info bawah ────────────────────────────
              Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Chip(
                  avatar: const Icon(
                    Icons.lock_outline_rounded,
                    size: 16,
                    color: Color(0xFF3D5AF1),
                  ),
                  label: const Text(
                    'No state used here',
                    style: TextStyle(
                      color: Color(0xFF3D5AF1),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  backgroundColor: Colors.white.withOpacity(0.8),
                  side: BorderSide(
                    color: const Color(0xFF3D5AF1).withOpacity(0.2),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
