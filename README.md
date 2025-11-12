# Ruby on Rails Interview Practice Repository

A practice repository covering common Ruby on Rails interview topics.

## Topics Covered

- **ActiveRecord Patterns**: Models, associations, validations, scopes
- **MVC Architecture**: Controllers, models, and basic routing patterns
- **Ruby OOP**: Classes, modules, inheritance, mixins
- **Testing**: Minitest examples for models and controllers
- **Common Patterns**: Service objects, concerns, callbacks

## Directory Structure

```
ruby-rails-practice/
├── app/
│   ├── models/          # ActiveRecord-style models
│   ├── controllers/     # Controller examples
│   └── services/        # Service objects pattern
├── lib/                 # Ruby utilities and helpers
├── spec/                # Test files
└── exercises/           # Practice exercises
```

## Getting Started

This repository uses plain Ruby (no Rails installation required). You can run individual files with:

```bash
ruby app/models/user.rb
ruby spec/user_spec.rb
```

## Key Interview Topics to Practice

### 1. ActiveRecord Associations
- `has_many`, `belongs_to`, `has_many :through`
- `has_one`, `has_and_belongs_to_many`
- Polymorphic associations
- Dependent destroy/delete

### 2. ActiveRecord Queries
- `.where`, `.find`, `.find_by`
- `.includes`, `.joins`, `.eager_load` (N+1 query prevention)
- Scopes and class methods
- `.select`, `.pluck`, `.group`

### 3. Validations
- Presence, uniqueness, length, format
- Custom validators
- Conditional validations

### 4. Callbacks
- `before_save`, `after_create`, `before_validation`
- When to use vs when to avoid

### 5. Rails Testing
- Model specs
- Controller specs
- Request specs
- Factories vs fixtures

### 6. Ruby Fundamentals
- Blocks, procs, and lambdas
- Modules and mixins
- Class vs instance methods
- Method visibility (public, private, protected)
- Enumerable methods (map, select, reduce, etc.)

## Practice Exercises

See [exercises/README.md](exercises/README.md) for hands-on practice problems.

## Running Tests

```bash
# Run all tests
ruby spec/run_all.rb

# Run specific test file
ruby spec/models/user_spec.rb
```

## Common Interview Questions

1. **What's the difference between `.find` and `.find_by`?**
2. **How do you prevent N+1 queries?**
3. **Explain the difference between `has_many :through` and `has_and_belongs_to_many`**
4. **What are Rails concerns and when would you use them?**
5. **Difference between `delete` and `destroy`?**
6. **What are scopes and how are they different from class methods?**
7. **Explain the MVC pattern in Rails**
8. **What's the difference between a block, proc, and lambda?**

## Resources

- [Rails Guides](https://guides.rubyonrails.org/)
- [Ruby Documentation](https://ruby-doc.org/)
- [RSpec Documentation](https://rspec.info/)
