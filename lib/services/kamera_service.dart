import 'package:image_picker/image_picker.dart';

class KameraService {
  final ImagePicker _picker = ImagePicker();

  Future<String?> ambilDariKamera() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    return file?.path;
  }

  Future<String?> ambilDariGaleri() async {
    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    return file?.path;
  }
}