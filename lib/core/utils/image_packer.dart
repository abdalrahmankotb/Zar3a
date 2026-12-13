import 'package:image_picker/image_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:zar3a/core/theme/app_colors.dart';

class ImagePickerUtils {
  static final ImagePicker _picker = ImagePicker();

  // اختيار صورة
  static Future<XFile?> pickImage(ImageSource source) async {
    return await _picker.pickImage(
      source: source,
      imageQuality: 80,
      maxWidth: 1200,
    );
  }

  // عرض اختيارات الكاميرا والمعرض
  static Future<XFile?> showImageOptions(BuildContext context) async {
    return await showModalBottomSheet<XFile?>(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'اختار صورة النبات',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 12),

                ListTile(
                  leading: const Icon(Icons.camera_alt_outlined,color: AppColors.secondary,),
                  title: const Text(
                    'التقاط صورة بالكاميرا',
                    style: TextStyle(color: AppColors.secondary),
                  ),

                  onTap: () async {
                    Navigator.pop(context, await pickImage(ImageSource.camera));
                  },
                ),

                ListTile(
                  leading: const Icon(Icons.photo_library_outlined,color: AppColors.secondary,),
                  title: const Text(
                    'اختيار صورة من المعرض',
                    style: TextStyle(color: AppColors.secondary),
                  ),
                  onTap: () async {
                    Navigator.pop(
                      context,
                      await pickImage(ImageSource.gallery),
                    );
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
