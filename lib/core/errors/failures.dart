/// Typed domain failures so raw exceptions never reach the UI layer.
sealed class AppFailure {
  const AppFailure({required this.code});

  final String code;
}

final class NetworkFailure extends AppFailure {
  const NetworkFailure({super.code = 'network_error'});
}

final class ServerFailure extends AppFailure {
  const ServerFailure({super.code = 'server_error'});
}

final class StorageFailure extends AppFailure {
  const StorageFailure({super.code = 'storage_error'});
}

final class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure({super.code = 'unexpected_error'});
}

/// Internal exception thrown inside the data layer and mapped by repositories.
class NoticeDataException implements Exception {
  const NoticeDataException(this.code, [this.debugDetail]);

  final String code;
  final String? debugDetail;

  @override
  String toString() => 'NoticeDataException($code)';
}
