import 'package:image_picker/image_picker.dart';

class CameraService {
  final ImagePicker _picker = ImagePicker();

  Future<XFile?> takePhoto() async {
    return _picker.pickImage(source: ImageSource.camera);
  }

  Future<XFile?> pickFromGallery() async {
    return _picker.pickImage(source: ImageSource.gallery);
  }

  // Заглушка для сканирования ингредиентов
  Future<List<String>> scanIngredients(XFile image) async {
    // TODO: интеграция с ML/Cloud API
    return Future.value(<String>[]);
  }
}


