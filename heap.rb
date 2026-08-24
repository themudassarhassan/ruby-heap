# frozen_string_literal: true

# Implementation of heap data structure. This class supports both min heap and max
# heap data strucutures which are used in priority queues.
class Heap
  attr_reader :heap, :comparator

  def initialize(type = :min)
    @heap = []

    initialize_comparator(type)
  end

  def peek
    heap.first
  end

  def push(element)
    heap.push(element)

    sift_up(heap.length - 1)

    self
  end

  def pop
    return nil if heap.empty?

    swap(0, heap.length - 1)

    min = heap.pop

    sift_down(0)

    min
  end

  private

  def initialize_comparator(type)
    @comparator =
      if type == :min
        proc { |a, b| a > b }
      else
        proc { |a, b| a < b }
      end
  end

  def sift_up(index)
    loop do
      parent_idx = parent(index)

      break if parent_idx.negative? || compare(heap[index], heap[parent_idx])

      swap(index, parent_idx)

      index = parent_idx
    end
  end

  def sift_down(index)
    loop do
      smallest = smaller_child_index(index)

      break if smallest == index

      swap(smallest, index)

      index = smallest
    end
  end

  def smaller_child_index(index)
    left_idx = left(index)
    right_idx = right(index)

    smallest = index

    smallest = left_idx if left_idx < heap.length && compare(heap[smallest], heap[left_idx])

    smallest = right_idx if right_idx < heap.length && compare(heap[smallest], heap[right_idx])

    smallest
  end

  def compare(a, b)
    @comparator.call(a, b)
  end

  def parent(index)
    (index - 1) / 2
  end

  def left(index)
    (2 * index) + 1
  end

  def right(index)
    (2 * index) + 2
  end

  def swap(i, j)
    heap[i], heap[j] = heap[j], heap[i]
  end
end
