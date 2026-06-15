# Abstract Factory Pattern

## Intent

Provide an interface for creating families of related or dependent objects without specifying their concrete classes.

## Structure

```
┌─────────────────────────────────────────────────────────────────────────┐
│                     <<interface>> AbstractFactory                        │
│  ───────────────────────────────────────────────────────────────────────│
│  + createProductA(): AbstractProductA                                    │
│  + createProductB(): AbstractProductB                                    │
└────────────────────────────────┬────────────────────────────────────────┘
                                 │
              ┌──────────────────┴──────────────────┐
              │                                     │
┌─────────────▼────────────────┐    ┌──────────────▼───────────────┐
│      ConcreteFactory1        │    │       ConcreteFactory2       │
│  ────────────────────────────│    │  ────────────────────────────│
│  + createProductA(): ProdA1  │    │  + createProductA(): ProdA2  │
│  + createProductB(): ProdB1  │    │  + createProductB(): ProdB2  │
└──────────────────────────────┘    └──────────────────────────────┘
              │                                     │
              │ creates                             │ creates
              ▼                                     ▼
┌──────────────────────────────────────────────────────────────────────────┐
│                    <<interface>> AbstractProductA                         │
└────────────────────────────────┬─────────────────────────────────────────┘
                ┌────────────────┴────────────────┐
    ┌───────────▼───────────┐        ┌───────────▼───────────┐
    │     ProductA1         │        │      ProductA2        │
    └───────────────────────┘        └───────────────────────┘

┌──────────────────────────────────────────────────────────────────────────┐
│                    <<interface>> AbstractProductB                         │
└────────────────────────────────┬─────────────────────────────────────────┘
                ┌────────────────┴────────────────┐
    ┌───────────▼───────────┐        ┌───────────▼───────────┐
    │     ProductB1         │        │      ProductB2        │
    └───────────────────────┘        └───────────────────────┘
```

## Participants

- **AbstractFactory**: Declares interface for creating abstract products
- **ConcreteFactory**: Implements creation methods for a product family
- **AbstractProduct**: Declares interface for a product type
- **ConcreteProduct**: Implements abstract product for specific factory
- **Client**: Uses only AbstractFactory and AbstractProduct interfaces

## When to Use

✅ When code needs to work with various families of related products  
✅ When you need to ensure products from the same family work together  
✅ When you want to provide a library of products without exposing implementations  

## Example: Cross-Platform UI Factory

### Python Implementation

```python
from abc import ABC, abstractmethod

# Abstract Products
class Button(ABC):
    @abstractmethod
    def render(self) -> str:
        pass
    
    @abstractmethod
    def on_click(self, action) -> str:
        pass

class Checkbox(ABC):
    @abstractmethod
    def render(self) -> str:
        pass
    
    @abstractmethod
    def toggle(self) -> str:
        pass

# Windows Products
class WindowsButton(Button):
    def render(self) -> str:
        return "Rendering Windows-style button"
    
    def on_click(self, action) -> str:
        return f"Windows button clicked: {action}"

class WindowsCheckbox(Checkbox):
    def render(self) -> str:
        return "Rendering Windows-style checkbox"
    
    def toggle(self) -> str:
        return "Windows checkbox toggled"

# macOS Products
class MacButton(Button):
    def render(self) -> str:
        return "Rendering macOS-style button"
    
    def on_click(self, action) -> str:
        return f"macOS button clicked: {action}"

class MacCheckbox(Checkbox):
    def render(self) -> str:
        return "Rendering macOS-style checkbox"
    
    def toggle(self) -> str:
        return "macOS checkbox toggled"

# Abstract Factory
class GUIFactory(ABC):
    @abstractmethod
    def create_button(self) -> Button:
        pass
    
    @abstractmethod
    def create_checkbox(self) -> Checkbox:
        pass

# Concrete Factories
class WindowsFactory(GUIFactory):
    def create_button(self) -> Button:
        return WindowsButton()
    
    def create_checkbox(self) -> Checkbox:
        return WindowsCheckbox()

class MacFactory(GUIFactory):
    def create_button(self) -> Button:
        return MacButton()
    
    def create_checkbox(self) -> Checkbox:
        return MacCheckbox()

# Client code
class Application:
    def __init__(self, factory: GUIFactory):
        self.factory = factory
        self.button = None
        self.checkbox = None
    
    def create_ui(self):
        self.button = self.factory.create_button()
        self.checkbox = self.factory.create_checkbox()
    
    def render(self) -> str:
        return f"{self.button.render()}\n{self.checkbox.render()}"

# Usage
def get_factory(os_type: str) -> GUIFactory:
    if os_type == "Windows":
        return WindowsFactory()
    elif os_type == "Mac":
        return MacFactory()
    raise ValueError(f"Unknown OS: {os_type}")

# Create Windows UI
app = Application(get_factory("Windows"))
app.create_ui()
print(app.render())

# Create macOS UI  
app = Application(get_factory("Mac"))
app.create_ui()
print(app.render())
```

