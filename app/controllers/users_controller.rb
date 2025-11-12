# Example Rails Controller - RESTful actions
#
# In real Rails, this would inherit from ApplicationController
# which inherits from ActionController::Base

class UsersController
  attr_reader :params, :request, :response

  def initialize(params = {})
    @params = params
    @request = {}
    @response = {}
  end

  # GET /users
  def index
    # In real Rails:
    # @users = User.all
    # Or with pagination: @users = User.page(params[:page])
    # Or with scoping: @users = User.active.order(created_at: :desc)

    users = [
      { id: 1, name: "Alice", email: "alice@example.com" },
      { id: 2, name: "Bob", email: "bob@example.com" }
    ]

    render_json(users)
  end

  # GET /users/:id
  def show
    # In real Rails:
    # @user = User.find(params[:id])
    # rescue ActiveRecord::RecordNotFound
    #   render json: { error: "User not found" }, status: :not_found

    user_id = params[:id]

    if user_id
      user = { id: user_id, name: "Alice", email: "alice@example.com" }
      render_json(user)
    else
      render_error("User not found", 404)
    end
  end

  # GET /users/new
  def new
    # In real Rails:
    # @user = User.new
    # This renders a form for creating a new user

    render_template("new")
  end

  # POST /users
  def create
    # In real Rails:
    # @user = User.new(user_params)
    #
    # if @user.save
    #   render json: @user, status: :created
    # else
    #   render json: { errors: @user.errors }, status: :unprocessable_entity
    # end

    user_data = params[:user] || {}

    if valid_user_params?(user_data)
      user = { id: rand(1000), **user_data }
      render_json(user, 201)
    else
      render_error("Invalid user data", 422)
    end
  end

  # GET /users/:id/edit
  def edit
    # In real Rails:
    # @user = User.find(params[:id])
    # This renders a form for editing the user

    render_template("edit")
  end

  # PATCH/PUT /users/:id
  def update
    # In real Rails:
    # @user = User.find(params[:id])
    #
    # if @user.update(user_params)
    #   render json: @user
    # else
    #   render json: { errors: @user.errors }, status: :unprocessable_entity
    # end

    user_id = params[:id]
    user_data = params[:user] || {}

    if user_id && valid_user_params?(user_data)
      user = { id: user_id, **user_data }
      render_json(user)
    else
      render_error("Update failed", 422)
    end
  end

  # DELETE /users/:id
  def destroy
    # In real Rails:
    # @user = User.find(params[:id])
    # @user.destroy
    # head :no_content

    user_id = params[:id]

    if user_id
      render_json({ message: "User deleted successfully" })
    else
      render_error("User not found", 404)
    end
  end

  private

  # Strong parameters (Rails security feature)
  def user_params
    # In real Rails:
    # params.require(:user).permit(:name, :email, :age)
    #
    # This prevents mass assignment vulnerabilities

    permitted = [:name, :email, :age]
    params[:user]&.select { |k, _| permitted.include?(k.to_sym) } || {}
  end

  def valid_user_params?(user_data)
    user_data.is_a?(Hash) &&
      user_data[:name] &&
      user_data[:email] &&
      user_data[:email].match?(/\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i)
  end

  # Rendering helpers
  def render_json(data, status = 200)
    @response = { body: data, status: status, content_type: "application/json" }
    puts "Response: #{status} - #{data.inspect}"
  end

  def render_error(message, status = 400)
    @response = { body: { error: message }, status: status }
    puts "Error: #{status} - #{message}"
  end

  def render_template(template)
    @response = { template: template }
    puts "Rendering template: #{template}"
  end
end

# Example with before_action callbacks
class PostsController
  attr_reader :params, :current_user, :post

  def initialize(params = {}, current_user = nil)
    @params = params
    @current_user = current_user
  end

  # In real Rails:
  # before_action :authenticate_user!
  # before_action :set_post, only: [:show, :edit, :update, :destroy]
  # before_action :authorize_user!, only: [:edit, :update, :destroy]

  def index
    # Filtering and searching
    # posts = Post.all
    # posts = posts.where(user_id: params[:user_id]) if params[:user_id]
    # posts = posts.where("title LIKE ?", "%#{params[:search]}%") if params[:search]
    # posts = posts.published if params[:published]
    # posts = posts.order(created_at: :desc).page(params[:page])

    puts "Listing posts with filters: #{params.inspect}"
  end

  def show
    set_post
    puts "Showing post: #{@post.inspect}"
  end

  def create
    # With service object pattern (better for complex logic)
    # result = Posts::Create.call(user: current_user, params: post_params)
    #
    # if result.success?
    #   render json: result.post, status: :created
    # else
    #   render json: { errors: result.errors }, status: :unprocessable_entity
    # end

    authenticate_user!
    puts "Creating post with params: #{params[:post].inspect}"
  end

  def update
    set_post
    authorize_user!
    puts "Updating post: #{@post.inspect}"
  end

  def destroy
    set_post
    authorize_user!
    puts "Deleting post: #{@post.inspect}"
  end

  private

  def set_post
    # @post = Post.find(params[:id])
    @post = { id: params[:id], title: "Sample Post", user_id: 1 }
  end

  def authenticate_user!
    unless @current_user
      puts "Error: Authentication required"
      raise "Unauthorized"
    end
  end

  def authorize_user!
    unless @post[:user_id] == @current_user&.dig(:id)
      puts "Error: Not authorized"
      raise "Forbidden"
    end
  end

  def post_params
    # params.require(:post).permit(:title, :body, :published)
    params[:post]
  end
end

# Example usage:
if __FILE__ == $0
  puts "=== Users Controller Examples ==="

  # Index action
  puts "\n--- GET /users ---"
  controller = UsersController.new({})
  controller.index

  # Show action
  puts "\n--- GET /users/1 ---"
  controller = UsersController.new({ id: 1 })
  controller.show

  # Create action
  puts "\n--- POST /users ---"
  controller = UsersController.new({
    user: { name: "Charlie", email: "charlie@example.com", age: 25 }
  })
  controller.create

  # Update action
  puts "\n--- PATCH /users/1 ---"
  controller = UsersController.new({
    id: 1,
    user: { name: "Alice Updated", email: "alice@example.com" }
  })
  controller.update

  # Delete action
  puts "\n--- DELETE /users/1 ---"
  controller = UsersController.new({ id: 1 })
  controller.destroy

  puts "\n=== Posts Controller Examples ==="

  # With authentication
  puts "\n--- Authenticated Request ---"
  current_user = { id: 1, name: "Alice" }
  controller = PostsController.new({ id: 1 }, current_user)
  controller.show
  controller.update
end
