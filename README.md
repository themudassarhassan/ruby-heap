# ruby-heap

A minimal array-backed min-heap implementation in Ruby.

## API

```ruby
heap = Heap.new

heap.push(5)   # => heap (chainable)
heap.push(1)
heap.push(3)

heap.peek      # => 1 (smallest element, without removing it)
heap.pop       # => 1 (removes and returns the smallest element)
heap.peek      # => 3

heap.pop while heap.peek # drain the heap
heap.peek      # => nil
heap.pop       # => nil
```

- `push(element)` inserts `element` and restores the heap property by sifting it up.
- `pop` removes and returns the minimum element, restoring the heap property by sifting the new root down. Returns `nil` on an empty heap.
- `peek` returns the minimum element without removing it. Returns `nil` on an empty heap.

## Setup

```
bundle install
```

## Running tests

```
bundle exec rspec
```
