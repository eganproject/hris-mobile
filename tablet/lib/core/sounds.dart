import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/foundation.dart';

/// Suara saat absen berhasil (ElevenLabs, voice "Josephine", model eleven_v4,
/// disetujui Ega 2026-12-15): masuk = "Selamat datang. Selamat bekerja.",
/// pulang = "Terima kasih, hati-hati di jalan.".
/// Wajah tidak cocok = "Ups, wajah tidak dikenali." (2026-11-27).
class Sounds {
  Sounds._();
  static final Sounds instance = Sounds._();

  final AudioPlayer _player = AudioPlayer(playerId: 'absen');

  Future<void> init() async {
    try {
      await _player.setReleaseMode(ReleaseMode.stop);
      await _player.setPlayerMode(PlayerMode.lowLatency);
    } catch (e) {
      debugPrint('suara: $e');
    }
  }

  /// Wajah tidak cocok: "Ups, wajah tidak dikenali."
  Future<void> unknown() async {
    try {
      await _player.stop();
      await _player.play(AssetSource('sounds/tidak_dikenali.mp3'));
    } catch (e) {
      debugPrint('suara: $e');
    }
  }

  /// [type]: in | out. Gagal memutar suara tidak boleh mengganggu absen.
  Future<void> clocked(String type) async {
    try {
      await _player.stop();
      await _player.play(AssetSource(type == 'in' ? 'sounds/masuk.mp3' : 'sounds/pulang.mp3'));
    } catch (e) {
      debugPrint('suara: $e');
    }
  }
}
