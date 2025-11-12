# Ruby OOP Concepts - Common Interview Topics

# ============================================
# 1. CLASSES AND OBJECTS
# ============================================

class Animal
  # Class variable (shared across all instances)
  @@count = 0

  # Class constant
  KINGDOM = "Animalia"

  # attr_reader creates getter methods
  # attr_writer creates setter methods
  # attr_accessor creates both
  attr_accessor :name, :age
  attr_reader :species

  def initialize(name, species, age = 0)
    @name = name        # Instance variable
    @species = species
    @age = age
    @@count += 1
  end

  # Instance method
  def speak
    "Some generic animal sound"
  end

  def info
    "#{@name} is a #{@species}, aged #{@age}"
  end

  # Class method (two ways to define)
  def self.count
    @@count
  end

  class << self
    def total_animals
      @@count
    end

    def kingdom
      KINGDOM
    end
  end
end

# ============================================
# 2. INHERITANCE
# ============================================

class Dog < Animal
  attr_accessor :breed

  def initialize(name, age = 0, breed = "Mixed")
    super(name, "Dog", age)  # Call parent constructor
    @breed = breed
  end

  # Override parent method
  def speak
    "Woof!"
  end

  def fetch
    "#{@name} is fetching the ball!"
  end
end

class Cat < Animal
  def initialize(name, age = 0)
    super(name, "Cat", age)
  end

  # Override parent method
  def speak
    "Meow!"
  end

  def purr
    "#{@name} is purring..."
  end
end

# ============================================
# 3. MODULES AND MIXINS
# ============================================

# Module as namespace
module Utilities
  def self.format_currency(amount)
    "$#{sprintf('%.2f', amount)}"
  end
end

# Module as mixin (shared behavior)
module Swimmable
  def swim
    "#{name} is swimming!"
  end

  def dive
    "#{name} is diving underwater!"
  end
end

module Flyable
  def fly
    "#{name} is flying!"
  end

  def land
    "#{name} is landing!"
  end
end

class Duck < Animal
  include Swimmable  # Mixin for instance methods
  include Flyable

  def initialize(name, age = 0)
    super(name, "Duck", age)
  end

  def speak
    "Quack!"
  end
end

# ============================================
# 4. METHOD VISIBILITY
# ============================================

class BankAccount
  attr_reader :balance

  def initialize(initial_balance)
    @balance = initial_balance
  end

  # Public method (default)
  def deposit(amount)
    if valid_amount?(amount)
      @balance += amount
      log_transaction("Deposited #{amount}")
      true
    else
      false
    end
  end

  def withdraw(amount)
    if valid_amount?(amount) && sufficient_funds?(amount)
      @balance -= amount
      log_transaction("Withdrew #{amount}")
      true
    else
      false
    end
  end

  protected

  # Protected methods can be called by instances of the same class or subclasses
  def sufficient_funds?(amount)
    @balance >= amount
  end

  private

  # Private methods can only be called within the instance
  def valid_amount?(amount)
    amount > 0
  end

  def log_transaction(message)
    puts "[#{Time.now}] #{message}"
  end
end

# ============================================
# 5. BLOCKS, PROCS, AND LAMBDAS
# ============================================

class BlockExamples
  # Method that accepts a block
  def self.repeat(times)
    times.times do |i|
      yield(i) if block_given?
    end
  end

  # Method using block for custom behavior
  def self.with_timing
    start_time = Time.now
    result = yield if block_given?
    end_time = Time.now
    puts "Execution time: #{end_time - start_time} seconds"
    result
  end

  # Storing a Proc
  def self.proc_example
    # Proc: doesn't check argument count, returns from method
    greeting = Proc.new { |name| "Hello, #{name}!" }
    puts greeting.call("Alice")

    # Alternative syntax
    greeting2 = proc { |name| "Hi, #{name}!" }
    puts greeting2.call("Bob")
  end

  # Lambda example
  def self.lambda_example
    # Lambda: checks argument count, returns from lambda itself
    greeting = lambda { |name| "Hello, #{name}!" }
    puts greeting.call("Alice")

    # Alternative syntax (stabby lambda)
    greeting2 = ->(name) { "Hi, #{name}!" }
    puts greeting2.call("Bob")

    # Lambda with multiple arguments
    add = ->(a, b) { a + b }
    puts "2 + 3 = #{add.call(2, 3)}"
  end
