# String Manipulation Problems - Common Interview Questions

# Problem 1: Check if string is a palindrome
def palindrome?(str)
  cleaned = str.downcase.gsub(/[^a-z0-9]/, '')
  cleaned == cleaned.reverse
end

# Problem 2: Reverse words in a sentence (not the letters)
def reverse_words(sentence)
  sentence.split(' ').reverse.join(' ')
  # Or: sentence.split.reverse.join(' ')
end

# Problem 3: Check if two strings are anagrams
def anagrams?(str1, str2)
  str1.downcase.chars.sort == str2.downcase.chars.sort
  # Or with tally (Ruby 2.7+):
  # str1.downcase.chars.tally == str2.downcase.chars.tally
end

# Problem 4: Count character occurrences
def char_count(str)
  str.chars.tally
  # Or manually:
  # str.chars.each_with_object(Hash.new(0)) { |char, hash| hash[char] += 1 }
end

# Problem 5: First non-repeating character
def first_non_repeating_char(str)
  counts = str.chars.tally
  str.each_char { |char| return char if counts[char] == 1 }
  nil
end

# Problem 6: Valid parentheses
def valid_parentheses?(str)
  stack = []
  pairs = { '(' => ')', '[' => ']', '{' => '}' }

  str.each_char do |char|
    if pairs.key?(char)
      stack.push(char)
    elsif pairs.values.include?(char)
      return false if stack.empty?
      return false if pairs[stack.pop] != char
    end
  end

  stack.empty?
end

# Problem 7: Longest common prefix
def longest_common_prefix(strs)
  return "" if strs.empty?
  return strs[0] if strs.length == 1

  prefix = strs[0]

  strs[1..-1].each do |str|
    while !str.start_with?(prefix)
      prefix = prefix[0...-1]
      return "" if prefix.empty?
    end
  end

  prefix
end

# Problem 8: String compression
# "aaabbcccc" -> "a3b2c4"
def compress_string(str)
  return str if str.empty?

  result = []
  current_char = str[0]
  count = 1

  str[1..-1].each_char do |char|
    if char == current_char
      count += 1
    else
      result << "#{current_char}#{count}"
      current_char = char
      count = 1
    end
  end

  result << "#{current_char}#{count}"
  compressed = result.join

  compressed.length < str.length ? compressed : str
end

# Problem 9: Remove duplicate characters
def remove_duplicate_chars(str)
  str.chars.uniq.join
  # Or preserve first occurrence order:
  # seen = {}
  # str.chars.select { |char| seen[char] ? false : seen[char] = true }.join
end

# Problem 10: Is substring present?
def contains_substring?(str, substr)
  str.include?(substr)
  # Or manually (for interview):
  # (0..str.length - substr.length).any? do |i|
  #   str[i, substr.length] == substr
  # end
end

# Problem 11: Count vowels and consonants
def count_vowels_consonants(str)
  cleaned = str.downcase.gsub(/[^a-z]/, '')
  vowels = cleaned.count('aeiou')
  consonants = cleaned.length - vowels
  { vowels: vowels, consonants: consonants }
end

# Problem 12: Caesar cipher
def caesar_cipher(str, shift)
  str.chars.map do |char|
    if char.match?(/[a-z]/i)
      base = char.ord < 91 ? 65 : 97  # A=65, a=97
      ((char.ord - base + shift) % 26 + base).chr
    else
      char
    end
  end.join
end

# Problem 13: Find longest word in sentence
def longest_word(sentence)
  sentence.split.max_by(&:length)
end

# Problem 14: Title case
def title_case(str)
  str.split.map(&:capitalize).join(' ')
  # More complex version (don't capitalize articles):
  # small_words = %w[a an the and but or for nor]
  # words = str.downcase.split
  # words.map!.with_index do |word, i|
  #   (i == 0 || !small_words.include?(word)) ? word.capitalize : word
  # end
  # words.join(' ')
end

# Problem 15: Check if string contains all unique characters
def all_unique_chars?(str)
  str.length == str.chars.uniq.length
  # Or: str.chars.tally.values.all? { |count| count == 1 }
