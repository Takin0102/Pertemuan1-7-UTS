import 'package:flutter/material.dart';

class PertemuanList extends StatelessWidget {
  const PertemuanList({super.key});

  final List<Map<String, dynamic>> pertemuanData = const [
    {
      'no': 1,
      'judul': 'Pengenalan Flutter',
      'deskripsi': 'Dasar-dasar Flutter dan struktur project',
      'tanggal': '10 Februari 2025',
      'warna': Colors.blue,
      'ikon': Icons.mobile_friendly,
    },
    {
      'no': 2,
      'judul': 'Widget Dasar',
      'deskripsi':
          'Membuat Hello World, Column, Row, Stateless & Statefull Widget',
      'tanggal': '17 Februari 2025',
      'warna': Colors.blue,
      'ikon': Icons.widgets,
    },
    {
      'no': 3,
      'judul': 'Form & Navigation',
      'deskripsi': 'Membuat Form, TextField, Button, dan Pindah Halaman',
      'tanggal': '24 Februari 2025',
      'warna': Colors.blue,
      'ikon': Icons.edit_note,
    },
    {
      'no': 4,
      'judul': 'Toast & Alert Dialog',
      'deskripsi': 'Penggunaan fluttertoast dan AlertDialog',
      'tanggal': '3 Maret 2025',
      'warna': Colors.blue,
      'ikon': Icons.notifications_active,
    },
    {
      'no': 5,
      'judul': 'ListView',
      'deskripsi': 'ListView Default, builder, separated, dan horizontal',
      'tanggal': '10 Maret 2025',
      'warna': Colors.blue,
      'ikon': Icons.list,
    },
    {
      'no': 6,
      'judul': 'CheckBox',
      'deskripsi': 'Penggunaan CheckBox dasar, CheckboxListTile, dan Tri-State',
      'tanggal': '17 Maret 2025',
      'warna': Colors.blue,
      'ikon': Icons.check_box,
    },
    {
      'no': 7,
      'judul': 'RadioButton',
      'deskripsi': 'Penggunaan Radio, RadioListTile, dan Radio Horizontal',
      'tanggal': '24 Maret 2025',
      'warna': Colors.blue,
      'ikon': Icons.radio_button_checked,
    },
  ];

  void _showDetail(BuildContext context, Map<String, dynamic> item) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildModernDialog(context, item),
    );
  }

  Widget _buildModernDialog(BuildContext context, Map<String, dynamic> item) {
    final Color warna = item['warna'] as Color;
    final int no = item['no'] as int;
    final String judul = item['judul'] as String;
    final String deskripsi = item['deskripsi'] as String;
    final String tanggal = item['tanggal'] as String;
    final IconData ikon = item['ikon'] as IconData;

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(30),
          topRight: Radius.circular(30),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 50,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // Header dengan gradient
          Container(
            margin: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [warna, warna.withOpacity(0.7)],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                const SizedBox(height: 20),
                Container(
                  width: 70,
                  height: 70,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(35),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                      ),
                    ],
                  ),
                  child: Center(
                    child: Icon(ikon, size: 40, color: warna),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Pertemuan $no',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    judul,
                    style: const TextStyle(
                      fontSize: 14,
                      color: Colors.white,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
              ],
            ),
          ),
          // Body
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: warna.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(Icons.description, size: 20, color: warna),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Deskripsi',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[200]!),
                  ),
                  child: Text(
                    deskripsi,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[700],
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: warna.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.calendar_today, size: 20),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Tanggal',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: warna.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.event, size: 16, color: warna),
                      const SizedBox(width: 8),
                      Text(
                        tanggal,
                        style: TextStyle(
                          fontSize: 14,
                          color: warna,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
          // Tombol Tutup
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: warna,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Tutup',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: pertemuanData.length,
      itemBuilder: (context, index) {
        final item = pertemuanData[index];
        final Color warna = item['warna'] as Color;
        final int no = item['no'] as int;
        final String judul = item['judul'] as String;
        final String deskripsi = item['deskripsi'] as String;
        final String tanggal = item['tanggal'] as String;
        final IconData ikon = item['ikon'] as IconData;

        return TweenAnimationBuilder(
          duration: Duration(milliseconds: 300 + (index * 50)),
          tween: Tween<double>(begin: 0, end: 1),
          curve: Curves.easeOutCubic,
          builder: (context, double value, child) {
            return Transform.translate(
              offset: Offset(0, 50 * (1 - value)),
              child: Opacity(opacity: value, child: child),
            );
          },
          child: GestureDetector(
            onTap: () => _showDetail(context, item),
            child: Container(
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [warna.withOpacity(0.15), Colors.white],
                ),
                boxShadow: [
                  BoxShadow(
                    color: warna.withOpacity(0.15),
                    blurRadius: 12,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Material(
                color: Colors.transparent,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      // Badge nomor
                      Container(
                        width: 65,
                        height: 65,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [warna, warna.withOpacity(0.8)],
                          ),
                          borderRadius: BorderRadius.circular(18),
                          boxShadow: [
                            BoxShadow(
                              color: warna.withOpacity(0.3),
                              blurRadius: 8,
                              offset: const Offset(0, 4),
                            ),
                          ],
                        ),
                        child: Stack(
                          children: [
                            Center(
                              child: Icon(ikon, size: 28, color: Colors.white),
                            ),
                            Positioned(
                              top: 6,
                              right: 6,
                              child: Container(
                                width: 22,
                                height: 22,
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Center(
                                  child: Text(
                                    '$no',
                                    style: TextStyle(
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                      color: warna,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Content
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              judul,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                letterSpacing: -0.5,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              deskripsi,
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey[600],
                                height: 1.3,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(Icons.calendar_today,
                                    size: 11, color: Colors.grey[400]),
                                const SizedBox(width: 4),
                                Text(
                                  tanggal,
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey[500],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Icon(Icons.touch_app,
                                    size: 11, color: Colors.grey[400]),
                                const SizedBox(width: 4),
                                Text(
                                  'Tap untuk detail',
                                  style: TextStyle(
                                    fontSize: 10,
                                    color: Colors.grey[400],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // Arrow
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          color: warna.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.arrow_forward_ios,
                          size: 14,
                          color: warna,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
