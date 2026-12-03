abstract final class AppBuildInfo {
  static const version = String.fromEnvironment(
    'APP_VERSION',
  );

  static const commitSha = String.fromEnvironment(
    'GIT_COMMIT',
  );
}