end

# ============================================
# 6. SINGLETON METHODS AND EIGENCLASS
# ============================================

class Singleton
  def regular_method
    "This is a regular method"
  end
end

obj = Singleton.new

# Define method only for this specific instance
def obj.singleton_method
  "This method only exists for this instance"
end

# ============================================
# 7. METHOD MISSING (METAPROGRAMMING)
# ============================================

class DynamicAttributes
  def initialize
    @attributes = {}
  end

  def method_missing(method_name, *args)
    method_string = method_name.to_s

    if method_string.end_with?('=')
      # Setter
      attribute_name = method_string.chop.to_sym
      @attributes[attribute_name] = args.first
    else
      # Getter
      @attributes[method_name]
    end
  end

  def respond_to_missing?(method_name, include_private = false)
    true
  end
end

# ============================================
# 8. COMMON ENUMERABLE METHODS
# ============================================

class EnumerableExamples
  def self.demonstrate
    numbers = [1, 2, 3, 4, 5]

    # map - transform each element
    doubled = numbers.map { |n| n * 2 }

    # select/filter - keep elements that match condition
    evens = numbers.select { |n| n.even? }

    # reject - remove elements that match condition
    odds = numbers.reject { |n| n.even? }

    # reduce/inject - accumulate values
    sum = numbers.reduce(0) { |acc, n| acc + n }
    product = numbers.reduce(1, :*)

    # each_with_index
    numbers.each_with_index do |num, idx|
      puts "Index #{idx}: #{num}"
    end

    # find/detect - return first match
    first_even = numbers.find { |n| n.even? }

    # any? and all?
    has_even = numbers.any?(&:even?)
    all_positive = numbers.all? { |n| n > 0 }

    # group_by
    words = ["cat", "dog", "bird", "cow"]
    by_length = words.group_by(&:length)
  end
end

# ============================================
# DEMONSTRATION
# ============================================

if __FILE__ == $0
  puts "=== CLASSES AND OBJECTS ==="
  dog = Dog.new("Buddy", 3, "Golden Retriever")
  puts dog.info
  puts dog.speak
  puts "Total animals: #{Animal.count}"

  cat = Cat.new("Whiskers", 2)
  puts cat.info
  puts cat.speak
  puts "Total animals: #{Animal.count}"

  puts "\n=== INHERITANCE ==="
  puts dog.fetch

  puts "\n=== MODULES AND MIXINS ==="
  duck = Duck.new("Donald", 4)
  puts duck.speak
  puts duck.swim
  puts duck.fly

  puts "\n=== UTILITY MODULE ==="
  puts Utilities.format_currency(1234.5)

  puts "\n=== METHOD VISIBILITY ==="
  account = BankAccount.new(1000)
  account.deposit(500)
  account.withdraw(200)
  puts "Balance: #{account.balance}"

  puts "\n=== BLOCKS ==="
  BlockExamples.repeat(3) { |i| puts "Iteration #{i}" }

  puts "\n=== TIMING WITH BLOCKS ==="
  BlockExamples.with_timing do
    sleep(0.1)
    "Task completed"
  end

  puts "\n=== PROCS ==="
  BlockExamples.proc_example

  puts "\n=== LAMBDAS ==="
  BlockExamples.lambda_example

  puts "\n=== DYNAMIC ATTRIBUTES ==="
  obj = DynamicAttributes.new
  obj.name = "John"
  obj.age = 30
  puts "Name: #{obj.name}, Age: #{obj.age}"

  puts "\n=== ENUMERABLE METHODS ==="
  numbers = [1, 2, 3, 4, 5]
  puts "Original: #{numbers.inspect}"
  puts "Doubled: #{numbers.map { |n| n * 2 }.inspect}"
  puts "Evens: #{numbers.select(&:even?).inspect}"
  puts "Sum: #{numbers.reduce(:+)}"
end
