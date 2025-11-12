# Example User model demonstrating ActiveRecord patterns
#
# In a real Rails app, this would inherit from ApplicationRecord
# Here we're showing the patterns you'd use

class User
  attr_accessor :id, :name, :email, :age, :created_at, :updated_at
  attr_reader :errors

  # Simulating ActiveRecord associations
  # has_many :posts, dependent: :destroy
  # has_many :comments
  # has_one :profile

  def initialize(attributes = {})
    @errors = []
    @name = attributes[:name]
    @email = attributes[:email]
    @age = attributes[:age]
    @created_at = attributes[:created_at] || Time.now
    @updated_at = attributes[:updated_at] || Time.now
  end

  # Validations (ActiveRecord-style)
  def valid?
    @errors = []
    validate_presence_of_name
    validate_email_format
    validate_age_range
    @errors.empty?
  end

  # Instance methods
  def adult?
    age && age >= 18
  end

  def full_name
    name
  end

  def save
    return false unless valid?
    # In real ActiveRecord, this would persist to database
    @updated_at = Time.now
    true
  end

  def update(attributes)
    attributes.each do |key, value|
      send("#{key}=", value) if respond_to?("#{key}=")
    end
    save
  end

  # Class methods (like ActiveRecord scopes)
  def self.where(conditions)
    # Simulating ActiveRecord query interface
    # User.where(age: 25)
    puts "Would query: #{conditions.inspect}"
    []
  end

  def self.find(id)
    # Simulating find
    new(id: id, name: "Sample User", email: "user@example.com", age: 25)
  end

  def self.find_by(conditions)
    # Simulating find_by
    # User.find_by(email: "user@example.com")
    puts "Would find by: #{conditions.inspect}"
    nil
  end

  # Scope examples (in real Rails)
  # scope :adults, -> { where('age >= ?', 18) }
  # scope :recent, -> { where('created_at > ?', 1.week.ago) }
  # scope :by_name, ->(name) { where(name: name) }

  def self.adults
    # Simulating scope
    puts "Would query adults (age >= 18)"
    []
  end

  private

  def validate_presence_of_name
    if name.nil? || name.strip.empty?
      @errors << "Name can't be blank"
    end
  end

  def validate_email_format
    if email.nil? || !email.match?(/\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i)
      @errors << "Email is invalid"
    end
  end

  def validate_age_range
    if age && (age < 0 || age > 150)
      @errors << "Age must be between 0 and 150"
    end
  end
end

# Example usage:
if __FILE__ == $0
  puts "=== User Model Examples ==="

  # Creating a user
  user = User.new(name: "John Doe", email: "john@example.com", age: 30)
  puts "\nCreated user: #{user.name}"
  puts "Valid? #{user.valid?}"
  puts "Adult? #{user.adult?}"

  # Invalid user
  invalid_user = User.new(name: "", email: "invalid-email")
  puts "\nInvalid user valid? #{invalid_user.valid?}"
  puts "Errors: #{invalid_user.errors.join(', ')}"

  # Class methods
  puts "\n=== Class Methods ==="
  User.find(1)
  User.find_by(email: "john@example.com")
  User.where(age: 25)
  User.adults
end
