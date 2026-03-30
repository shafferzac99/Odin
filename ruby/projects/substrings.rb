
dictionary = ["below","down","go","going","horn","how","howdy","it","i","low","own","part","partner","sit"]

def substrings(string, dictionary)
  histogram = Hash.new(0)
  word_arr = string.split(' ')

  for word in word_arr
    for dict_word in dictionary
      histogram[dict_word] += 1 if word.include? dict_word
    end
  end

  return histogram
end

puts substrings "belower", dictionary