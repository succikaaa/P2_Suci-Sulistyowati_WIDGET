import 'package:flutter/material.dart';
import '../widgets/bubble_background.dart';

class StatefulPage extends StatefulWidget {
  const StatefulPage({super.key});

  @override
  State<StatefulPage> createState() => _StatefulPageState();
}

class _StatefulPageState extends State<StatefulPage> {
  // ── State variables ──────────────────────────────────────────
  int _counter = 0;
  bool _liked = false;
  bool _darkMode = false;
  String _selectedLabel = 'Medicine';

  final List<String> _labels = ['Medicine', 'Surgery', 'Pediatric', 'Cardio'];

  // ── State methods ────────────────────────────────────────────
  void _incrementCounter() {
    setState(() => _counter++);
  }

  void _decrementCounter() {
    setState(() {
      if (_counter > 0) _counter--;
    });
  }

  void _toggleLike() {
    setState(() => _liked = !_liked);
  }

  void _toggleDarkMode() {
    setState(() => _darkMode = !_darkMode);
  }

  void _resetAll() {
    setState(() {
      _counter = 0;
      _liked = false;
      _selectedLabel = 'Medicine';
    });
  }

  // ── Build ────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final Color cardColor = _darkMode
        ? const Color(0xFF1A2E6B)
        : const Color(0xFF3D5AF1);
    final Color textColor = _darkMode ? Colors.white : const Color(0xFF1A237E);
    final Color subTextColor = _darkMode
        ? Colors.white.withOpacity(0.6)
        : const Color(0xFF5C6BC0);

    final Widget content = SafeArea(
      child: Column(
        children: [
          // ── Widget 1: AppBar Custom (Row + Icon + Text) ──────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Back button
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF3D5AF1),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                  ),
                ),
                // Title
                Text(
                  'Stateful Page',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: textColor,
                    letterSpacing: 0.5,
                  ),
                ),
                // Dark mode toggle
                GestureDetector(
                  onTap: _toggleDarkMode,
                  child: Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: _darkMode
                          ? Colors.white.withOpacity(0.15)
                          : Colors.white.withOpacity(0.7),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: const Color(0xFF3D5AF1).withOpacity(0.2),
                      ),
                    ),
                    child: Icon(
                      _darkMode
                          ? Icons.light_mode_rounded
                          : Icons.dark_mode_rounded,
                      color: const Color(0xFF3D5AF1),
                      size: 24,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const Spacer(),

          // ── Widget 2: ListView horizontal kategori ───────────────
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 24),
              itemCount: _labels.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (context, index) {
                final bool isSelected = _labels[index] == _selectedLabel;
                return GestureDetector(
                  onTap: () {
                    setState(() => _selectedLabel = _labels[index]);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xFF3D5AF1)
                          : Colors.white.withOpacity(0.6),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(
                          0xFF3D5AF1,
                        ).withOpacity(isSelected ? 0 : 0.3),
                      ),
                    ),
                    child: Text(
                      _labels[index],
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white
                            : const Color(0xFF3D5AF1),
                        fontWeight: FontWeight.w600,
                        fontSize: 13,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 24),

          // ── Widget 3: Card label utama (AnimatedContainer + Text) ─
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            margin: const EdgeInsets.symmetric(horizontal: 40),
            padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 22),
            decoration: BoxDecoration(
              color: cardColor,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: cardColor.withOpacity(0.4),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Text(
              _selectedLabel,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 26,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          const SizedBox(height: 28),

          // ── Widget 4: Counter (Container + Row + IconButton + Text) ─
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 40),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(_darkMode ? 0.1 : 0.7),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFF3D5AF1).withOpacity(0.15),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                // Tombol kurang
                IconButton(
                  onPressed: _decrementCounter,
                  icon: const Icon(
                    Icons.remove_circle_rounded,
                    color: Color(0xFFE53935),
                    size: 32,
                  ),
                ),
                // Angka counter
                Column(
                  children: [
                    Text(
                      '$_counter',
                      style: const TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF3D5AF1),
                      ),
                    ),
                    Text(
                      'Counter',
                      style: TextStyle(
                        fontSize: 12,
                        color: subTextColor,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                // Tombol tambah
                IconButton(
                  onPressed: _incrementCounter,
                  icon: const Icon(
                    Icons.add_circle_rounded,
                    color: Color(0xFF3D5AF1),
                    size: 32,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ── Widget 5: Status like (Row + Icon + Text) ────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  _liked
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: _liked ? const Color(0xFFE53935) : subTextColor,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Text(
                  _liked ? 'Anda menyukai $_selectedLabel' : 'Belum disukai',
                  style: TextStyle(
                    fontSize: 13,
                    color: _liked ? const Color(0xFFE53935) : subTextColor,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // ── Widget 6 & 7: Tombol Like & Reset (ElevatedButton) ───
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Row(
              children: [
                // Like button
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: _toggleLike,
                    icon: Icon(
                      _liked
                          ? Icons.favorite_rounded
                          : Icons.favorite_border_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                    label: Text(
                      _liked ? 'Liked!' : 'Like',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _liked
                          ? const Color(0xFFE53935)
                          : const Color(0xFFEF9A9A),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                      elevation: 4,
                      shadowColor: const Color(0xFFE53935).withOpacity(0.3),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                // Reset button
                Expanded(
                  child: ElevatedButton(
                    onPressed: _resetAll,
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
                      'Reset',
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

          // ── Widget 8: Chip status bawah ──────────────────────────
          Padding(
            padding: const EdgeInsets.only(bottom: 20),
            child: Chip(
              avatar: Icon(
                Icons.bolt_rounded,
                size: 16,
                color: _darkMode ? Colors.amber : const Color(0xFF3D5AF1),
              ),
              label: Text(
                'setState() aktif',
                style: TextStyle(
                  color: _darkMode ? Colors.amber : const Color(0xFF3D5AF1),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              backgroundColor: _darkMode
                  ? Colors.white.withOpacity(0.1)
                  : Colors.white.withOpacity(0.8),
              side: BorderSide(color: const Color(0xFF3D5AF1).withOpacity(0.2)),
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      backgroundColor: _darkMode ? const Color(0xFF0D1B4B) : Colors.transparent,
      body: _darkMode ? content : BubbleBackground(child: content),
    );
  }
}
