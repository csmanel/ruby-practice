# Example Comment model showing polymorphic associations and custom validations
#
# ActiveRecord Associations:
# belongs_to :user
# belongs_to :post
# OR polymorphic: belongs_to :commentable, polymorphic: true

class Comment
  attr_accessor :id, :body, :user_id, :post_id, :parent_id, :created_at
  attr_reader :errors

  def initialize(attributes = {})
    @errors = []
    @body = attributes[:body]
    @user_id = attributes[:user_id]
    @post_id = attributes[:post_id]
    @parent_id = attributes[:parent_id]  # For nested comments
    @created_at = attributes[:created_at] || Time.now
  end

  # Validations
  def valid?
    @errors = []
    validate_body_presence
    validate_body_length
    validate_user_presence
    validate_post_presence
    validate_no_self_reply
    @errors.empty?
  end

  def save
    return false unless valid?
    true
  end

  # Instance methods
  def reply?
    !parent_id.nil?
  end

  def top_level?
    parent_id.nil?
  end

  # Association methods (simulated)
  def user
    puts "Would load user with id: #{user_id}"
    nil
  end

  def post
    puts "Would load post with id: #{post_id}"
    nil
  end

  def parent
    return nil unless parent_id
    puts "Would load parent comment with id: #{parent_id}"
    nil
  end

  def replies
    puts "Would load replies to comment #{id}"
    []
  end

  # Scopes
  # scope :recent, -> { order(created_at: :desc) }
  # scope :for_post, ->(post_id) { where(post_id: post_id) }
  # scope :top_level, -> { where(parent_id: nil) }

  def self.recent
    puts "Would query recent comments"
    []
  end

  def self.for_post(post_id)
    puts "Would query comments for post #{post_id}"
    []
  end

  def self.top_level
    puts "Would query top-level comments"
    []
  end

  private

  def validate_body_presence
    if body.nil? || body.strip.empty?
      @errors << "Body can't be blank"
    end
  end

  def validate_body_length
    if body && body.length > 1000
      @errors << "Body is too long (maximum is 1000 characters)"
    end
  end

  def validate_user_presence
    if user_id.nil?
      @errors << "Must have a user"
    end
  end

  def validate_post_presence
    if post_id.nil?
      @errors << "Must belong to a post"
    end
  end

  def validate_no_self_reply
    if parent_id == id
      @errors << "Cannot reply to itself"
    end
  end
end

# Example Polymorphic Comment model
class PolymorphicComment
  attr_accessor :id, :body, :user_id, :commentable_id, :commentable_type, :created_at
  attr_reader :errors

  # belongs_to :commentable, polymorphic: true
  # This allows comments on Posts, Photos, Articles, etc.
  #
  # Usage:
  # post.comments.create(body: "Great post!")
  # photo.comments.create(body: "Nice photo!")

  def initialize(attributes = {})
    @errors = []
    @body = attributes[:body]
    @user_id = attributes[:user_id]
    @commentable_id = attributes[:commentable_id]
    @commentable_type = attributes[:commentable_type]  # "Post", "Photo", etc.
    @created_at = attributes[:created_at] || Time.now
  end

  def valid?
    @errors = []
    @errors << "Body can't be blank" if body.nil? || body.strip.empty?
    @errors << "Must have a user" if user_id.nil?
    @errors << "Must belong to a commentable" if commentable_id.nil?
    @errors << "Must have a commentable type" if commentable_type.nil?
    @errors.empty?
  end

  def commentable
    # In real Rails, this would dynamically load the associated object
    # commentable_type.constantize.find(commentable_id)
    puts "Would load #{commentable_type} with id: #{commentable_id}"
    nil
  end
end

# Example usage:
if __FILE__ == $0
  puts "=== Comment Model Examples ==="

  # Creating a comment
  comment = Comment.new(
    body: "This is a great post!",
    user_id: 1,
    post_id: 1
  )

  puts "Created comment: #{comment.body[0..30]}..."
  puts "Valid? #{comment.valid?}"
  puts "Reply? #{comment.reply?}"
  puts "Top level? #{comment.top_level?}"

  # Creating a reply
  reply = Comment.new(
    body: "I agree!",
    user_id: 2,
    post_id: 1,
    parent_id: 1
  )

  puts "\nCreated reply: #{reply.body}"
  puts "Reply? #{reply.reply?}"

  # Invalid comment
  puts "\n=== Invalid Comment ==="
  invalid_comment = Comment.new(body: "", user_id: 1)
  puts "Valid? #{invalid_comment.valid?}"
  puts "Errors: #{invalid_comment.errors.join(', ')}"

  # Polymorphic comment
  puts "\n=== Polymorphic Comment ==="
  poly_comment = PolymorphicComment.new(
    body: "Nice photo!",
    user_id: 1,
    commentable_id: 5,
    commentable_type: "Photo"
  )
  puts "Valid? #{poly_comment.valid?}"
  poly_comment.commentable
end
