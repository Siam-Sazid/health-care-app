import 'package:get/get.dart';
import '../../../../../core/routes/route_names.dart';
import '../../../../../core/utils/app_images.dart';
import '../../data/models/appointment_category_model.dart';
import '../../domain/entities/appointment_category_entity.dart';

class AppointmentCategoryController extends GetxController {
  final categories = <AppointmentCategoryEntity>[].obs;
  final selectedCategory = Rxn<AppointmentCategoryEntity>();

  @override
  void onInit() {
    super.onInit();
    _loadCategories();
  }

  void selectCategory(AppointmentCategoryEntity category) =>
      selectedCategory.value = category;

  void onContinue() {
    if (selectedCategory.value == null) return;
    Get.toNamed(RouteNames.appointmentDoctorList);
  }

  void _loadCategories() {
    categories.assignAll([
      const AppointmentCategoryModel(id: '1', name: 'Internal Medicine', imagePath: AppImages.categoryLungs),
      const AppointmentCategoryModel(id: '2', name: 'Neuromedicine', imagePath: AppImages.categoryBrain),
      const AppointmentCategoryModel(id: '3', name: 'General Physician', imagePath: AppImages.categoryGeneralPhysician),
      const AppointmentCategoryModel(id: '4', name: 'Gastroenterology', imagePath: AppImages.categoryStomach),
      const AppointmentCategoryModel(id: '5', name: 'Orology', imagePath: AppImages.categoryLungs),
      const AppointmentCategoryModel(id: '6', name: 'Oncology', imagePath: AppImages.categoryStomach),
    ]);
  }
}
