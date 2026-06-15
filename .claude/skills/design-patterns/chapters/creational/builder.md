# Builder Pattern

## Intent

Separate the construction of a complex object from its representation, allowing the same construction process to create different representations.

## Structure

```
┌─────────────────────────────────────────────────────────┐
│                        Director                          │
│  ───────────────────────────────────────────────────────│
│  - builder: Builder                                      │
│  + construct()                                           │
│  + changeBuilder(builder)                                │
└───────────────────────────────┬─────────────────────────┘
                                │ uses
                                ▼
┌─────────────────────────────────────────────────────────┐
│                  <<interface>> Builder                   │
│  ───────────────────────────────────────────────────────│
│  + reset()                                               │
│  + buildStepA()                                          │
│  + buildStepB()                                          │
│  + buildStepC()                                          │
└───────────────────────────────┬─────────────────────────┘
                                │
              ┌─────────────────┴─────────────────┐
              │                                   │
┌─────────────▼───────────────┐   ┌──────────────▼──────────────┐
│      ConcreteBuilder1       │   │      ConcreteBuilder2       │
│  ───────────────────────────│   │  ───────────────────────────│
│  - result: Product1         │   │  - result: Product2         │
│  + reset()                  │   │  + reset()                  │
│  + buildStepA()             │   │  + buildStepA()             │
│  + buildStepB()             │   │  + buildStepB()             │
│  + buildStepC()             │   │  + buildStepC()             │
│  + getResult(): Product1    │   │  + getResult(): Product2    │
└─────────────────────────────┘   └─────────────────────────────┘
              │                                   │
              │ produces                          │ produces
              ▼                                   ▼
      ┌───────────────┐                   ┌───────────────┐
      │   Product1    │                   │   Product2    │
      └───────────────┘                   └───────────────┘
```

## Participants

