import 'storage_contract.dart';
import 'storage_backend_stub.dart'
    if (dart.library.io) 'storage_backend_io.dart'
    if (dart.library.html) 'storage_backend_web.dart';

JsonStorageBackend createJsonStorageBackend() => createBackend();
