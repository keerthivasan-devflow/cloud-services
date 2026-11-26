### 1. Square Bracket [] - represents a character set that can include single/more characters or ranges of characters.

- [abc] → Matches either a, b, or c
- [a-z] → Matches any lowercase letter from a to z
- [g] → Matches only the character g
- [^abc] → Matches any character except a, b, or c
- [abc][0-9] → Matches a two-character string where the first character is a, b, or c and the second is any digit from 0 to 9
- [a-zA-Z0-9] → Matches any character from a to z | A to Z | 0 to 9
- [.]

## 2. Period (.)

- Any character except a new line character

## 3. Slash

- `\A` matches the start of a string and is used to check whether text begins with a specific word.

  - Example → `\AOnce` checks if the string starts with "Once".
  - Example → `\A` matches the position at the very start of a string, before any characters appear and returns 1 match

- `\Z` matches the end of a string and is used to check whether text ends with a specific word.

  - Example → `apple\Z`

- `\b` marks word boundaries, indicating the start or end of a word.

  - Example → Searching for `and` will also match it inside words like `standard` or `random`. To match only the exact whole word, use `\band\b`, which finds `and` as a standalone word.

- `\B` matches intermediate words like 'and'

  - Example → `\Band\B`
  - Example → `\b[Aa]nd\B`
  - Example → `\Band\b`

- `\d` - represents digits which is equivalent to [0-9]
- `\D` - represents except digits

- `\s` - represents a white spaces (whitespaces count in a string)
- `\S` - represents string does not contain white spaces

- `\w` - represents characters where a string may contain a to z | A to Z | 0 to 9 | underscore[_]
- `\W`

## 4. Caret (^) - used to check whether a string or a how many line starts with a specific word in a document

- It can also be used to detect how many lines are there in a book
- **Difference between ^The and \AThe**
  - `^The` → Matches every line that starts with "The", even across multiple lines in a page or book.
  - `\AThe` → Matches only if the entire text starts with "The", so there will always be just one possible match.

## 5. Dollar Sign ($) - used to check whether a string or a how many line ends with a specific word in a document
- `apple$`

## 6. Asterisk (*) - zero or more occurences
- abc* → Matches ab, abc, abcc, abcccccc, etc. (the * applies only to the character immediately before it).

## 7. Plus (+) - one or more occurences
- abc* → Matches abc, abcc, abcccccc, etc. (the + applies only to the character immediately before it).
- Here `ab` won't be included because c should appear at least once.

## 8. Question Mark (?) - zero or one occurence
- abc* → Matches ab, abc (the ? applies only to the character immediately before it).
- Here `abcccc` won't be included because c should appear zero or once only.

## 9. Curly Braces {} - exactly this many times
- abc{3} → Matches abccc (the {} applies only to the character immediately before it).
- Here `abc`, `abcc` won't be included because c should appear exactly 3 times.




Karthick@1407