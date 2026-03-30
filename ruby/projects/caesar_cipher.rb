require "pry-byebug"
def cipher(string, shift_amt)
  alphabet = "abcdefghijklmnopqrstuvwxyz".chars
  upcase_alphabet = "ABCDEFGHIJKLMNOPQRSTUVWXYZ".chars

  string_indeces = []
  cipher = []

  string.chars.each do |letter|
    letter_index = letter.match?(/[a-z]/) ? alphabet.find_index(letter) : upcase_alphabet.find_index(letter)
    string_indeces.push(letter_index)
  end

  shift_amt.times do
    shifted_letter = alphabet.shift
    alphabet.push(shifted_letter)
  end

  shift_amt.times do
    shifted_letter = upcase_alphabet.shift
    upcase_alphabet.push(shifted_letter)
  end

  string_indeces.each_with_index do |index|
    cipher.push alphabet[index]  
  end

  return cipher.join("")
  

end

cipher("What a string", 5)