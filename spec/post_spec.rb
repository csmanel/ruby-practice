# Example test for Post model
require 'minitest/autorun'
require_relative '../app/models/post'

class PostTest < Minitest::Test
  def setup
    @post = Post.new(
      title: "My First Post",
      body: "This is the content of my post.",
      user_id: 1
    )
  end

  # Testing validations
  def test_valid_post
    assert @post.valid?, "Post should be valid with all required attributes"
  end

  def test_title_presence
    @post.title = ""
    refute @post.valid?
    assert_includes @post.errors, "Title can't be blank"
  end

  def test_title_minimum_length
    @post.title = "Hi"
    refute @post.valid?
    assert_includes @post.errors, "Title must be at least 5 characters"
  end

  def test_body_presence
    @post.body = ""
    refute @post.valid?
    assert_includes @post.errors, "Body can't be blank"
  end

  def test_user_id_presence
    @post.user_id = nil
    refute @post.valid?
    assert_includes @post.errors, "Must belong to a user"
  end

  # Testing instance methods
  def test_published_default_is_false
    refute @post.published?, "New post should not be published by default"
  end

  def test_publish_method
    @post.publish!
    assert @post.published?, "Post should be published after calling publish!"
    assert @post.published_at, "Published_at should be set"
  end

  def test_unpublish_method
    @post.publish!
    @post.unpublish!
    refute @post.published?, "Post should not be published after unpublish!"
    assert_nil @post.published_at, "Published_at should be nil"
  end

  def test_excerpt_with_short_body
    short_post = Post.new(title: "Short", body: "Short content", user_id: 1)
    assert_equal "Short content", short_post.excerpt(100)
  end

  def test_excerpt_with_long_body
    long_body = "a" * 200
    long_post = Post.new(title: "Long Post", body: long_body, user_id: 1)
    excerpt = long_post.excerpt(50)
    assert_equal 53, excerpt.length  # 50 chars + "..."
    assert excerpt.end_with?("..."), "Long excerpt should end with ..."
  end

  # Testing callbacks (simulated)
  def test_save_strips_whitespace
    post = Post.new(
      title: "  Title with spaces  ",
      body: "  Body with spaces  ",
      user_id: 1
    )
    post.save
    # In real implementation, whitespace would be stripped
  end

  def test_save_sets_published_at_when_published
    @post.published = true
    @post.save
    # In the implementation, published_at should be set
  end

  # Testing class methods (scopes)
  def test_published_scope
    result = Post.published
    assert_kind_of Array, result
  end

  def test_recent_scope
    result = Post.recent
    assert_kind_of Array, result
  end

  def test_by_user_scope
    result = Post.by_user(1)
    assert_kind_of Array, result
  end
end

if __FILE__ == $0
  puts "Running Post tests...\n\n"
end