### TypeScript Implementation

```typescript
// Abstract Products
interface Button {
    render(): string;
    onClick(action: string): string;
}

interface Checkbox {
    render(): string;
    toggle(): string;
}

// Windows Products
class WindowsButton implements Button {
    render(): string {
        return "Rendering Windows-style button";
    }
    onClick(action: string): string {
        return `Windows button clicked: ${action}`;
    }
}

class WindowsCheckbox implements Checkbox {
    render(): string {
        return "Rendering Windows-style checkbox";
    }
    toggle(): string {
        return "Windows checkbox toggled";
    }
}

// macOS Products
class MacButton implements Button {
    render(): string {
        return "Rendering macOS-style button";
    }
    onClick(action: string): string {
        return `macOS button clicked: ${action}`;
    }
}

class MacCheckbox implements Checkbox {
    render(): string {
        return "Rendering macOS-style checkbox";
    }
    toggle(): string {
        return "macOS checkbox toggled";
    }
}

// Abstract Factory
interface GUIFactory {
    createButton(): Button;
    createCheckbox(): Checkbox;
}

// Concrete Factories
class WindowsFactory implements GUIFactory {
    createButton(): Button {
        return new WindowsButton();
    }
    createCheckbox(): Checkbox {
        return new WindowsCheckbox();
    }
}

class MacFactory implements GUIFactory {
    createButton(): Button {
        return new MacButton();
    }
    createCheckbox(): Checkbox {
        return new MacCheckbox();
    }
}

// Client
class Application {
    private button: Button;
    private checkbox: Checkbox;
    
    constructor(private factory: GUIFactory) {}
    
    createUI(): void {
        this.button = this.factory.createButton();
        this.checkbox = this.factory.createCheckbox();
    }
    
    render(): string {
        return `${this.button.render()}\n${this.checkbox.render()}`;
    }
}

// Usage
const app = new Application(new MacFactory());
app.createUI();
console.log(app.render());
```

## Pros and Cons

| Pros | Cons |
|------|------|
| Ensures products from same family are compatible | Complex: many interfaces and classes |
| Avoids tight coupling between products and client code | Adding new product types requires changing all factories |
| Single Responsibility: product creation in one place | |
| Open/Closed: add new families without breaking code | |

## Factory Method vs Abstract Factory

| Aspect | Factory Method | Abstract Factory |
|--------|----------------|------------------|
| Products | Single product | Families of products |
| Implementation | Inheritance | Composition |
| Complexity | Simpler | More complex |
| Flexibility | Add products via subclassing | Add families via new factory |

## Related Patterns

- **Factory Method**: Abstract Factory often uses Factory Methods internally
- **Builder**: Can be used with Abstract Factory to construct complex products
- **Prototype**: Can use Prototype instead of Factory when products don't differ much
- **Singleton**: Concrete factories are often Singletons
