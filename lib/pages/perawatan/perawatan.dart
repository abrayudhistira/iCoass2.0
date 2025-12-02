import 'package:flutter/material.dart';
import 'package:icoass/pages/dataperawatan/perawatanakartunggal.dart';
import 'package:icoass/pages/dataperawatan/cabut.dart';
import 'package:icoass/pages/dataperawatan/gtc.dart';
import 'package:icoass/pages/dataperawatan/desenti.dart';
import 'package:icoass/pages/dataperawatan/fissure.dart';
import 'package:icoass/pages/dataperawatan/gingivektomi.dart';
import 'package:icoass/pages/dataperawatan/gtl.dart';
import 'package:icoass/pages/dataperawatan/kuretase.dart';
import 'package:icoass/pages/dataperawatan/occlu.dart';
import 'package:icoass/pages/dataperawatan/odonto.dart';
import 'package:icoass/pages/dataperawatan/orto.dart';
import 'package:icoass/pages/dataperawatan/pulpcapping.dart';
import 'package:icoass/pages/dataperawatan/scaling.dart';
import 'package:icoass/pages/dataperawatan/space.dart';
import 'package:icoass/pages/dataperawatan/splinting.dart';
import 'package:icoass/pages/dataperawatan/taf.dart';
import 'package:icoass/pages/dataperawatan/tiruan.dart';
import 'package:icoass/pages/dataperawatan/tumpat.dart';

class LayananPerawatanPage extends StatelessWidget {
  const LayananPerawatanPage({super.key});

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
          'Layanan Perawatan',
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
                      Icons.medical_services_rounded,
                      size: 40,
                      color: Color(0xFF2196F3),
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Layanan Perawatan Gigi',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1976D2),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Pilih jenis perawatan yang Anda butuhkan',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Grid Items
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 0.75,
                children: <Widget>[
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/1.png',
                    label: 'Perawatan Saluran Akar',
                    page: SaluranAkarTunggal(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/2.png',
                    label: 'Tambal Gigi',
                    page: Tumpat(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/3.png',
                    label: 'Pulp Capping',
                    page: PulpCap(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/4.png',
                    label: 'Scaling',
                    page: Scaling(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/5.png',
                    label: 'Gingivektomi',
                    page: GingiV(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/6.png',
                    label: 'Kuretase',
                    page: Kuretase(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/7.png',
                    label: 'Splinting',
                    page: Splinting(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/8.png',
                    label: 'Desensitisasi Gigi',
                    page: Desenti(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/9.png',
                    label: 'Penyesuaian Gigitan',
                    page: Occlus(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/10.png',
                    label: 'Aplikasi Fluor',
                    page: Taf(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/sealant.png',
                    label: 'Fissure Sealant',
                    page: Fissure(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/12.png',
                    label: 'Gigi Tiruan Lepasan',
                    page: Tiruan(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/13.png',
                    label: 'Gigi Tiruan Cekat',
                    page: Gtc(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/14.png',
                    label: 'Gigi Tiruan Lengkap',
                    page: Gtl(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/15.png',
                    label: 'Pencabutan Gigi',
                    page: Cabut(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/16.png',
                    label: 'Behel Lepasan',
                    page: Orto(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/17.png',
                    label: 'Space Maintainer',
                    page: Space(),
                  ),
                  GridItem(
                    imagePath: 'lib/pages/dataperawatan/icon/18.png',
                    label: 'Odontektomi',
                    page: Odonto(),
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

class GridItem extends StatelessWidget {
  final String imagePath;
  final String label;
  final Widget? page;

  const GridItem({
    required this.imagePath,
    required this.label,
    this.page,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE3F2FD)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            if (page != null) {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => page!),
              );
            }
          },
          borderRadius: BorderRadius.circular(12),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon Container
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Image.asset(
                    imagePath,
                    height: 40,
                    width: 40,
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.medical_services_rounded,
                        size: 40,
                        color: Color(0xFF2196F3),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 8),
                // Label
                Expanded(
                  child: Center(
                    child: Text(
                      label,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFF1976D2),
                        fontWeight: FontWeight.w600,
                        fontSize: 10,
                        height: 1.2,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}