end

# Problem 16: Remove specific characters
def remove_chars(str, chars_to_remove)
  str.delete(chars_to_remove)
  # Or: str.chars.reject { |c| chars_to_remove.include?(c) }.join
end

# Problem 17: Is rotation?
# Check if str2 is a rotation of str1
# e.g., "waterbottle" is a rotation of "erbottlewat"
def rotation?(str1, str2)
  return false if str1.length != str2.length
  (str1 + str1).include?(str2)
end

# Problem 18: Run-length encoding
def run_length_encode(str)
  return "" if str.empty?

  encoded = []
  count = 1

  (1...str.length).each do |i|
    if str[i] == str[i - 1]
      count += 1
    else
      encoded << "#{str[i - 1]}#{count}"
      count = 1
    end
  end

  encoded << "#{str[-1]}#{count}"
  encoded.join
end

# Problem 19: Word wrap
def word_wrap(text, max_width)
  words = text.split
  lines = []
  current_line = []
  current_length = 0

  words.each do |word|
    if current_length + word.length + current_line.length > max_width
      lines << current_line.join(' ')
      current_line = [word]
      current_length = word.length
    else
      current_line << word
      current_length += word.length
    end
  end

  lines << current_line.join(' ') unless current_line.empty?
  lines.join("\n")
end

# Tests
if __FILE__ == $0
  puts "=== Palindrome ==="
  p palindrome?("A man a plan a canal Panama")  # true
  p palindrome?("hello")                         # false

  puts "\n=== Reverse Words ==="
  p reverse_words("Hello World Ruby")  # "Ruby World Hello"

  puts "\n=== Anagrams ==="
  p anagrams?("listen", "silent")  # true
  p anagrams?("hello", "world")    # false

  puts "\n=== Character Count ==="
  p char_count("hello")  # {"h"=>1, "e"=>1, "l"=>2, "o"=>1}

  puts "\n=== First Non-Repeating Character ==="
  p first_non_repeating_char("leetcode")    # "l"
  p first_non_repeating_char("loveleetcode") # "v"

  puts "\n=== Valid Parentheses ==="
  p valid_parentheses?("()")        # true
  p valid_parentheses?("()[]{}")    # true
  p valid_parentheses?("(]")        # false
  p valid_parentheses?("([)]")      # false

  puts "\n=== Longest Common Prefix ==="
  p longest_common_prefix(["flower", "flow", "flight"])  # "fl"
  p longest_common_prefix(["dog", "racecar", "car"])     # ""

  puts "\n=== String Compression ==="
  p compress_string("aaabbcccc")   # "a3b2c4"
  p compress_string("abc")         # "abc"

  puts "\n=== Remove Duplicates ==="
  p remove_duplicate_chars("hello")  # "helo"

  puts "\n=== Count Vowels/Consonants ==="
  p count_vowels_consonants("Hello World!")  # {:vowels=>3, :consonants=>7}

  puts "\n=== Caesar Cipher ==="
  p caesar_cipher("Hello, World!", 3)  # "Khoor, Zruog!"

  puts "\n=== Longest Word ==="
  p longest_word("The quick brown fox")  # "quick"

  puts "\n=== Title Case ==="
  p title_case("the quick brown fox")  # "The Quick Brown Fox"

  puts "\n=== All Unique Characters ==="
  p all_unique_chars?("abc")     # true
  p all_unique_chars?("hello")   # false

  puts "\n=== Is Rotation ==="
  p rotation?("waterbottle", "erbottlewat")  # true
  p rotation?("hello", "lohel")              # true

  puts "\n=== Run-Length Encoding ==="
  p run_length_encode("aaabbcccc")  # "a3b2c4"

  puts "\n=== Word Wrap ==="
  text = "The quick brown fox jumps over the lazy dog"
  puts word_wrap(text, 20)
end

# TODO: Practice more:
# 1. Implement strstr() (find substring)
# 2. Longest palindromic substring
# 3. String to integer (atoi)
# 4. Validate IP address
# 5. Regex pattern matching
