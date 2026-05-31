// ignore_for_file: constant_identifier_names

enum ApiEndpoints {

  login(MethodRequests.POST, '/auth/v1/token?grant_type=password'),
  refreshToken(MethodRequests.POST, '/auth/v1/token?grant_type=refresh_token'),
  logout(MethodRequests.POST, '/auth/v1/logout'),
  register(MethodRequests.POST, '/register'),

  // Profile
  userData(MethodRequests.GET, '/rest/v1/Profile?user_id=eq.:id'),
  ;

  final String path;
  final MethodRequests method;
  const ApiEndpoints(this.method, this.path);
}

enum MethodRequests {
  GET,
  POST,
  PUT,
  PATCH,
  DELETE;
}
