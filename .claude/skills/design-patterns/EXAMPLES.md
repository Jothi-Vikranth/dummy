# Worked Examples

End-to-end scenarios that combine several patterns. Single-pattern code lives in each `chapters/<category>/<pattern>.md`; this file shows how patterns collaborate in a realistic feature. All examples are runnable Python 3.

| Scenario | Patterns combined | Category mix |
|----------|-------------------|--------------|
| [Cross-platform UI toolkit](#1-cross-platform-ui-toolkit) | Abstract Factory + Factory Method | Creational |
| [Order-processing pipeline](#2-order-processing-pipeline) | Chain of Responsibility + Command + Observer | Behavioral |
| [Coffee-shop checkout](#3-coffee-shop-checkout) | Decorator + Strategy | Structural + Behavioral |

---

## 1. Cross-platform UI toolkit

A dialog must render native widgets on Windows and macOS. **Abstract Factory** guarantees a *consistent family* of widgets (you never mix a Windows button with a macOS checkbox); **Factory Method** lets each `Dialog` subclass decide which widgets to build.

```python
from abc import ABC, abstractmethod

# --- Abstract Factory: a family of related products ---
class Button(ABC):
    @abstractmethod
    def paint(self) -> str: ...

class Checkbox(ABC):
    @abstractmethod
    def paint(self) -> str: ...

class WinButton(Button):
    def paint(self) -> str: return "[ Windows Button ]"
class WinCheckbox(Checkbox):
    def paint(self) -> str: return "[x] Windows Checkbox"

class MacButton(Button):
    def paint(self) -> str: return "( macOS Button )"
class MacCheckbox(Checkbox):
    def paint(self) -> str: return "(x) macOS Checkbox"

class GUIFactory(ABC):
    @abstractmethod
    def create_button(self) -> Button: ...
    @abstractmethod
    def create_checkbox(self) -> Checkbox: ...

class WinFactory(GUIFactory):
    def create_button(self): return WinButton()
    def create_checkbox(self): return WinCheckbox()

class MacFactory(GUIFactory):
    def create_button(self): return MacButton()
    def create_checkbox(self): return MacCheckbox()

# --- Factory Method: subclass decides what to assemble ---
class Dialog(ABC):
    def __init__(self, factory: GUIFactory):
        self.factory = factory
    @abstractmethod
    def render(self) -> list[str]: ...

class LoginDialog(Dialog):
    def render(self) -> list[str]:
        button = self.factory.create_button()      # family-consistent
        checkbox = self.factory.create_checkbox()
        return [checkbox.paint(), button.paint()]

def make_factory(os_name: str) -> GUIFactory:
    return {"windows": WinFactory, "macos": MacFactory}[os_name]()

dialog = LoginDialog(make_factory("macos"))
print(dialog.render())   # ['(x) macOS Checkbox', '( macOS Button )']
```

**Why both:** Abstract Factory keeps the *widgets* coherent across one OS; Factory Method keeps the *dialog* open for new layouts without touching widget code. See `chapters/creational/abstract-factory.md` and `chapters/creational/factory-method.md`.

---

## 2. Order-processing pipeline

An incoming order must pass validation steps, then execute reversible actions, while a dashboard reacts to status changes. **Chain of Responsibility** runs the validators in sequence; **Command** wraps each action so it can be logged/undone; **Observer** notifies subscribers when the order's status changes.

```python
from abc import ABC, abstractmethod

# --- Observer: status changes notify subscribers ---
class Order:
    def __init__(self, total: float, in_stock: bool):
        self.total, self.in_stock = total, in_stock
        self._status = "new"
        self._observers = []
    def subscribe(self, obs): self._observers.append(obs)
    @property
    def status(self): return self._status
    @status.setter
    def status(self, value):
        self._status = value
        for obs in self._observers:
            obs(self)

# --- Chain of Responsibility: each validator passes or rejects ---
class Validator(ABC):
    def __init__(self): self._next = None
    def set_next(self, nxt): self._next = nxt; return nxt
    def check(self, order: Order) -> bool:
        if not self._validate(order):
            return False
        return self._next.check(order) if self._next else True
    @abstractmethod
    def _validate(self, order: Order) -> bool: ...

class StockValidator(Validator):
    def _validate(self, order): return order.in_stock
class AmountValidator(Validator):
    def _validate(self, order): return order.total > 0

# --- Command: actions as objects (executable + undoable) ---
class Command(ABC):
    @abstractmethod
    def execute(self): ...
    @abstractmethod
    def undo(self): ...

class ChargeCard(Command):
    def __init__(self, order): self.order = order
    def execute(self): self.order.status = "charged"
    def undo(self): self.order.status = "refunded"

# --- Wire it together ---
def dashboard(order): print(f"  [dashboard] status -> {order.status}")

order = Order(total=42.0, in_stock=True)
order.subscribe(dashboard)

stock = StockValidator()
stock.set_next(AmountValidator())

if stock.check(order):
    cmd = ChargeCard(order)
    cmd.execute()      # [dashboard] status -> charged
    cmd.undo()         # [dashboard] status -> refunded
```

**Why all three:** the chain keeps validators independent and reorderable; commands make each step undoable and auditable; observers decouple the UI from the order logic. See `chapters/behavioral/{chain-of-responsibility,command,observer}.md`.

---

## 3. Coffee-shop checkout

A drink's price is built by stacking optional condiments, and the final discount depends on the customer tier. **Decorator** layers condiment cost/description onto a base drink (structural composition instead of a subclass per combination); **Strategy** swaps the discount algorithm at runtime.

```python
from abc import ABC, abstractmethod

# --- Decorator: wrap a drink to add condiments ---
class Drink(ABC):
    @abstractmethod
    def cost(self) -> float: ...
    @abstractmethod
    def desc(self) -> str: ...

class Espresso(Drink):
    def cost(self): return 2.0
    def desc(self): return "espresso"

class CondimentDecorator(Drink):
    def __init__(self, drink: Drink): self.drink = drink

class Milk(CondimentDecorator):
    def cost(self): return self.drink.cost() + 0.5
    def desc(self): return self.drink.desc() + " + milk"

class Caramel(CondimentDecorator):
    def cost(self): return self.drink.cost() + 0.7
    def desc(self): return self.drink.desc() + " + caramel"

# --- Strategy: pluggable discount ---
class Discount(ABC):
    @abstractmethod
    def apply(self, total: float) -> float: ...

class NoDiscount(Discount):
    def apply(self, total): return total
class MemberDiscount(Discount):
    def apply(self, total): return total * 0.9

def checkout(drink: Drink, discount: Discount) -> str:
    final = discount.apply(drink.cost())
    return f"{drink.desc()} = ${final:.2f}"

order = Caramel(Milk(Espresso()))           # stacked decorators
print(checkout(order, NoDiscount()))        # espresso + milk + caramel = $3.20
print(checkout(order, MemberDiscount()))    # espresso + milk + caramel = $2.88
```

**Why both:** Decorator avoids a `MilkCaramelEspresso` class explosion (composition over inheritance — see `references/principles.md`); Strategy isolates the discount rule so new tiers don't touch checkout. See `chapters/structural/decorator.md` and `chapters/behavioral/strategy.md`.

---

## Source

Pattern definitions are the classic Gang of Four set; the combinations above are illustrative. Foundational principles referenced here are based on *Dive Into Design Patterns* by Alexander Shvets (Refactoring.Guru).
