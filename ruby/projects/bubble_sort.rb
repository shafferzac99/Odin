def bubble_sort(elements)
  passes = 0
  is_sorted = false
  steps = 0

  while(is_sorted == false)
    sorts = 0
    passes += 1
    last_index = -passes -1

    elements[0..last_index].each_with_index do |element, i|
      if elements[i] > elements[i+1]
        elements[i], elements[i+1] = elements[i+1], elements[i]
        sorts += 1
      end
    end

    is_sorted = true if sorts == 0
  end

  elements.to_s
end

puts bubble_sort([4,3,78,2,0,2])