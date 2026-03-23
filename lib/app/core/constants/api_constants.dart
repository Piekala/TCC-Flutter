/// Centraliza a leitura de segredos via `--dart-define`.
///
/// Isso evita depender de arquivos locais fora do repositorio e reduz o risco
/// de expor chaves sensiveis no codigo-fonte.
class ApiConstants {
  const ApiConstants._();

  static const String geminiApiKey = String.fromEnvironment(
    'GEMINI_API_KEY',
    defaultValue: '',
  );
}
