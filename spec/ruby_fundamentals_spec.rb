# Tests demonstrating Ruby fundamentals and common interview questions
require 'minitest/autorun'

class RubyFundamentalsTest < Minitest::Test
  # Arrays and Enumerable methods
  def test_map_transforms_array
    numbers = [1, 2, 3, 4, 5]
    doubled = numbers.map { |n| n * 2 }
    assert_equal [2, 4, 6, 8, 10], doubled
  end

  def test_select_filters_array
    numbers = [1, 2, 3, 4, 5, 6]
    evens = numbers.select(&:even?)
    assert_equal [2, 4, 6], evens
  end

  def test_reduce_accumulates_values
    numbers = [1, 2, 3, 4, 5]
    sum = numbers.reduce(0) { |acc, n| acc + n }
    assert_equal 15, sum

    # Alternative syntax
    sum2 = numbers.reduce(:+)
    assert_equal 15, sum2
  end

  def test_find_returns_first_match
    numbers = [1, 2, 3, 4, 5]
    first_even = numbers.find(&:even?)
    assert_equal 2, first_even
  end

  def test_any_checks_condition
    numbers = [1, 3, 5, 7]
    assert numbers.any? { |n| n > 5 }
    refute numbers.any?(&:even?)
  end

  def test_all_checks_condition
    numbers = [2, 4, 6, 8]
    assert numbers.all?(&:even?)
    refute numbers.all? { |n| n > 5 }
  end

  def test_group_by_organizes_elements
    words = ["cat", "dog", "bird", "cow", "duck"]
    by_length = words.group_by(&:length)
    assert_equal ["cat", "dog", "cow"], by_length[3]
    assert_equal ["bird", "duck"], by_length[4]
  end

  # Hashes
  def test_hash_access_with_symbols
    user = { name: "John", age: 30 }
    assert_equal "John", user[:name]
    assert_equal 30, user[:age]
  end

  def test_hash_fetch_with_default
    user = { name: "John" }
    assert_equal "Unknown", user.fetch(:email, "Unknown")
  end

  def test_hash_merge
    user = { name: "John", age: 30 }
    updated = user.merge(age: 31, city: "NYC")
    assert_equal 31, updated[:age]
    assert_equal "NYC", updated[:city]
    assert_equal 30, user[:age]  # Original unchanged
  end

  # Strings
  def test_string_interpolation
    name = "Alice"
    greeting = "Hello, #{name}!"
    assert_equal "Hello, Alice!", greeting
  end

  def test_string_methods
    text = "  hello world  "
    assert_equal "hello world", text.strip
    assert_equal "HELLO WORLD", text.strip.upcase
    assert_equal "hello-world", text.strip.gsub(" ", "-")
  end

  # Symbols vs Strings
  def test_symbols_are_immutable
    sym1 = :test
    sym2 = :test
    assert_same sym1, sym2  # Same object in memory
  end

  def test_strings_are_different_objects
    str1 = "test"
    str2 = "test"
    refute_same str1, str2  # Different objects
  end

  # Blocks, Procs, Lambdas
  def test_block_with_yield
    def method_with_block
      yield(5) if block_given?
    end

    result = method_with_block { |n| n * 2 }
    assert_equal 10, result
  end

  def test_proc_creation
    doubler = Proc.new { |n| n * 2 }
    assert_equal 10, doubler.call(5)
  end

  def test_lambda_creation
    doubler = ->(n) { n * 2 }
    assert_equal 10, doubler.call(5)
  end

  def test_lambda_checks_arguments
    strict = ->(a, b) { a + b }

    # Lambda raises error with wrong argument count
    assert_raises(ArgumentError) { strict.call(1) }
  end

  def test_proc_ignores_extra_arguments
    flexible = Proc.new { |a, b| a.to_i + b.to_i }

    # Proc doesn't raise error, treats missing args as nil
    result = flexible.call(5)
    assert_equal 5, result  # 5 + 0 (nil.to_i = 0)
  end

  # Classes and Objects
  def test_class_instance_variables
    class Counter
      attr_accessor :count

      def initialize
        @count = 0
      end

      def increment
        @count += 1
      end
    end

    counter = Counter.new
    counter.increment
    assert_equal 1, counter.count
  end

  # Modules and Mixins
  def test_module_mixin
    module Greetable
      def greet
        "Hello!"
      end
    end

    class Person
      include Greetable
    end

    person = Person.new
    assert_equal "Hello!", person.greet
  end

  # Method visibility
  def test_private_methods
    class SecretKeeper
      def public_method
        "This is public"
      end

      private

      def secret_method
        "This is secret"
      end
    end

    keeper = SecretKeeper.new
    assert_equal "This is public", keeper.public_method

    assert_raises(NoMethodError) { keeper.secret_method }
  end

  # Truthiness and Falsiness
  def test_ruby_truthiness
    # Only false and nil are falsy in Ruby
    assert_equal true, !!(0)        # 0 is truthy
    assert_equal true, !!("")       # Empty string is truthy
    assert_equal true, !!([])       # Empty array is truthy
    assert_equal false, !!(false)
    assert_equal false, !!(nil)
  end

  # Safe navigation operator
  def test_safe_navigation
    user = { name: "Alice" }
    assert_equal "Alice", user[:name]
    assert_nil user[:email]
    # Safe navigation would be: user&.email
  end

  # Splat operator
  def test_splat_in_method_definition
    def sum(*numbers)
      numbers.reduce(:+)
    end

    assert_equal 15, sum(1, 2, 3, 4, 5)
    assert_equal 10, sum(10)
  end

  def test_splat_in_method_call
    numbers = [1, 2, 3]
    def add(a, b, c)
      a + b + c
    end

    assert_equal 6, add(*numbers)
  end

  # Double splat (keyword arguments)
  def test_double_splat
    def create_user(name:, email:, **options)
      { name: name, email: email, options: options }
    end

    result = create_user(name: "Alice", email: "alice@example.com", age: 30, city: "NYC")
    assert_equal "Alice", result[:name]
    assert_equal({ age: 30, city: "NYC" }, result[:options])
  end

  # Range operations
  def test_ranges
    assert_equal [1, 2, 3, 4, 5], (1..5).to_a
    assert_equal [1, 2, 3, 4], (1...5).to_a  # Exclusive end
    assert (1..10).include?(5)
  end

  # Ternary operator
  def test_ternary_operator
    age = 20
    status = age >= 18 ? "adult" : "minor"
    assert_equal "adult", status
  end

  # Case statements
  def test_case_statement
    def grade_letter(score)
      case score
      when 90..100 then "A"
      when 80..89  then "B"
      when 70..79  then "C"
      else "F"
      end
    end

    assert_equal "A", grade_letter(95)
    assert_equal "B", grade_letter(85)
    assert_equal "F", grade_letter(50)
  end
end

if __FILE__ == $0
  puts "Running Ruby Fundamentals tests...\n\n"
end
