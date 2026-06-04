class ApiException implements Exception {
  final int statusCode;
  final String message;
  final String? code;
  const ApiException(this.statusCode, this.message, [this.code]);

  @override
  String toString() => 'ApiException($statusCode): $message';
}

class NetworkException extends ApiException {
  const NetworkException(String message) : super(0, message);
}

class UnauthorizedException extends ApiException {
  const UnauthorizedException([String message = 'Unauthorized'])
      : super(401, message);
}

class NotFoundException extends ApiException {
  const NotFoundException([String message = 'Not found'])
      : super(404, message);
}

class RateLimitException extends ApiException {
  const RateLimitException([String message = 'Rate limited'])
      : super(429, message);
}

class ServerException extends ApiException {
  const ServerException([String message = 'Server error'])
      : super(500, message);
}