- **Builder**: Declares product construction steps common to all builders
- **ConcreteBuilder**: Provides implementation for construction steps; defines and tracks the product
- **Product**: The complex object being built (builders for different products don't share an interface)
- **Director**: Defines order of construction steps; works with any builder via common interface
- **Client**: Associates a builder with the director

## When to Use

✅ When object construction involves many steps or parameters  
✅ When you want different representations of a product  
✅ When you want to construct composite trees or other complex objects  
✅ To avoid "telescoping constructor" anti-pattern  

## Example: House Builder

### Python Implementation

```python
from abc import ABC, abstractmethod
from dataclasses import dataclass, field
from typing import List, Optional

# Product
@dataclass
class House:
    walls: str = ""
    doors: int = 0
    windows: int = 0
    roof: str = ""
    garage: bool = False
    swimming_pool: bool = False
    garden: bool = False
    
    def __str__(self):
        features = [f"Walls: {self.walls}", f"Doors: {self.doors}", 
                    f"Windows: {self.windows}", f"Roof: {self.roof}"]
        if self.garage: features.append("Has garage")
        if self.swimming_pool: features.append("Has swimming pool")
        if self.garden: features.append("Has garden")
        return "\n".join(features)

# Builder interface
class HouseBuilder(ABC):
    @abstractmethod
    def reset(self): pass
    
    @abstractmethod
    def build_walls(self, material: str): pass
    
    @abstractmethod
    def build_doors(self, count: int): pass
    
    @abstractmethod
    def build_windows(self, count: int): pass
    
    @abstractmethod
    def build_roof(self, style: str): pass
    
    @abstractmethod
    def build_garage(self): pass
    
    @abstractmethod
    def build_swimming_pool(self): pass
    
    @abstractmethod
    def build_garden(self): pass

# Concrete Builder
class StandardHouseBuilder(HouseBuilder):
    def __init__(self):
        self.reset()
    
    def reset(self):
        self._house = House()
    
    def build_walls(self, material: str):
        self._house.walls = material
        return self
    
    def build_doors(self, count: int):
        self._house.doors = count
        return self
    
    def build_windows(self, count: int):
        self._house.windows = count
        return self
    
    def build_roof(self, style: str):
        self._house.roof = style
        return self
    
    def build_garage(self):
        self._house.garage = True
        return self
    
    def build_swimming_pool(self):
        self._house.swimming_pool = True
        return self
    
    def build_garden(self):
        self._house.garden = True
        return self
    
    def get_result(self) -> House:
        house = self._house
        self.reset()
        return house

# Director
class ConstructionDirector:
    def __init__(self):
        self._builder = None
    
    def set_builder(self, builder: HouseBuilder):
        self._builder = builder
    
    def build_minimal_house(self):
        self._builder.build_walls("brick")
        self._builder.build_doors(1)
        self._builder.build_windows(2)
        self._builder.build_roof("flat")
    
    def build_standard_house(self):
        self._builder.build_walls("brick")
        self._builder.build_doors(2)
        self._builder.build_windows(8)
        self._builder.build_roof("gable")
        self._builder.build_garage()
        self._builder.build_garden()
    
    def build_luxury_house(self):
        self._builder.build_walls("stone")
        self._builder.build_doors(4)
        self._builder.build_windows(20)
        self._builder.build_roof("mansard")
        self._builder.build_garage()
        self._builder.build_swimming_pool()
        self._builder.build_garden()

# Usage
director = ConstructionDirector()
builder = StandardHouseBuilder()
director.set_builder(builder)

# Build minimal house
director.build_minimal_house()
minimal = builder.get_result()
print("Minimal House:\n", minimal)

# Build luxury house
director.build_luxury_house()
luxury = builder.get_result()
print("\nLuxury House:\n", luxury)

# Fluent builder without director
custom = (StandardHouseBuilder()
    .build_walls("wood")
    .build_doors(3)
    .build_windows(10)
    .build_roof("hip")
    .build_garden()
    .get_result())
print("\nCustom House:\n", custom)
```

### TypeScript Implementation

```typescript
// Product
class House {
    walls: string = "";
    doors: number = 0;
    windows: number = 0;
    roof: string = "";
    garage: boolean = false;
    swimmingPool: boolean = false;
    garden: boolean = false;
    
    describe(): string {
        const features = [
            `Walls: ${this.walls}`,
            `Doors: ${this.doors}`,
            `Windows: ${this.windows}`,
            `Roof: ${this.roof}`
        ];
        if (this.garage) features.push("Has garage");
        if (this.swimmingPool) features.push("Has swimming pool");
        if (this.garden) features.push("Has garden");
        return features.join("\n");
    }
}

// Builder interface
interface HouseBuilder {
    reset(): void;
    buildWalls(material: string): this;
    buildDoors(count: number): this;
    buildWindows(count: number): this;
    buildRoof(style: string): this;
    buildGarage(): this;
    buildSwimmingPool(): this;
    buildGarden(): this;
}

// Concrete Builder
class StandardHouseBuilder implements HouseBuilder {
    private house: House;
    
    constructor() {
        this.reset();
    }
    
    reset(): void {
        this.house = new House();
    }
    
    buildWalls(material: string): this {
        this.house.walls = material;
        return this;
    }
    
    buildDoors(count: number): this {
        this.house.doors = count;
        return this;
    }
    
    buildWindows(count: number): this {
        this.house.windows = count;
        return this;
    }
    
    buildRoof(style: string): this {
        this.house.roof = style;
        return this;
    }
    
    buildGarage(): this {
        this.house.garage = true;
        return this;
    }
    
    buildSwimmingPool(): this {
        this.house.swimmingPool = true;
        return this;
    }
    
    buildGarden(): this {
        this.house.garden = true;
        return this;
    }
    
    getResult(): House {
        const result = this.house;
        this.reset();
        return result;
    }
}

// Director
class ConstructionDirector {
    private builder: HouseBuilder;
    
    setBuilder(builder: HouseBuilder): void {
        this.builder = builder;
    }
    
    buildMinimalHouse(): void {
        this.builder
            .buildWalls("brick")
            .buildDoors(1)
            .buildWindows(2)
            .buildRoof("flat");
    }
    
    buildLuxuryHouse(): void {
        this.builder
            .buildWalls("stone")
            .buildDoors(4)
            .buildWindows(20)
            .buildRoof("mansard")
            .buildGarage()
            .buildSwimmingPool()
            .buildGarden();
    }
}

// Usage
const director = new ConstructionDirector();
const builder = new StandardHouseBuilder();
director.setBuilder(builder);

director.buildLuxuryHouse();
const luxury = builder.getResult();
console.log(luxury.describe());
```

## Pros and Cons

| Pros | Cons |
|------|------|
| Construct objects step-by-step, defer steps, run recursively | Overall code complexity increases |
| Reuse same construction code for different product representations | Products must share similar construction process |
| Single Responsibility: isolate complex construction code | |
| Fluent interface enables readable code | |

## Related Patterns

- **Abstract Factory**: Similar, but Builder constructs complex objects step-by-step, Abstract Factory creates families of related objects
- **Composite**: Builder can construct Composite trees
- **Bridge**: Director acts as abstraction, builders as implementations
