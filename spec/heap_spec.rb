# frozen_string_literal: true

require 'heap'

RSpec.describe Heap do
  describe 'MinHeap' do
    subject(:heap) { described_class.new }

    context '#peek' do
      it 'returns nil for an empty heap' do
        expect(heap.peek).to be_nil
      end

      it 'returns the smallest element without removing it' do
        heap.push(5)
        heap.push(1)
        heap.push(3)

        expect(heap.peek).to eq(1)
        expect(heap.peek).to eq(1)
      end
    end

    context '#push' do
      it 'adds elements so the minimum is always at the top' do
        heap.push(10)
        expect(heap.peek).to eq(10)

        heap.push(4)
        expect(heap.peek).to eq(4)

        heap.push(20)
        expect(heap.peek).to eq(4)

        heap.push(1)
        expect(heap.peek).to eq(1)
      end

      it 'handles duplicate values' do
        heap.push(2)
        heap.push(2)
        heap.push(1)
        heap.push(1)

        expect(heap.pop).to eq(1)
        expect(heap.pop).to eq(1)
        expect(heap.pop).to eq(2)
        expect(heap.pop).to eq(2)
      end

      it 'handles negative numbers' do
        heap.push(-5)
        heap.push(0)
        heap.push(-10)

        expect(heap.peek).to eq(-10)
      end

      it 'returns the heap instance for chaining' do
        expect(heap.push(1)).to eq(heap)
      end
    end

    context '#pop' do
      it 'returns nil when popping an empty heap' do
        expect(heap.pop).to be_nil
      end

      it 'removes and returns the minimum element' do
        heap.push(5)
        heap.push(1)
        heap.push(3)

        expect(heap.pop).to eq(1)
        expect(heap.peek).to eq(3)
      end

      it 'removes elements in ascending order regardless of insertion order' do
        values = [9, 3, 7, 1, 8, 2, 6, 4, 5, 0]
        values.each { |v| heap.push(v) }

        sorted = []
        values.size.times { sorted << heap.pop }

        expect(sorted).to eq(values.sort)
      end

      it 'reduces the size of the heap by one' do
        heap.push(1)
        heap.push(2)

        expect { heap.pop }.to change { heap.heap.size }.by(-1)
      end

      it 'leaves the heap empty after popping the last element' do
        heap.push(42)
        heap.pop

        expect(heap.peek).to be_nil
        expect(heap.pop).to be_nil
      end

      it 'maintains the heap property across many random insertions and removals' do
        values = Array.new(200) { rand(-100..100) }
        values.each { |v| heap.push(v) }

        sorted = []
        values.size.times { sorted << heap.pop }

        expect(sorted).to eq(values.sort)
      end
    end

    context 'when the heap is empty' do
      it 'reports a size of zero' do
        expect(heap.heap.size).to eq(0)
      end

      it '#peek returns nil' do
        expect(heap.peek).to be_nil
      end

      it '#pop returns nil without raising' do
        expect { expect(heap.pop).to be_nil }.not_to raise_error
      end

      it 'stays empty and keeps returning nil across repeated pops' do
        5.times do
          expect(heap.pop).to be_nil
          expect(heap.peek).to be_nil
          expect(heap.heap.size).to eq(0)
        end
      end

      it 'does not expose a public writer for the internal array' do
        expect(heap).not_to respond_to(:heap=)
      end

      it 'recovers normally after being drained back to empty' do
        heap.push(3)
        heap.push(1)
        heap.pop
        heap.pop

        expect(heap.peek).to be_nil
        expect(heap.pop).to be_nil

        heap.push(7)
        heap.push(2)

        expect(heap.peek).to eq(2)
        expect(heap.pop).to eq(2)
        expect(heap.pop).to eq(7)
        expect(heap.pop).to be_nil
      end
    end

    context 'interleaved push and pop' do
      it 'maintains the min-heap property' do
        heap.push(5)
        heap.push(3)
        expect(heap.pop).to eq(3)

        heap.push(1)
        heap.push(4)
        expect(heap.pop).to eq(1)

        heap.push(2)
        expect(heap.pop).to eq(2)
        expect(heap.pop).to eq(4)
        expect(heap.pop).to eq(5)
        expect(heap.pop).to be_nil
      end
    end
  end

  describe 'MaxHeap' do
    subject(:heap) { described_class.new(:max) }

    context '#peek' do
      it 'returns nil for an empty heap' do
        expect(heap.peek).to be_nil
      end

      it 'returns the largest element without removing it' do
        heap.push(1)
        heap.push(5)
        heap.push(3)

        expect(heap.peek).to eq(5)
        expect(heap.peek).to eq(5)
      end
    end

    context '#push' do
      it 'adds elements so the maximum is always at the top' do
        heap.push(1)
        expect(heap.peek).to eq(1)

        heap.push(4)
        expect(heap.peek).to eq(4)

        heap.push(2)
        expect(heap.peek).to eq(4)

        heap.push(20)
        expect(heap.peek).to eq(20)
      end

      it 'handles duplicate values' do
        heap.push(1)
        heap.push(1)
        heap.push(2)
        heap.push(2)

        expect(heap.pop).to eq(2)
        expect(heap.pop).to eq(2)
        expect(heap.pop).to eq(1)
        expect(heap.pop).to eq(1)
      end

      it 'handles negative numbers' do
        heap.push(-5)
        heap.push(-1)
        heap.push(-10)

        expect(heap.peek).to eq(-1)
      end

      it 'returns the heap instance for chaining' do
        expect(heap.push(1)).to eq(heap)
      end
    end

    context '#pop' do
      it 'returns nil when popping an empty heap' do
        expect(heap.pop).to be_nil
      end

      it 'removes and returns the maximum element' do
        heap.push(5)
        heap.push(1)
        heap.push(3)

        expect(heap.pop).to eq(5)
        expect(heap.peek).to eq(3)
      end

      it 'removes elements in descending order regardless of insertion order' do
        values = [9, 3, 7, 1, 8, 2, 6, 4, 5, 0]
        values.each { |v| heap.push(v) }

        sorted = []
        values.size.times { sorted << heap.pop }

        expect(sorted).to eq(values.sort.reverse)
      end

      it 'reduces the size of the heap by one' do
        heap.push(1)
        heap.push(2)

        expect { heap.pop }.to change { heap.heap.size }.by(-1)
      end

      it 'leaves the heap empty after popping the last element' do
        heap.push(42)
        heap.pop

        expect(heap.peek).to be_nil
        expect(heap.pop).to be_nil
      end

      it 'maintains the heap property across many random insertions and removals' do
        values = Array.new(200) { rand(-100..100) }
        values.each { |v| heap.push(v) }

        sorted = []
        values.size.times { sorted << heap.pop }

        expect(sorted).to eq(values.sort.reverse)
      end
    end

    context 'when the heap is empty' do
      it 'reports a size of zero' do
        expect(heap.heap.size).to eq(0)
      end

      it '#peek returns nil' do
        expect(heap.peek).to be_nil
      end

      it '#pop returns nil without raising' do
        expect { expect(heap.pop).to be_nil }.not_to raise_error
      end

      it 'stays empty and keeps returning nil across repeated pops' do
        5.times do
          expect(heap.pop).to be_nil
          expect(heap.peek).to be_nil
          expect(heap.heap.size).to eq(0)
        end
      end

      it 'does not expose a public writer for the internal array' do
        expect(heap).not_to respond_to(:heap=)
      end

      it 'recovers normally after being drained back to empty' do
        heap.push(3)
        heap.push(1)
        heap.pop
        heap.pop

        expect(heap.peek).to be_nil
        expect(heap.pop).to be_nil

        heap.push(2)
        heap.push(7)

        expect(heap.peek).to eq(7)
        expect(heap.pop).to eq(7)
        expect(heap.pop).to eq(2)
        expect(heap.pop).to be_nil
      end
    end

    context 'interleaved push and pop' do
      it 'maintains the max-heap property' do
        heap.push(3)
        heap.push(5)
        expect(heap.pop).to eq(5)

        heap.push(4)
        heap.push(1)
        expect(heap.pop).to eq(4)

        heap.push(2)
        expect(heap.pop).to eq(3)
        expect(heap.pop).to eq(2)
        expect(heap.pop).to eq(1)
        expect(heap.pop).to be_nil
      end
    end
  end
end
