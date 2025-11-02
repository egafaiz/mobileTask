import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:xxiapp/app/data/models/theater_models.dart';
import 'package:xxiapp/app/modules/theater/controllers/theater_controller.dart';
import 'package:xxiapp/app/routes/app_pages.dart';
import 'package:xxiapp/app/theme/app_colors.dart';

// Perhatikan: Nama kelas diubah menjadi TheaterView
class TheaterView extends GetView<TheaterController> {
  const TheaterView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () {
            // Kembali ke login
            Get.offAllNamed(Routes.LOGIN);
          },
        ),
        title: const Text('THEATER'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            _buildLocationFinder(),
            const SizedBox(height: 24),
            _buildTheaterList(),
          ],
        ),
      ),
    );
  }

  Widget _buildLocationFinder() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Row(
        children: [
          const Icon(Icons.location_on, color: AppColors.gradientStart),
          const SizedBox(width: 12),
          Obx(
            () => controller.isLoading.value
                ? const SizedBox(
                    height: 16,
                    width: 16,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : Text(
                    controller.currentLocation.value,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: AppColors.darkText,
                    ),
                  ),
          ),
          const Spacer(),
          const Icon(Icons.arrow_drop_down, color: Colors.grey),
        ],
      ),
    );
  }

  Widget _buildTheaterList() {
    return Obx(
      () => ListView.separated(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: controller.theaterList.length,
        separatorBuilder: (context, index) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          TheaterModel theater = controller.theaterList[index];
          
          return ClipRRect(
            borderRadius: BorderRadius.circular(12.0),
            child: ExpansionTile(
              title: Text(
                theater.name,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  color: AppColors.darkText,
                ),
              ),
              children: theater.availableMovies
                  .map(
                    (movie) => ListTile(
                      title: Text(movie),
                      leading: const Icon(Icons.movie_filter_outlined, color: Colors.grey),
                      onTap: () {
                        Get.snackbar('Pilihan Film', 'Anda memilih $movie di ${theater.name}');
                      },
                    ),
                  )
                  .toList(),
            ),
          );
        },
      ),
    );
  }
}
