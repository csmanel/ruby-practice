# Array Manipulation Problems - Common Interview Questions

# Problem 1: Two Sum
# Given an array of integers and a target, find two numbers that add up to the target
# Return the indices of the two numbers

def two_sum(nums, target)
  # Approach 1: Brute force O(n^2)
  # nums.each_with_index do |num1, i|
  #   nums.each_with_index do |num2, j|
  #     return [i, j] if i != j && num1 + num2 == target
  #   end
  # end

  # Approach 2: Hash map O(n)
  seen = {}
  nums.each_with_index do |num, i|
    complement = target - num
    return [seen[complement], i] if seen.key?(complement)
    seen[num] = i
  end

  nil
end

# Problem 2: Find Missing Number
# Given an array containing n distinct numbers from 0 to n, find the missing number

def find_missing_number(nums)
  n = nums.length
  expected_sum = (n * (n + 1)) / 2
  actual_sum = nums.sum
  expected_sum - actual_sum
end

# Problem 3: Remove Duplicates
# Remove duplicates from array while preserving order

def remove_duplicates(arr)
  arr.uniq
  # Or manually:
  # seen = {}
  # arr.select { |item| seen[item] ? false : seen[item] = true }
end

# Problem 4: Find Most Frequent Element
# Return the element that appears most often

def most_frequent(arr)
  return nil if arr.empty?

  frequency = arr.tally  # Ruby 2.7+ method
  frequency.max_by { |_, count| count }&.first

  # Alternative without tally:
  # frequency = arr.each_with_object(Hash.new(0)) { |item, hash| hash[item] += 1 }
  # frequency.max_by { |_, count| count }.first
end

# Problem 5: Rotate Array
# Rotate array to the right by k steps

def rotate_array(nums, k)
  k = k % nums.length  # Handle k > array length
  nums.rotate(-k)

  # Or manually:
  # return nums if k == 0
  # k.times { nums.unshift(nums.pop) }
  # nums
end

# Problem 6: Move Zeros
# Move all zeros to the end while maintaining order of non-zero elements

def move_zeros(nums)
  non_zeros = nums.reject(&:zero?)
  zeros_count = nums.count(0)
  non_zeros + Array.new(zeros_count, 0)
end

# Problem 7: Max Subarray Sum (Kadane's Algorithm)
# Find the contiguous subarray with the largest sum

def max_subarray_sum(nums)
  return nums[0] if nums.length == 1

  max_sum = current_sum = nums[0]

  nums[1..-1].each do |num|
    current_sum = [num, current_sum + num].max
    max_sum = [max_sum, current_sum].max
  end

  max_sum
end

# Problem 8: Contains Duplicate
# Check if array contains any duplicates

def contains_duplicate?(nums)
  nums.uniq.length != nums.length
  # Or: nums.length != nums.to_set.length
end

# Problem 9: Product Except Self
# Given array nums, return array where output[i] = product of all elements except nums[i]
# Without using division

def product_except_self(nums)
  n = nums.length
  result = Array.new(n, 1)

  # Left pass
  left_product = 1
  (0...n).each do |i|
    result[i] = left_product
    left_product *= nums[i]
  end

  # Right pass
  right_product = 1
  (n - 1).downto(0) do |i|
    result[i] *= right_product
    right_product *= nums[i]
  end

  result
end

# Problem 10: Find Intersection of Two Arrays

def array_intersection(arr1, arr2)
  # Return unique elements present in both
  (arr1 & arr2)

  # If you need counts:
  # arr1.select { |item| arr2.include?(item) }
end

# Problem 11: Chunk Array
# Split array into chunks of size n

def chunk_array(arr, size)
  arr.each_slice(size).to_a
end

# Problem 12: Flatten Nested Array

def flatten_array(arr)
  arr.flatten
  # Or manually (recursive):
  # arr.reduce([]) do |flat, item|
  #   item.is_a?(Array) ? flat + flatten_array(item) : flat + [item]
  # end
end

# Problem 13: Find All Pairs with Given Difference

def find_pairs_with_difference(nums, k)
  pairs = []
  nums.each_with_index do |num, i|
    nums[i + 1..-1].each do |other|
      pairs << [num, other] if (num - other).abs == k
    end
  end
  pairs
end

# Tests
if __FILE__ == $0
  puts "=== Two Sum ==="
  p two_sum([2, 7, 11, 15], 9)  # [0, 1]
  p two_sum([3, 2, 4], 6)        # [1, 2]

  puts "\n=== Missing Number ==="
  p find_missing_number([3, 0, 1])     # 2
  p find_missing_number([0, 1])        # 2
  p find_missing_number([9,6,4,2,3,5,7,0,1])  # 8

  puts "\n=== Remove Duplicates ==="
  p remove_duplicates([1, 2, 2, 3, 4, 4, 5])  # [1, 2, 3, 4, 5]

  puts "\n=== Most Frequent ==="
  p most_frequent([1, 3, 2, 3, 4, 3, 5])  # 3
  p most_frequent([1, 2, 2, 3, 3, 3])      # 3

  puts "\n=== Rotate Array ==="
  p rotate_array([1, 2, 3, 4, 5], 2)  # [4, 5, 1, 2, 3]

  puts "\n=== Move Zeros ==="
  p move_zeros([0, 1, 0, 3, 12])  # [1, 3, 12, 0, 0]

  puts "\n=== Max Subarray Sum ==="
  p max_subarray_sum([-2, 1, -3, 4, -1, 2, 1, -5, 4])  # 6 ([4,-1,2,1])

  puts "\n=== Contains Duplicate ==="
  p contains_duplicate?([1, 2, 3, 1])  # true
  p contains_duplicate?([1, 2, 3, 4])  # false

  puts "\n=== Product Except Self ==="
  p product_except_self([1, 2, 3, 4])  # [24, 12, 8, 6]

  puts "\n=== Array Intersection ==="
  p array_intersection([1, 2, 2, 1], [2, 2])  # [2]

  puts "\n=== Chunk Array ==="
  p chunk_array([1, 2, 3, 4, 5, 6, 7], 3)  # [[1, 2, 3], [4, 5, 6], [7]]

  puts "\n=== Flatten Array ==="
  p flatten_array([1, [2, 3], [4, [5, 6]]])  # [1, 2, 3, 4, 5, 6]
end

# TODO: Practice these variations:
# 1. Three sum problem
# 2. Find kth largest element
# 3. Merge sorted arrays
# 4. Binary search
# 5. Quick sort implementation
