abstract interface class PairingTagReader {
  Future<bool> isAvailable();
  Future<String?> readDeviceId({
    Duration timeout = const Duration(seconds: 20),
  });
}
