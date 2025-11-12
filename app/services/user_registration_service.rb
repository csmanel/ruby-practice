# Service Object Pattern - Common in Rails for complex business logic
#
# Service objects encapsulate business logic that doesn't belong in models or controllers
# They follow the Single Responsibility Principle

class UserRegistrationService
  attr_reader :user, :errors

  def initialize(params)
    @params = params
    @errors = []
    @user = nil
  end

  # Main entry point
  def call
    validate_params
    return failure unless @errors.empty?

    create_user
    return failure unless @user

    send_welcome_email
    log_registration

    success
  end

  # Alternative class method interface
  def self.call(params)
    new(params).call
  end

  def success?
    @success == true
  end

  def failure?
    !success?
  end

  private

  def validate_params
    @errors << "Name is required" if @params[:name].nil? || @params[:name].empty?
    @errors << "Email is required" if @params[:email].nil? || @params[:email].empty?

    if @params[:email] && !valid_email?(@params[:email])
      @errors << "Email format is invalid"
    end

    if @params[:password] && @params[:password].length < 8
      @errors << "Password must be at least 8 characters"
    end
  end

  def create_user
    # In real Rails:
    # @user = User.new(@params)
    # @user.save
    # @errors = @user.errors.full_messages unless @user.persisted?

    @user = {
      id: rand(1000),
      name: @params[:name],
      email: @params[:email],
      created_at: Time.now
    }

    puts "Created user: #{@user[:name]}"
  end

  def send_welcome_email
    # In real Rails:
    # UserMailer.welcome_email(@user).deliver_later

    puts "Sending welcome email to: #{@user[:email]}"
  end

  def log_registration
    puts "Logged registration for user: #{@user[:id]}"
  end

  def valid_email?(email)
    email.match?(/\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i)
  end

  def success
    @success = true
    self
  end

  def failure
    @success = false
    self
  end
end

# Another example: Payment Processing Service
class PaymentProcessingService
  attr_reader :payment, :errors

  def initialize(user:, amount:, payment_method:)
    @user = user
    @amount = amount
    @payment_method = payment_method
    @errors = []
    @payment = nil
  end

  def call
    validate_amount
    return self unless @errors.empty?

    charge_payment
    return self if @errors.any?

    create_payment_record
    send_receipt

    self
  end

  def success?
    @errors.empty? && @payment
  end

  private

  def validate_amount
    @errors << "Amount must be positive" if @amount <= 0
    @errors << "Amount too large" if @amount > 10000
  end

  def charge_payment
    # In real Rails, integrate with Stripe, PayPal, etc.
    # stripe_charge = Stripe::Charge.create(
    #   amount: (@amount * 100).to_i,
    #   currency: 'usd',
    #   customer: @user.stripe_customer_id
    # )

    puts "Charging #{@amount} to payment method: #{@payment_method}"

    # Simulate failure
    if @amount > 5000
      @errors << "Payment declined"
      return
    end

    @transaction_id = "txn_#{rand(10000)}"
  end

  def create_payment_record
    # @payment = Payment.create!(
    #   user: @user,
    #   amount: @amount,
    #   transaction_id: @transaction_id,
    #   payment_method: @payment_method
    # )

    @payment = {
      id: rand(1000),
      user: @user,
      amount: @amount,
      transaction_id: @transaction_id,
      created_at: Time.now
    }

    puts "Created payment record: #{@payment[:id]}"
  end

  def send_receipt
    puts "Sending receipt to user: #{@user[:email]}"
  end
end

# Example: Report Generation Service
class ReportGenerationService
  def initialize(user:, report_type:, date_range:)
    @user = user
    @report_type = report_type
    @date_range = date_range
  end

  def call
    data = fetch_data
    formatted_data = format_data(data)
    generate_file(formatted_data)
    notify_user

    { success: true, file_path: @file_path }
  end

  private

  def fetch_data
    # In real Rails:
    # case @report_type
    # when 'sales'
    #   Order.where(user: @user).where(created_at: @date_range)
    # when 'analytics'
    #   Analytics.for_user(@user).in_range(@date_range)
    # end

    puts "Fetching #{@report_type} data for date range: #{@date_range}"
    []
  end

  def format_data(data)
    puts "Formatting data for report"
    data
  end

  def generate_file(data)
    @file_path = "/tmp/report_#{Time.now.to_i}.pdf"
    puts "Generating report file: #{@file_path}"
  end

  def notify_user
    puts "Notifying user that report is ready"
  end
end

# Example usage:
if __FILE__ == $0
  puts "=== User Registration Service ==="

  # Successful registration
  service = UserRegistrationService.call(
    name: "John Doe",
    email: "john@example.com",
    password: "securepassword123"
  )

  puts "Success? #{service.success?}"
  puts "User: #{service.user.inspect}"

  # Failed registration
  puts "\n--- Failed Registration ---"
  service = UserRegistrationService.call(
    name: "",
    email: "invalid-email"
  )

  puts "Success? #{service.success?}"
  puts "Errors: #{service.errors.join(', ')}"

  puts "\n=== Payment Processing Service ==="

  user = { id: 1, email: "john@example.com" }

  # Successful payment
  service = PaymentProcessingService.new(
    user: user,
    amount: 99.99,
    payment_method: "credit_card"
  )
  result = service.call

  puts "Success? #{result.success?}"
  puts "Payment: #{result.payment.inspect}"

  # Failed payment
  puts "\n--- Failed Payment ---"
  service = PaymentProcessingService.new(
    user: user,
    amount: 6000,
    payment_method: "credit_card"
  )
  result = service.call

  puts "Success? #{result.success?}"
  puts "Errors: #{result.errors.join(', ')}"

  puts "\n=== Report Generation Service ==="
  service = ReportGenerationService.new(
    user: user,
    report_type: "sales",
    date_range: "2024-01-01..2024-12-31"
  )
  result = service.call
  puts "Result: #{result.inspect}"
end
