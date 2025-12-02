import 'package:flutter/material.dart';
import 'package:icoass/pages/datainfokesehatan/artikel2.dart';
import 'package:icoass/pages/datainfokesehatan/artikel1.dart';
import 'package:icoass/pages/datainfokesehatan/artikel3.dart';
import 'package:icoass/pages/datainfokesehatan/artikel4.dart';
import 'package:icoass/pages/datainfokesehatan/artikel5.dart';
import 'package:icoass/pages/datainfokesehatan/artikel6.dart';

class InfoKesehatanGigiPage extends StatelessWidget {
  const InfoKesehatanGigiPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2196F3)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Info Kesehatan Gigi',
          style: TextStyle(
            color: Color(0xFF1976D2),
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2FD),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.library_books_rounded,
                      size: 40,
                      color: Color(0xFF2196F3),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Artikel Kesehatan Gigi',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Baca artikel kesehatan gigi terbaru',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Articles List
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  ArticleCard(
                    title: 'Mengapa perlu kontrol ke dokter gigi 6 bulan sekali?',
                    source: 'PKM KC iCoass',
                    imageUrl: 'lib/pages/datainfokesehatan/src/1.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => KontrolGigi()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  ArticleCard(
                    title: 'Gigi berlubang mengapa terasa sakit?',
                    source: 'PKM KC iCoass',
                    imageUrl: 'lib/pages/datainfokesehatan/src/2.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => InfoLubangGigi()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  ArticleCard(
                    title: 'Mengapa gigi berlubang perlu ditambal?',
                    source: 'PKM KC iCoass',
                    imageUrl: 'lib/pages/datainfokesehatan/src/3.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => LubangTambalPage()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  ArticleCard(
                    title: 'Apa akibat gigi dicabut?',
                    source: 'PKM KC iCoass',
                    imageUrl: 'lib/pages/datainfokesehatan/src/4.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => InfoGigiCabut()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  ArticleCard(
                    title: 'Karang gigi banyak, gimana cara menghilangkannya?',
                    source: 'PKM KC iCoass',
                    imageUrl: 'lib/pages/datainfokesehatan/src/5.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => KarangGigi()),
                      );
                    },
                  ),
                  const SizedBox(height: 16),
                  ArticleCard(
                    title: 'Gigi berlubang bikin sakit jantung?',
                    source: 'PKM KC iCoass',
                    imageUrl: 'lib/pages/datainfokesehatan/src/6.png',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => GigiBerlubang()),
                      );
                    },
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ArticleCard extends StatelessWidget {
  final String title;
  final String source;
  final String imageUrl;
  final VoidCallback onTap;

  const ArticleCard({
    required this.title,
    required this.source,
    required this.imageUrl,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE3F2FD)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Image with gradient overlay
              Stack(
                children: [
                  ClipRRect(
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      topRight: Radius.circular(16),
                    ),
                    child: Image.asset(
                      imageUrl,
                      width: double.infinity,
                      height: 180,
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        return Container(
                          width: double.infinity,
                          height: 180,
                          color: const Color(0xFFE3F2FD),
                          child: const Icon(
                            Icons.image_not_supported,
                            size: 50,
                            color: Color(0xFF2196F3),
                          ),
                        );
                      },
                    ),
                  ),
                  Positioned(
                    top: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.9),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.article_rounded,
                            size: 14,
                            color: Color(0xFF2196F3),
                          ),
                          const SizedBox(width: 4),
                          Text(
                            'Artikel',
                            style: TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: const Color(0xFF2196F3),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // Content
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1976D2),
                        height: 1.4,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE3F2FD),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Icon(
                            Icons.local_hospital_rounded,
                            size: 14,
                            color: Color(0xFF2196F3),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            source,
                            style: TextStyle(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
                        ),
                        const Icon(
                          Icons.arrow_forward_ios_rounded,
                          size: 14,
                          color: Color(0xFF2196F3),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class GeneralDoctorPage extends StatelessWidget {
  const GeneralDoctorPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2196F3)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Cara Sikat Gigi Yang Benar',
          style: TextStyle(
            color: Color(0xFF1976D2),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Text(
            'Penjelasan tentang cara sikat gigi yang benar.',
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}

class PediatricsPage extends StatelessWidget {
  const PediatricsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF2196F3)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Seputar Orthopedi',
          style: TextStyle(
            color: Color(0xFF1976D2),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: Text(
            'Penjelasan tentang orthopedi.',
            style: TextStyle(fontSize: 16),
          ),
        ),
      ),
    );
  }
}