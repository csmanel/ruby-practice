# Getting Started with Ruby on Rails Practice

Welcome to your Ruby on Rails interview practice repository! This repo contains examples, exercises, and tests to help you prepare for your interview.

## Repository Structure

```
ruby-rails-practice/
├── README.md                           # Main documentation
├── GETTING_STARTED.md                  # This file
├── INTERVIEW_TIPS.md                   # Quick reference and tips
├── run_examples.sh                     # Run all examples and tests
│
├── app/
│   ├── models/                         # ActiveRecord-style models
│   │   ├── user.rb                     # User model with validations
│   │   ├── post.rb                     # Post model with callbacks
│   │   └── comment.rb                  # Comment model (polymorphic)
│   ├── controllers/                    # Controller examples
│   │   └── users_controller.rb         # RESTful controller
│   └── services/                       # Service objects pattern
│       └── user_registration_service.rb
│
├── lib/                                # Ruby utilities
│   └── ruby_oop_examples.rb            # OOP concepts and patterns
│
├── spec/                               # Test files
│   ├── user_spec.rb                    # Model tests
│   ├── post_spec.rb                    # Model tests
│   └── ruby_fundamentals_spec.rb       # Ruby fundamentals tests
│
└── exercises/                          # Practice problems
    ├── README.md                       # Exercise descriptions
    ├── fizzbuzz.rb                     # Classic interview problem
    ├── array_problems.rb               # Array manipulation problems
    └── string_problems.rb              # String processing problems
```

## Quick Start

### 1. Run All Examples
```bash
./run_examples.sh
```

This will execute all example files and tests to verify everything works.

### 2. Run Individual Examples

#### Models
```bash
ruby app/models/user.rb
ruby app/models/post.rb
ruby app/models/comment.rb
```

#### Controllers
```bash
ruby app/controllers/users_controller.rb
```

#### Service Objects
```bash
ruby app/services/user_registration_service.rb
```

#### Ruby OOP Examples
```bash
ruby lib/ruby_oop_examples.rb
```

### 3. Run Tests
```bash
# All tests
ruby spec/user_spec.rb
ruby spec/post_spec.rb
ruby spec/ruby_fundamentals_spec.rb

# Or run with verbose output
ruby spec/user_spec.rb -v
```

### 4. Practice Exercises
```bash
# Run exercise files
ruby exercises/fizzbuzz.rb
ruby exercises/array_problems.rb
ruby exercises/string_problems.rb
```

## Learning Path

### Day 1: Ruby Fundamentals
1. Read through [lib/ruby_oop_examples.rb](lib/ruby_oop_examples.rb)
2. Run the file and observe the output
3. Modify examples to test your understanding
4. Complete exercises in [exercises/string_problems.rb](exercises/string_problems.rb)

### Day 2: Arrays and Algorithms
1. Study [exercises/array_problems.rb](exercises/array_problems.rb)
2. Try to solve each problem before looking at the solution
3. Practice FizzBuzz variations
4. Time yourself on algorithm problems

### Day 3: ActiveRecord and Models
1. Review [app/models/](app/models/)
2. Study associations, validations, callbacks
3. Run tests in [spec/](spec/)
4. Write your own model with tests

### Day 4: Controllers and Patterns
1. Study [app/controllers/users_controller.rb](app/controllers/users_controller.rb)
2. Learn RESTful actions
3. Review service objects in [app/services/](app/services/)
4. Practice explaining MVC pattern out loud

### Day 5: Interview Preparation
1. Review [INTERVIEW_TIPS.md](INTERVIEW_TIPS.md)
2. Practice common interview questions
3. Do timed coding challenges
4. Review your weak areas

## Key Topics to Master

### Must Know
- [ ] Enumerable methods (map, select, reduce, find, etc.)
- [ ] Blocks, procs, and lambdas
- [ ] Classes, modules, and mixins
- [ ] Method visibility (public, private, protected)
- [ ] ActiveRecord associations
- [ ] ActiveRecord queries (where, find, includes, joins)
- [ ] N+1 query problem and solutions
- [ ] Validations and callbacks
- [ ] RESTful routing and controllers
- [ ] MVC pattern

### Should Know
- [ ] Scopes vs class methods
- [ ] Service objects
- [ ] Concerns
- [ ] Polymorphic associations
- [ ] Strong parameters
- [ ] Callbacks order
- [ ] delete vs destroy
- [ ] Time complexity basics

### Nice to Know
- [ ] Decorators
- [ ] Background jobs
- [ ] Caching strategies
- [ ] Asset pipeline
- [ ] Security (CSRF, XSS, SQL injection)

## Practice Schedule

### Quick Review (15 minutes)
- Run one example file
- Solve one FizzBuzz variation
- Review one concept in INTERVIEW_TIPS.md

### Medium Practice (30 minutes)
- Solve 2-3 array or string problems
- Write tests for a model
- Implement a small feature

### Deep Dive (1 hour)
- Complete all exercises in one category
- Build a mini-project (e.g., todo list)
- Mock interview practice

## Common Interview Questions

### Ruby Questions
1. What's the difference between a block, proc, and lambda?
2. Explain the difference between `map` and `each`
3. What are symbols and why use them instead of strings?
4. How does inheritance work in Ruby?
5. What are modules and mixins?

### Rails Questions
1. Explain the MVC pattern
2. How do you prevent N+1 queries?
3. What's the difference between `has_many :through` and `has_and_belongs_to_many`?
4. Explain ActiveRecord callbacks and their order
5. What are concerns and when would you use them?
6. Difference between `find` and `find_by`?
7. What are strong parameters and why are they important?
8. How do you handle validation errors?

### Algorithm Questions
1. FizzBuzz (and variations)
2. Two Sum problem
3. Palindrome checker
4. Array/string manipulation
5. Valid parentheses

## Resources

- **Ruby Documentation**: https://ruby-doc.org/
- **Rails Guides**: https://guides.rubyonrails.org/
- **Rails API**: https://api.rubyonrails.org/
- **Ruby Style Guide**: https://rubystyle.guide/

## Testing Your Knowledge

After studying, test yourself:
1. Can you write a model from scratch with associations and validations?
2. Can you explain what happens when you call `User.where(active: true).order(:name).limit(10)`?
3. Can you solve FizzBuzz in under 5 minutes?
4. Can you explain N+1 queries and how to fix them?
5. Can you implement a simple service object?

## Tips for Success

1. **Practice typing code** - Don't just read, write the code yourself
2. **Explain out loud** - Practice explaining concepts as if teaching someone
3. **Time yourself** - Get comfortable with time pressure
4. **Review regularly** - Spend 15 minutes daily reviewing concepts
5. **Focus on fundamentals** - Master the basics before advanced topics
6. **Ask questions** - In interviews, clarify requirements before coding
7. **Test your code** - Always verify your solution works
8. **Think about edge cases** - Consider nil, empty, and invalid inputs

## Next Steps

1. Run `./run_examples.sh` to verify everything works
2. Choose a learning path based on your interview timeline
3. Start with areas where you feel least confident
4. Practice daily, even if just for 15-30 minutes
5. Do mock interviews with friends or use online platforms

## Need Help?

- Review the comments in each file for detailed explanations
- Check [INTERVIEW_TIPS.md](INTERVIEW_TIPS.md) for quick reference
- Study the test files to see how to test Ruby code
- Practice explaining code to a rubber duck (or person!)

Good luck with your interview! Remember: understanding concepts is more important than memorizing code.
