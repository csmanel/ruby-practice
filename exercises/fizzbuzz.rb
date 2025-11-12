# FizzBuzz - Classic Interview Problem
#
# Problem: Print numbers from 1 to n, but:
# - Print "Fizz" for multiples of 3
# - Print "Buzz" for multiples of 5
# - Print "FizzBuzz" for multiples of both 3 and 5
# - Print the number otherwise

def fizzbuzz(n)
  (1..n).each do |i|
    if i % 15 == 0
      puts "FizzBuzz"
    elsif i % 3 == 0
      puts "Fizz"
    elsif i % 5 == 0
      puts "Buzz"
    else
      puts i
    end
  end
end

# Alternative solution using case/when
def fizzbuzz_case(n)
  (1..n).each do |i|
    output = case
             when i % 15 == 0 then "FizzBuzz"
             when i % 3 == 0  then "Fizz"
             when i % 5 == 0  then "Buzz"
             else i
             end
    puts output
  end
end

# More elegant solution
def fizzbuzz_elegant(n)
  (1..n).each do |i|
    output = ""
    output += "Fizz" if i % 3 == 0
    output += "Buzz" if i % 5 == 0
    puts output.empty? ? i : output
  end
end

# Return array instead of printing
def fizzbuzz_array(n)
  (1..n).map do |i|
    if i % 15 == 0
      "FizzBuzz"
    elsif i % 3 == 0
      "Fizz"
    elsif i % 5 == 0
      "Buzz"
    else
      i
    end
  end
end

# Extension: Generalized version
def fizzbuzz_general(n, rules = { 3 => "Fizz", 5 => "Buzz" })
  (1..n).each do |i|
    output = rules.map { |divisor, word| word if i % divisor == 0 }.compact.join
    puts output.empty? ? i : output
  end
end

# Test your solution
if __FILE__ == $0
  puts "=== Standard FizzBuzz (1-20) ==="
  fizzbuzz(20)

  puts "\n=== As Array ==="
  p fizzbuzz_array(15)

  puts "\n=== Generalized (custom rules) ==="
  fizzbuzz_general(20, { 2 => "Bing", 7 => "Bang" })
end

# TODO: Try these variations:
# 1. FizzBuzz from 1 to 100
# 2. FizzBuzzBazz with additional rule for 7
# 3. Return hash with counts of each output type
# 4. Write tests for your solution
