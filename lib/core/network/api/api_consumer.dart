abstract class ApiConsumer {
  Future<dynamic> get(
    String path, {
     data,
    Map<String, dynamic>? queryParameters,
  });
  Future<dynamic> post(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isformdata = false,
  });
  Future<dynamic> patch(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isformdata = false,
  });
  Future<dynamic> dalete(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isformdata = false,
  });
  Future<dynamic> put(
    String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool isformdata = false,
  });
}
