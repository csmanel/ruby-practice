# Practice Exercises

Hands-on exercises to prepare for Ruby on Rails interviews.

## How to Use

1. Read the problem description
2. Try to solve it yourself first
3. Check the solution file if you get stuck
4. Run your solution to verify it works

## Exercise Categories

### 1. Ruby Fundamentals

#### Exercise 1.1: Array Manipulation
Write methods to:
- Find all numbers in an array greater than a threshold
- Calculate the average of an array of numbers
- Remove duplicates from an array while preserving order
- Find the most frequent element in an array

#### Exercise 1.2: String Processing
Write methods to:
- Check if a string is a palindrome
- Count the occurrences of each character in a string
- Reverse words in a sentence (not the letters)
- Check if two strings are anagrams

#### Exercise 1.3: Hash Operations
Write methods to:
- Invert a hash (swap keys and values)
- Merge multiple hashes with conflict resolution
- Deep merge nested hashes
- Convert array of objects to hash indexed by a key

### 2. ActiveRecord-Style Queries

#### Exercise 2.1: Query Scopes
Create scopes for a User model:
- Users created in the last 30 days
- Users with verified emails
- Users by role (admin, moderator, user)
- Users sorted by activity level

#### Exercise 2.2: Associations
Design models with associations:
- Library system (Library, Book, Author, Member, Loan)
- E-commerce (User, Product, Order, OrderItem, Category)
- Blog platform (User, Post, Comment, Tag)

#### Exercise 2.3: Validations
Create custom validators:
- URL validator
- Phone number validator
- Credit card validator (Luhn algorithm)
- Date range validator

### 3. Rails Patterns

#### Exercise 3.1: Service Objects
Create service objects for:
- User authentication
- Order processing
- File upload handling
- Email campaign sending

#### Exercise 3.2: Concerns
Create concerns for:
- Soft deletion (acts_as_paranoid pattern)
- Taggable behavior
- Commentable behavior
- Timestamps management

#### Exercise 3.3: Callbacks
Implement before/after callbacks for:
- Sending welcome email after user creation
- Updating cache after model update
- Generating slug before save
- Cleaning up associations before destroy

### 4. Algorithm Problems

#### Exercise 4.1: FizzBuzz
Classic interview problem with variations.

#### Exercise 4.2: Two Sum
Given an array of integers and a target, find two numbers that add up to the target.

#### Exercise 4.3: Valid Parentheses
Check if a string of parentheses/brackets is balanced.

#### Exercise 4.4: Linked List
Implement basic linked list operations (in Ruby, even though arrays exist).

## Interview Question Practice

### Common Questions to Prepare

1. **Explain the difference between `map` and `each`**
   - Practice: Write examples showing when to use each

2. **What's the difference between a class variable and an instance variable?**
   - Practice: Create examples demonstrating scope differences

3. **How do you prevent N+1 queries?**
   - Practice: Write examples using `includes`, `joins`, `eager_load`

4. **Explain ActiveRecord callbacks and their order**
   - Practice: Create a model with multiple callbacks and log execution order

5. **What's the difference between `where` and `find_by`?**
   - Practice: Write examples showing return values and error handling

6. **How do you implement pagination?**
   - Practice: Implement manual pagination logic

7. **Explain polymorphic associations**
   - Practice: Create a comment system that works on multiple models

8. **What are concerns and when would you use them?**
   - Practice: Extract common behavior into a concern

9. **Difference between `delete` and `destroy`**
   - Practice: Show callback execution differences

10. **Explain the Asset Pipeline**
    - Be ready to discuss: Sprockets, precompilation, fingerprinting

## Additional Practice

### Code Review Practice
Review the code in [exercises/code_review/](code_review/) and identify:
- Potential bugs
- Security vulnerabilities
- Performance issues
- Code smell and refactoring opportunities

### Refactoring Practice
Take poorly written code and refactor it following:
- SOLID principles
- DRY principle
- Rails conventions
- Design patterns

## Time-Based Challenges

Try to solve these under time pressure:

### 15-Minute Challenges
- Implement a basic shopping cart
- Create a voting system
- Build a simple URL shortener

### 30-Minute Challenges
- Implement user authentication from scratch
- Create a RESTful API for a blog
- Build a notification system

### 1-Hour Challenges
- Create a complete CRUD application
- Implement a search feature with filters
- Build a real-time chat (without actual WebSockets)

## Testing Practice

For each exercise:
1. Write tests first (TDD approach)
2. Make tests pass
3. Refactor
4. Add edge case tests

## Resources

- Ruby documentation: https://ruby-doc.org/
- Rails Guides: https://guides.rubyonrails.org/
- Ruby Style Guide: https://rubystyle.guide/
- Rails API: https://api.rubyonrails.org/

## Tips for Interview Success

1. **Think Out Loud**: Explain your reasoning as you code
2. **Ask Questions**: Clarify requirements before coding
3. **Start Simple**: Get a working solution first, then optimize
4. **Test Your Code**: Write tests or at least test cases
5. **Consider Edge Cases**: Think about nil, empty, and invalid inputs
6. **Know Your Ruby**: Be comfortable with Enumerable methods
7. **Understand Rails Magic**: Know what Rails does behind the scenes
8. **Practice Whiteboarding**: Code without IDE assistance
9. **Time Management**: Don't spend too long on one problem
10. **Review Common Patterns**: Service objects, concerns, decorators

## Next Steps

1. Complete exercises in order
2. Time yourself on each exercise
3. Review solutions and compare approaches
4. Practice explaining your code out loud
5. Do mock interviews with peers
