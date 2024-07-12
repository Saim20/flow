String capitalizeFirstWords(String text) {
  return text.trim().split(' ').map((word) {
    if (word.isNotEmpty) {
      return word[0].toUpperCase() + word.substring(1);
    }
    return null;
  }).join(' ');
}