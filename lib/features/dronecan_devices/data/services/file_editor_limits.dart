/// Shared limit for imported, downloaded and locally edited file content.
const maxFileEditorBytes = 16 * 1024 * 1024;

class FileEditorLimitException implements Exception {
  const FileEditorLimitException();
}

void checkFileEditorSize(int length) {
  if (length > maxFileEditorBytes) throw const FileEditorLimitException();
}
