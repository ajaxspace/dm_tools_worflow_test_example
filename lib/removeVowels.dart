/// Returns [s] with all ASCII vowel letters removed — both lowercase `aeiou`
/// and uppercase `AEIOU`.
///
/// All other characters — consonants, the letter `y`, digits, punctuation,
/// whitespace, and non-ASCII letters such as accented vowels — are kept in
/// their original order.
String removeVowels(String s) => s.split('').where((c) {
      switch (c) {
        case 'a':
        case 'e':
        case 'i':
        case 'o':
        case 'u':
        case 'A':
        case 'E':
        case 'I':
        case 'O':
        case 'U':
          return false;
        default:
          return true;
      }
    }).join('');
