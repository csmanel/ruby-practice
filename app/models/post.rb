# Example Post model showing associations and callbacks
#
# ActiveRecord Associations:
# belongs_to :user
# has_many :comments, dependent: :destroy
# has_many :tags, through: :post_tags

class Post
  attr_accessor :id, :title, :body, :user_id, :published, :published_at, :created_at
  attr_reader :errors

  def initialize(attributes = {})
    @errors = []
    @title = attributes[:title]
    @body = attributes[:body]
    @user_id = attributes[:user_id]
    @published = attributes[:published] || false
    @published_at = attributes[:published_at]
    @created_at = attributes[:created_at] || Time.now
  end

  # Validations
  def valid?
    @errors = []
    validate_title_presence
    validate_title_length
    validate_body_presence
    validate_user_presence
    @errors.empty?
  end

  # Callbacks (in real ActiveRecord)
  # before_save :set_published_at
  # after_create :notify_subscribers
  # before_validation :strip_whitespace

  def save
    strip_whitespace  # before_validation callback
    return false unless valid?

    set_published_at  # before_save callback
    # Save to database...

    notify_subscribers  # after_create callback
    true
  end

  # Instance methods
  def published?
    @published
  end

  def publish!
    @published = true
    @published_at = Time.now
    save
  end

  def unpublish!
    @published = false
    @published_at = nil
    save
  end

  def excerpt(length = 100)
    return "" unless body
    body.length > length ? "#{body[0...length]}..." : body
  end

  # Scopes (in real Rails)
  # scope :published, -> { where(published: true) }
  # scope :recent, -> { where('created_at > ?', 1.week.ago).order(created_at: :desc) }
  # scope :by_user, ->(user_id) { where(user_id: user_id) }

  def self.published
    puts "Would query published posts"
    []
  end

  def self.recent
    puts "Would query recent posts"
    []
  end

  def self.by_user(user_id)
    puts "Would query posts by user #{user_id}"
    []
  end

  # Association methods (simulated)
  def user
    # In real Rails: User.find(user_id)
    puts "Would load user with id: #{user_id}"
    nil
  end

  def comments
    # In real Rails: Comment.where(post_id: id)
    puts "Would load comments for post #{id}"
    []
  end

  private

  def validate_title_presence
    if title.nil? || title.strip.empty?
      @errors << "Title can't be blank"
    end
  end

  def validate_title_length
    if title && title.length < 5
      @errors << "Title must be at least 5 characters"
    end
  end

  def validate_body_presence
    if body.nil? || body.strip.empty?
      @errors << "Body can't be blank"
    end
  end

  def validate_user_presence
    if user_id.nil?
      @errors << "Must belong to a user"
    end
  end

  def strip_whitespace
    @title = @title&.strip
    @body = @body&.strip
  end

  def set_published_at
    if published? && @published_at.nil?
      @published_at = Time.now
    end
  end

  def notify_subscribers
    # In real app, would send notifications
    puts "Notifying subscribers about new post: #{title}"
  end
end

# Example usage:
if __FILE__ == $0
  puts "=== Post Model Examples ==="

  # Creating a post
  post = Post.new(
    title: "My First Post",
    body: "This is the content of my first post. It's pretty interesting!",
    user_id: 1
  )

  puts "Created post: #{post.title}"
  puts "Valid? #{post.valid?}"
  puts "Published? #{post.published?}"
  puts "Excerpt: #{post.excerpt(30)}"

  # Publishing a post
  puts "\n=== Publishing Post ==="
  post.publish!
  puts "Published? #{post.published?}"
  puts "Published at: #{post.published_at}"

  # Invalid post
  puts "\n=== Invalid Post ==="
  invalid_post = Post.new(title: "Hi", body: "")
  puts "Valid? #{invalid_post.valid?}"
  puts "Errors: #{invalid_post.errors.join(', ')}"

  # Scopes
  puts "\n=== Scopes ==="
  Post.published
  Post.recent
  Post.by_user(1)
end
