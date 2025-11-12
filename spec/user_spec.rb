# Example test file using Minitest
# In Rails, you might use RSpec instead, but Minitest comes with Ruby
require 'minitest/autorun'
require_relative '../app/models/user'

class UserTest < Minitest::Test
  # Setup runs before each test
  def setup
    @user = User.new(
      name: "John Doe",
      email: "john@example.com",
      age: 30
    )
  end

  # Teardown runs after each test (optional)
  def teardown
    # Clean up if needed
  end

  # Test naming convention: test_description_of_what_is_being_tested
  def test_valid_user
    assert @user.valid?, "User should be valid with correct attributes"
  end

  def test_user_without_name_is_invalid
    @user.name = ""
    refute @user.valid?, "User should be invalid without name"
    assert_includes @user.errors, "Name can't be blank"
  end

  def test_user_without_email_is_invalid
    @user.email = nil
    refute @user.valid?
    assert_includes @user.errors, "Email is invalid"
  end

  def test_user_with_invalid_email_format
    invalid_emails = [
      "not-an-email",
      "@example.com",
      "user@",
      "user space@example.com"
    ]

    invalid_emails.each do |invalid_email|
      @user.email = invalid_email
      refute @user.valid?, "#{invalid_email} should be invalid"
    end
  end

  def test_user_with_valid_email_formats
    valid_emails = [
      "user@example.com",
      "USER@foo.COM",
      "first.last@foo.bar.com",
      "user+tag@example.com"
    ]

    valid_emails.each do |valid_email|
      @user.email = valid_email
      assert @user.valid?, "#{valid_email} should be valid"
    end
  end

  def test_user_age_validation
    @user.age = -1
    refute @user.valid?
    assert_includes @user.errors, "Age must be between 0 and 150"

    @user.age = 200
    refute @user.valid?
    assert_includes @user.errors, "Age must be between 0 and 150"
  end

  def test_adult_method
    @user.age = 18
    assert @user.adult?, "User should be adult at age 18"

    @user.age = 17
    refute @user.adult?, "User should not be adult at age 17"

    @user.age = nil
    refute @user.adult?, "User with nil age should not be adult"
  end

  def test_save_valid_user
    assert @user.save, "Should save valid user"
  end

  def test_save_invalid_user
    @user.name = ""
    refute @user.save, "Should not save invalid user"
  end

  def test_update_user
    assert @user.update(name: "Jane Doe", age: 25)
    assert_equal "Jane Doe", @user.name
    assert_equal 25, @user.age
  end

  def test_class_methods
    # Testing class methods (these would actually query database in real Rails)
    result = User.where(age: 25)
    assert_kind_of Array, result

    user = User.find(1)
    assert_kind_of User, user

    result = User.find_by(email: "test@example.com")
    # In real Rails, would return User or nil
  end
end

# Run tests if this file is executed directly
if __FILE__ == $0
  puts "Running User tests...\n\n"
end
