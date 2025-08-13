abstract class BaseApiService {
  // GET DATA USING POST REQUEST TOKEN URL BODY
  Future<dynamic> getGetApiResponse(String url, dynamic body, {String? token});

  // FORM DATA SEND WITHOUT ENCODE
  Future<dynamic> getPostApiResponse(String url, dynamic body);

  // PATCH BODY DATA SEND WITH JSON ENCODE
  Future<dynamic> getPatchApiResponse(
    String url,
    dynamic body, {
    String? token,
  });

  // GET DATA USING POST REQUEST WITHOUT BODY GET ONLY URL USE
  Future<dynamic> getPostApiUrlResponse(String url);

  // Uncomment when needed
  // Future<dynamic> getDeleteApiResponse(String url, {String? token});
}
