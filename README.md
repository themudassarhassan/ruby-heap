# ruby-heap

A minimal array-backed heap implementation in Ruby, supporting both min-heap and max-heap.

## API

```ruby
heap = Heap.new        # min-heap (default)
heap = Heap.new(:min)  # same as above, explicit
heap = Heap.new(:max)  # max-heap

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

For a max-heap (`Heap.new(:max)`), `peek`/`pop` return the largest element instead of the smallest; the API and semantics are otherwise identical.

- `push(element)` inserts `element` and restores the heap property by sifting it up.
- `pop` removes and returns the top element (minimum for a min-heap, maximum for a max-heap), restoring the heap property by sifting the new root down. Returns `nil` on an empty heap.
- `peek` returns the top element without removing it. Returns `nil` on an empty heap.

## Setup

```
bundle install
```

## Running tests

```
bundle exec rspec
```
