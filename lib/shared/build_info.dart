/// The commit this app was built from.
///
/// CI passes it with `--dart-define=GIT_SHA=...` (see `checks.yml`).
/// `flutter run` on a laptop passes nothing, so it falls back to `local`.
const gitSha = String.fromEnvironment('GIT_SHA', defaultValue: 'local');

/// The first seven characters of [sha], like GitHub shows a commit.
/// Shorter values, such as `local`, stay as they are.
String shortSha(String sha) => sha.length > 7 ? sha.substring(0, 7) : sha;

/// The build shown in the app: `c5c20fa` after a deploy, `local` on a laptop.
String get buildId => shortSha(gitSha);
