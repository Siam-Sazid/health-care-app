import 'package:file_picker/file_picker.dart';
import 'package:image_picker/image_picker.dart';

/// Represents a file picked by the user (camera, gallery, or file system).
class PickedMediaFile {
  final String name;
  final String path;

  const PickedMediaFile({required this.name, required this.path});
}

/// Central service for all user-facing media and document picking.
///
/// Covers three entry points:
/// - [pickFromCamera]  → opens device camera, returns image
/// - [pickFromGallery] → opens photo gallery, returns image
/// - [pickDocument]    → opens file picker for PDF / Word / any doc
///
/// Each method returns `null` when the user cancels without selecting.
class MediaPickerService {
  final _imagePicker = ImagePicker();

  /// Launches the device camera and returns the captured image.
  Future<PickedMediaFile?> pickFromCamera() async {
    final XFile? file = await _imagePicker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (file == null) return null;
    return PickedMediaFile(
      name: file.name,
      path: file.path,
    );
  }

  /// Opens the gallery and returns the selected image.
  Future<PickedMediaFile?> pickFromGallery() async {
    final XFile? file = await _imagePicker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (file == null) return null;
    return PickedMediaFile(
      name: file.name,
      path: file.path,
    );
  }

  /// Opens the file picker for documents (PDF, Word, images).
  ///
  /// Allowed extensions: pdf, doc, docx, png, jpg, jpeg.
  /// Maximum file size enforced in the UI layer (5 MB).
  Future<PickedMediaFile?> pickDocument() async {
    final FilePickerResult? result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc', 'docx', 'png', 'jpg', 'jpeg'],
      allowMultiple: false,
    );
    if (result == null || result.files.isEmpty) return null;
    final file = result.files.first;
    if (file.path == null) return null;
    return PickedMediaFile(
      name: file.name,
      path: file.path!,
    );
  }
}
