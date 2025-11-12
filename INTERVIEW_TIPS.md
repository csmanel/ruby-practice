# Ruby on Rails Interview Tips & Quick Reference

## Ruby Syntax Quick Reference

### Common Enumerable Methods
```ruby
# map - transform each element
[1, 2, 3].map { |n| n * 2 }  # [2, 4, 6]

# select - filter elements that match
[1, 2, 3, 4].select(&:even?)  # [2, 4]

# reduce - accumulate into single value
[1, 2, 3, 4].reduce(:+)  # 10

# find - return first match
[1, 2, 3, 4].find { |n| n > 2 }  # 3

# any? / all?
[1, 2, 3].any?(&:even?)  # true
[2, 4, 6].all?(&:even?)  # true

# group_by - organize into hash
["cat", "dog", "bird"].group_by(&:length)
# {3=>["cat", "dog"], 4=>["bird"]}
```

### Blocks, Procs, and Lambdas
```ruby
# Block
[1, 2, 3].each { |n| puts n }

# Proc - flexible argument count
my_proc = Proc.new { |a, b| a + b }
my_proc.call(1)  # No error, b is nil

# Lambda - strict argument count
my_lambda = ->(a, b) { a + b }
my_lambda.call(1)  # ArgumentError!
```

### Class and Module Syntax
```ruby
class User
  attr_accessor :name  # Creates getter and setter
  attr_reader :id      # Getter only
  attr_writer :email   # Setter only

  def initialize(name)
    @name = name  # Instance variable
  end

  def self.all  # Class method
    # ...
  end

  private  # Everything below is private

  def secret_method
    # ...
  end
end

# Module as mixin
module Searchable
  def search(query)
    # ...
  end
end

class Product
  include Searchable  # Instance methods
  extend Searchable   # Class methods
end
```

## ActiveRecord Patterns

### Associations
```ruby
class User < ApplicationRecord
  has_many :posts, dependent: :destroy
  has_many :comments
  has_one :profile
  has_many :authored_books, class_name: "Book", foreign_key: "author_id"
end

class Post < ApplicationRecord
  belongs_to :user
  has_many :comments, dependent: :destroy
  has_many :tags, through: :post_tags
end

class Comment < ApplicationRecord
  belongs_to :user
  belongs_to :post
  belongs_to :commentable, polymorphic: true  # Polymorphic
end
```

### Queries
```ruby
# Basic queries
User.all
User.first
User.last
User.find(1)           # Raises error if not found
User.find_by(email: "user@example.com")  # Returns nil if not found

# Where clauses
User.where(age: 25)
User.where("age > ?", 18)
User.where.not(status: "deleted")

# Chaining
User.where(active: true).order(created_at: :desc).limit(10)

# Joins (to add conditions on associations)
User.joins(:posts).where(posts: { published: true })

# Includes (eager loading to prevent N+1)
User.includes(:posts, :comments)

# Select specific columns
User.select(:id, :name, :email)

# Pluck (returns array of values)
User.pluck(:email)  # ["user1@example.com", "user2@example.com"]
```

### Scopes
```ruby
class Post < ApplicationRecord
  scope :published, -> { where(published: true) }
  scope :recent, -> { where('created_at > ?', 1.week.ago) }
  scope :by_user, ->(user_id) { where(user_id: user_id) }

  # Can chain scopes
  # Post.published.recent
end
```

### Validations
```ruby
class User < ApplicationRecord
  validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  validates :age, numericality: { greater_than: 0 }
  validates :username, length: { minimum: 3, maximum: 20 }
  validates :email, format: { with: URI::MailTo::EMAIL_REGEXP }

  # Custom validation
  validate :custom_validation_method

  private

  def custom_validation_method
    if some_condition
      errors.add(:attribute, "error message")
    end
  end
end
```

### Callbacks
```ruby
class User < ApplicationRecord
  before_validation :normalize_email
  before_save :encrypt_password
  after_create :send_welcome_email
  before_destroy :cleanup_associations

  private

  def normalize_email
    self.email = email.downcase.strip
  end
end
```

## Controllers

### RESTful Actions
```ruby
class UsersController < ApplicationController
  before_action :set_user, only: [:show, :edit, :update, :destroy]
  before_action :authenticate_user!

  def index
    @users = User.all
  end

  def show
    # @user set by before_action
  end

  def new
    @user = User.new
  end

  def create
    @user = User.new(user_params)
    if @user.save
      redirect_to @user, notice: 'User created.'
    else
      render :new
    end
  end

  def edit
    # @user set by before_action
  end

  def update
    if @user.update(user_params)
      redirect_to @user, notice: 'User updated.'
    else
      render :edit
    end
  end

  def destroy
    @user.destroy
    redirect_to users_url, notice: 'User deleted.'
  end

  private

  def set_user
    @user = User.find(params[:id])
  end

  def user_params
    params.require(:user).permit(:name, :email, :age)
  end
end
```

