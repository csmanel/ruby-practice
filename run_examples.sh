#!/bin/bash

# Script to run all examples and tests

echo "========================================"
echo "Ruby on Rails Practice Repository"
echo "========================================"
echo ""

echo "=== Running User Model Example ==="
ruby app/models/user.rb
echo ""

echo "=== Running Post Model Example ==="
ruby app/models/post.rb
echo ""

echo "=== Running Ruby OOP Examples ==="
ruby lib/ruby_oop_examples.rb
echo ""

echo "=== Running FizzBuzz Exercise ==="
ruby exercises/fizzbuzz.rb
echo ""

echo "=== Running Array Problems ==="
ruby exercises/array_problems.rb
echo ""

echo "=== Running String Problems ==="
ruby exercises/string_problems.rb
echo ""

echo "=== Running All Tests ==="
echo ""

echo "--- User Tests ---"
ruby spec/user_spec.rb
echo ""

echo "--- Post Tests ---"
ruby spec/post_spec.rb
echo ""

echo "--- Ruby Fundamentals Tests ---"
ruby spec/ruby_fundamentals_spec.rb
echo ""

echo "========================================"
echo "All examples and tests completed!"
echo "========================================"
