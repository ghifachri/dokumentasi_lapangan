import 'package:permission_handler/permission_handler.dart';

enum StatusIzin { diizinkan, ditolak, ditolakPermanen }

Future<StatusIzin> mintaIzinKamera() async {
  final status = await Permission.camera.request();
  if (status.isGranted) return StatusIzin.diizinkan;
  if (status.isPermanentlyDenied) return StatusIzin.ditolakPermanen;
  return StatusIzin.ditolak;
}

Future<StatusIzin> mintaIzinGaleri() async {
  final status = await Permission.photos.request();
  if (status.isGranted || status.isLimited) return StatusIzin.diizinkan;
  if (status.isPermanentlyDenied) return StatusIzin.ditolakPermanen;

  final statusStorage = await Permission.storage.request();
  if (statusStorage.isGranted) return StatusIzin.diizinkan;
  if (statusStorage.isPermanentlyDenied) return StatusIzin.ditolakPermanen;
  return StatusIzin.ditolak;
}

Future<void> bukaPengaturanAplikasi() async {
  await openAppSettings();
}