## Common Interview Questions

### 1. N+1 Query Problem
**Problem:**
```ruby
# BAD - N+1 query
users = User.all
users.each do |user|
  puts user.posts.count  # Queries for each user!
end
```

**Solution:**
```ruby
# GOOD - eager loading
users = User.includes(:posts)
users.each do |user|
  puts user.posts.count  # No additional queries
end
```

### 2. Difference between `delete` and `destroy`
```ruby
user.delete   # Removes from DB, skips callbacks
user.destroy  # Removes from DB, runs callbacks
```

### 3. Difference between `where` and `find_by`
```ruby
User.where(email: "user@example.com")  # Returns ActiveRecord::Relation (array-like)
User.find_by(email: "user@example.com")  # Returns single User or nil
```

### 4. has_many :through vs has_and_belongs_to_many
```ruby
# has_and_belongs_to_many - simple join table, no extra attributes
class Student
  has_and_belongs_to_many :courses
end

# has_many :through - join model with additional attributes
class Student
  has_many :enrollments
  has_many :courses, through: :enrollments
end

class Enrollment
  belongs_to :student
  belongs_to :course
  # Can have additional fields like grade, enrolled_at
end
```

### 5. What are concerns?
```ruby
# app/models/concerns/taggable.rb
module Taggable
  extend ActiveSupport::Concern

  included do
    has_many :tags, as: :taggable
    scope :tagged_with, ->(tag) { joins(:tags).where(tags: { name: tag }) }
  end

  def tag_names
    tags.pluck(:name)
  end
end

# Usage
class Post < ApplicationRecord
  include Taggable
end
```

## Testing

### Minitest
```ruby
class UserTest < Minitest::Test
  def setup
    @user = User.new(name: "Test")
  end

  def test_valid_user
    assert @user.valid?
  end

  def test_name_required
    @user.name = nil
    refute @user.valid?
  end
end
```

### RSpec
```ruby
RSpec.describe User do
  describe "validations" do
    it "is valid with valid attributes" do
      user = User.new(name: "Test", email: "test@example.com")
      expect(user).to be_valid
    end

    it "is invalid without a name" do
      user = User.new(name: nil)
      expect(user).not_to be_valid
    end
  end

  describe "#adult?" do
    it "returns true for users 18 or older" do
      user = User.new(age: 18)
      expect(user.adult?).to be true
    end
  end
end
```

## Time Complexity

Know these for algorithm questions:
- O(1) - Constant: Hash lookup, array access by index
- O(log n) - Logarithmic: Binary search
- O(n) - Linear: Single loop through array
- O(n log n) - Log-linear: Efficient sorting (merge sort, quick sort)
- O(n²) - Quadratic: Nested loops
- O(2ⁿ) - Exponential: Recursive fibonacci without memoization

## Common Patterns

### Service Objects
```ruby
class UserRegistration
  def initialize(params)
    @params = params
  end

  def call
    user = User.new(@params)
    if user.save
      send_welcome_email(user)
      log_registration(user)
      { success: true, user: user }
    else
      { success: false, errors: user.errors }
    end
  end

  def self.call(params)
    new(params).call
  end
end

# Usage
result = UserRegistration.call(params)
```

### Decorators
```ruby
class UserDecorator
  def initialize(user)
    @user = user
  end

  def full_name
    "#{@user.first_name} #{@user.last_name}"
  end

  def formatted_created_at
    @user.created_at.strftime("%B %d, %Y")
  end

  # Delegate other methods to user
  def method_missing(method, *args, &block)
    @user.send(method, *args, &block)
  end
end
```

## Interview Strategy

1. **Clarify requirements** - Ask questions before coding
2. **Think out loud** - Explain your approach
3. **Start simple** - Get a working solution first
4. **Consider edge cases** - nil, empty, invalid inputs
5. **Discuss trade-offs** - Time vs space complexity
6. **Write clean code** - Proper naming, structure
7. **Test your code** - Walk through with examples

## Last-Minute Review

### Must Know
- Enumerable methods (map, select, reduce, etc.)
- ActiveRecord associations and queries
- N+1 query prevention
- MVC pattern
- RESTful routing
- Validations and callbacks
- Blocks, procs, lambdas
- Class vs instance methods
- Public, private, protected

### Good to Know
- Service objects
- Concerns
- Decorators
- Background jobs (Sidekiq)
- Caching strategies
- Asset pipeline
- Security (CSRF, SQL injection, XSS)

Good luck with your interview!
