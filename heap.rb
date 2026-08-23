class Heap
  attr_reader :heap

  def initialize
    @heap = []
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

  def sift_up(index)
    loop do
      parent_idx = parent(index)

      break if parent_idx < 0 || heap[index] >= heap[parent_idx]

      swap(index, parent_idx)

      index = parent_idx
    end
  end

  def sift_down(index)
    loop do
      left_idx = left(index)
      right_idx = right(index)

      smallest = index

      if left_idx < heap.length && heap[left_idx] < heap[smallest]
        smallest = left_idx
      end

      if right_idx < heap.length && heap[right_idx] < heap[smallest]
        smallest = right_idx
      end

      break if smallest == index

      swap(smallest, index)

      index = smallest
    end
  end

  def parent(index)
    (index - 1) / 2
  end

  def left(index)
    2 * index + 1
  end

  def right(index)
    2 * index + 2
  end

  def swap(i, j)
    heap[i], heap[j] = heap[j], heap[i]
  end
end
