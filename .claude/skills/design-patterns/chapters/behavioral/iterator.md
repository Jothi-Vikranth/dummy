# Iterator Pattern

## Intent
Provide a way to access the elements of an aggregate object sequentially without exposing its underlying representation.

## Structure
```
   Client
      │
      ▼
  Iterator (interface) ◄────────── Aggregate (interface)
  + hasNext(): bool                + createIterator(): Iterator
  + next(): Element                        │
  + current(): Element                     │
         │                                 │
         │                                 │
  ConcreteIterator ◄──────────── ConcreteAggregate
  - collection                   - items[]
  - position                     + createIterator() {
  + hasNext()                        return new ConcreteIterator(this)
  + next()                         }
```

## Participants
- **Iterator**: Interface for accessing and traversing elements
- **ConcreteIterator**: Implements Iterator; tracks current position
- **Aggregate**: Interface for creating Iterator object
- **ConcreteAggregate**: Returns appropriate ConcreteIterator

## When to Use
✅ Access collection elements without exposing internal structure  
✅ Support multiple traversals of collections  
✅ Provide uniform interface for traversing different structures  
✅ Traverse trees, graphs, or custom data structures  

## Example: Custom Collection with Iterator

### Python
```python
from abc import ABC, abstractmethod
from typing import TypeVar, Generic, List, Optional

T = TypeVar('T')

# Iterator interface
class Iterator(ABC, Generic[T]):
    @abstractmethod
    def has_next(self) -> bool:
        pass
    
    @abstractmethod
    def next(self) -> T:
        pass
    
    @abstractmethod
    def current(self) -> T:
        pass

# Aggregate interface
class IterableCollection(ABC, Generic[T]):
    @abstractmethod
    def create_iterator(self) -> Iterator[T]:
        pass

# Concrete Iterator
class ListIterator(Iterator[T]):
    def __init__(self, collection: List[T], reverse: bool = False):
        self._collection = collection
        self._reverse = reverse
        self._position = len(collection) - 1 if reverse else 0
    
    def has_next(self) -> bool:
        if self._reverse:
            return self._position >= 0
        return self._position < len(self._collection)
    
    def next(self) -> T:
        value = self._collection[self._position]
        self._position += -1 if self._reverse else 1
        return value
    
    def current(self) -> T:
        return self._collection[self._position]

# Concrete Aggregate
class WordCollection(IterableCollection[str]):
    def __init__(self):
        self._items: List[str] = []
    
    def add(self, word: str):
        self._items.append(word)
    
    def create_iterator(self) -> Iterator[str]:
        return ListIterator(self._items)
    
    def create_reverse_iterator(self) -> Iterator[str]:
        return ListIterator(self._items, reverse=True)

# Usage
collection = WordCollection()
collection.add("First")
collection.add("Second")
collection.add("Third")

print("Forward:")
iterator = collection.create_iterator()
while iterator.has_next():
    print(f"  {iterator.next()}")

print("Reverse:")
reverse_iter = collection.create_reverse_iterator()
while reverse_iter.has_next():
    print(f"  {reverse_iter.next()}")
```

### Tree Iterator Example

```python
from dataclasses import dataclass, field
from typing import Optional, Iterator as PyIterator
from collections import deque

@dataclass
class TreeNode:
    value: int
    left: Optional["TreeNode"] = None
    right: Optional["TreeNode"] = None

class BinaryTree:
    def __init__(self, root: TreeNode):
        self.root = root
    
    def in_order_iterator(self) -> PyIterator[int]:
        """Depth-first in-order traversal"""
        stack = []
        current = self.root
        
        while stack or current:
            while current:
                stack.append(current)
                current = current.left
            
            current = stack.pop()
            yield current.value
            current = current.right
    
    def breadth_first_iterator(self) -> PyIterator[int]:
        """Breadth-first traversal"""
        if not self.root:
            return
        
        queue = deque([self.root])
        while queue:
            node = queue.popleft()
            yield node.value
            
            if node.left:
                queue.append(node.left)
            if node.right:
                queue.append(node.right)

# Build tree:     1
#               /   \
#              2     3
#             / \
#            4   5
root = TreeNode(1,
    TreeNode(2, TreeNode(4), TreeNode(5)),
    TreeNode(3)
)
tree = BinaryTree(root)

print("In-order:", list(tree.in_order_iterator()))      # [4, 2, 5, 1, 3]
print("Breadth-first:", list(tree.breadth_first_iterator()))  # [1, 2, 3, 4, 5]
```

### TypeScript
```typescript
interface Iterator<T> {
    hasNext(): boolean;
    next(): T;
    current(): T;
}

interface Aggregator<T> {
    createIterator(): Iterator<T>;
}

class ArrayIterator<T> implements Iterator<T> {
    private position = 0;
    
    constructor(private collection: T[]) {}
    
    hasNext(): boolean {
        return this.position < this.collection.length;
    }
    
    next(): T {
        return this.collection[this.position++];
    }
    
    current(): T {
        return this.collection[this.position];
    }
}

class NumberCollection implements Aggregator<number> {
    private items: number[] = [];
    
    add(item: number): void {
        this.items.push(item);
    }
    
    createIterator(): Iterator<number> {
        return new ArrayIterator(this.items);
    }
}

// Usage
const numbers = new NumberCollection();
numbers.add(1);
numbers.add(2);
numbers.add(3);

const iter = numbers.createIterator();
while (iter.hasNext()) {
    console.log(iter.next());
}
```

## Python's Built-in Iterator Protocol

```python
class Range:
    """Custom range implementation using Python's iterator protocol"""
    
    def __init__(self, start: int, end: int):
        self.start = start
        self.end = end
    
    def __iter__(self):
        return RangeIterator(self.start, self.end)

class RangeIterator:
    def __init__(self, start: int, end: int):
        self.current = start
        self.end = end
    
    def __iter__(self):
        return self
    
    def __next__(self):
        if self.current >= self.end:
            raise StopIteration
        value = self.current
        self.current += 1
        return value

# Works with for loop
for num in Range(1, 5):
    print(num)  # 1, 2, 3, 4
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Single Responsibility: separate traversal from collection | Overkill for simple collections |
| Open/Closed: new iterators without changing collection | Less efficient than direct access |
| Parallel iteration on same collection | |
| Delay iteration (lazy evaluation) | |

## Related Patterns
- **Composite**: Iterator can traverse Composite trees
- **Factory Method**: Used to create appropriate iterator
- **Memento**: Can store iteration state
- **Visitor**: Both traverse structures; Visitor performs operations on elements
