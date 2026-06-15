# Template Method Pattern

## Intent
Define the skeleton of an algorithm in a base class, letting subclasses override specific steps without changing the algorithm's structure.

## Structure
```
AbstractClass
+ templateMethod() {    // final - can't override
    step1()
    step2()
    hook()
    step3()
  }
+ step1()               // concrete - default impl
# step2()               // abstract - must override
# hook() {}             // hook - optional override
        │
        │
ConcreteClassA          ConcreteClassB
+ step2() { ... }       + step2() { ... }
+ hook() { ... }
```

## When to Use
✅ Let subclasses extend specific steps without changing structure  
✅ Several classes have similar algorithms with minor differences  
✅ Control extension points in subclasses  

## Example: Data Mining

### Python
```python
from abc import ABC, abstractmethod

class DataMiner(ABC):
    def mine(self, path: str) -> str:
        """Template method - defines algorithm skeleton"""
        file = self.open_file(path)
        data = self.extract_data(file)
        parsed = self.parse_data(data)
        analysis = self.analyze_data(parsed)
        report = self.send_report(analysis)
        self.hook_cleanup()
        return report
    
    @abstractmethod
    def open_file(self, path: str) -> str:
        """Must be implemented by subclasses"""
        pass
    
    @abstractmethod
    def extract_data(self, file: str) -> str:
        pass
    
    def parse_data(self, data: str) -> dict:
        """Default implementation - can be overridden"""
        return {"raw": data}
    
    def analyze_data(self, data: dict) -> dict:
        return {"analysis": f"Analyzed {len(data)} items"}
    
    def send_report(self, analysis: dict) -> str:
        return f"Report: {analysis}"
    
    def hook_cleanup(self):
        """Hook - optional, empty by default"""
        pass

class PDFMiner(DataMiner):
    def open_file(self, path: str) -> str:
        return f"PDF file: {path}"
    
    def extract_data(self, file: str) -> str:
        return f"Extracted PDF text from {file}"

class CSVMiner(DataMiner):
    def open_file(self, path: str) -> str:
        return f"CSV file: {path}"
    
    def extract_data(self, file: str) -> str:
        return f"Extracted CSV rows from {file}"
    
    def parse_data(self, data: str) -> dict:
        # Override with CSV-specific parsing
        return {"rows": data.split(","), "format": "csv"}
    
    def hook_cleanup(self):
        print("CSV cleanup: closing file handles")

# Usage
pdf_miner = PDFMiner()
print(pdf_miner.mine("document.pdf"))

csv_miner = CSVMiner()
print(csv_miner.mine("data.csv"))
```

### TypeScript
```typescript
abstract class GameAI {
    // Template method
    turn(): void {
        this.collectResources();
        this.buildStructures();
        this.buildUnits();
        this.attack();
    }
    
    collectResources(): void {
        console.log("Collecting resources");
    }
    
    abstract buildStructures(): void;
    abstract buildUnits(): void;
    
    attack(): void {
        console.log("Attacking enemy");
    }
}

class OrcsAI extends GameAI {
    buildStructures(): void {
        console.log("Building orc huts");
    }
    buildUnits(): void {
        console.log("Training warriors");
    }
}

class MonstersAI extends GameAI {
    collectResources(): void {
        // Monsters don't collect - override to do nothing
    }
    buildStructures(): void {
        // Monsters don't build
    }
    buildUnits(): void {
        // Monsters don't train
    }
    attack(): void {
        console.log("Monster rampage!");
    }
}
```

## Hooks vs Abstract Methods

| Type | Required | Purpose |
|------|----------|---------|
| Abstract method | Yes | Subclass MUST implement |
| Hook | No | Subclass MAY override (empty default) |
| Concrete method | No | Subclass MAY override (has default) |

## Pros and Cons
| Pros | Cons |
|------|------|
| Pull duplicate code into base class | Some clients limited by skeleton |
| Let subclasses override only certain parts | Violates Liskov if steps are suppressed |
| Control extension points | |

## Related Patterns
- **Factory Method**: Specialization of Template Method
- **Strategy**: Changes whole algorithm; Template Method changes steps
