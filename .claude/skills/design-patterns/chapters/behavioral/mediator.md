# Mediator Pattern

## Intent
Define an object that encapsulates how a set of objects interact. Mediator promotes loose coupling by keeping objects from referring to each other explicitly.

## Structure
```
          Mediator (interface)
          + notify(sender, event)
                  │
          ConcreteMediator
          - componentA
          - componentB
          + notify(sender, event) {
              if sender is A and event:
                  componentB.doSomething()
            }
              │
    ┌─────────┴─────────┐
    │                   │
ComponentA          ComponentB
- mediator           - mediator
+ operationA() {     + operationB()
    mediator.notify(this, "A")
  }
```

## Participants
- **Mediator**: Interface for communicating with Colleague objects
- **ConcreteMediator**: Implements coordination logic; knows all colleagues
- **Colleague**: Each component knows only mediator; communicates via mediator

## When to Use
✅ Objects communicate in complex but well-defined ways  
✅ Reusing objects is difficult because they refer to many others  
✅ Behavior distributed among classes should be customizable  
✅ UI dialogs, chat rooms, air traffic control  

## Example: Chat Room

### Python
```python
from abc import ABC, abstractmethod
from typing import List
from datetime import datetime

# Mediator interface
class ChatMediator(ABC):
    @abstractmethod
    def send_message(self, message: str, sender: "User"):
        pass
    
    @abstractmethod
    def add_user(self, user: "User"):
        pass

# Colleague
class User:
    def __init__(self, name: str, mediator: ChatMediator = None):
        self.name = name
        self.mediator = mediator
        self.messages: List[str] = []
    
    def send(self, message: str):
        print(f"{self.name} sends: {message}")
        self.mediator.send_message(message, self)
    
    def receive(self, message: str, sender: str):
        formatted = f"[{sender}]: {message}"
        self.messages.append(formatted)
        print(f"{self.name} received: {formatted}")

# Concrete Mediator
class ChatRoom(ChatMediator):
    def __init__(self, name: str):
        self.name = name
        self.users: List[User] = []
    
    def add_user(self, user: User):
        self.users.append(user)
        user.mediator = self
        print(f"{user.name} joined {self.name}")
    
    def send_message(self, message: str, sender: User):
        for user in self.users:
            if user != sender:  # Don't send to yourself
                user.receive(message, sender.name)

# Usage
room = ChatRoom("General")

alice = User("Alice")
bob = User("Bob")
charlie = User("Charlie")

room.add_user(alice)
room.add_user(bob)
room.add_user(charlie)

alice.send("Hello everyone!")
bob.send("Hi Alice!")
```

### UI Dialog Example

```python
from abc import ABC, abstractmethod

class DialogMediator(ABC):
    @abstractmethod
    def notify(self, sender: "Component", event: str):
        pass

class Component:
    def __init__(self, mediator: DialogMediator = None):
        self.mediator = mediator

# Components
class Button(Component):
    def click(self):
        print("Button clicked")
        self.mediator.notify(self, "click")

class Textbox(Component):
    def __init__(self, mediator=None):
        super().__init__(mediator)
        self.text = ""
    
    def set_text(self, text: str):
        self.text = text
        self.mediator.notify(self, "text_changed")

class Checkbox(Component):
    def __init__(self, mediator=None):
        super().__init__(mediator)
        self.checked = False
    
    def toggle(self):
        self.checked = not self.checked
        print(f"Checkbox {'checked' if self.checked else 'unchecked'}")
        self.mediator.notify(self, "toggle")

class Label(Component):
    def __init__(self, mediator=None):
        super().__init__(mediator)
        self.text = ""
    
    def set_text(self, text: str):
        self.text = text
        print(f"Label: {text}")

# Concrete Mediator - Login Dialog
class LoginDialog(DialogMediator):
    def __init__(self):
        self.username = Textbox(self)
        self.password = Textbox(self)
        self.remember_me = Checkbox(self)
        self.login_btn = Button(self)
        self.status = Label(self)
    
    def notify(self, sender: Component, event: str):
        if sender == self.login_btn and event == "click":
            self.validate_login()
        elif sender == self.remember_me and event == "toggle":
            if self.remember_me.checked:
                self.status.set_text("Credentials will be saved")
            else:
                self.status.set_text("")
        elif event == "text_changed":
            # Enable/disable button based on input
            self.check_inputs()
    
    def validate_login(self):
        if self.username.text and self.password.text:
            self.status.set_text("Logging in...")
        else:
            self.status.set_text("Please fill all fields")
    
    def check_inputs(self):
        if self.username.text and self.password.text:
            print("Login button enabled")
        else:
            print("Login button disabled")

# Usage
dialog = LoginDialog()
dialog.username.set_text("john")
dialog.password.set_text("secret")
dialog.remember_me.toggle()
dialog.login_btn.click()
```

### TypeScript
```typescript
interface Mediator {
    notify(sender: Component, event: string): void;
}

class Component {
    constructor(protected mediator?: Mediator) {}
    setMediator(mediator: Mediator): void {
        this.mediator = mediator;
    }
}

class Button extends Component {
    click(): void {
        console.log("Button clicked");
        this.mediator?.notify(this, "click");
    }
}

class Dropdown extends Component {
    selected: string = "";
    
    select(item: string): void {
        this.selected = item;
        console.log(`Selected: ${item}`);
        this.mediator?.notify(this, "select");
    }
}

class FormMediator implements Mediator {
    private submitBtn: Button;
    private dropdown: Dropdown;
    
    constructor() {
        this.submitBtn = new Button(this);
        this.dropdown = new Dropdown(this);
    }
    
    notify(sender: Component, event: string): void {
        if (sender === this.dropdown && event === "select") {
            console.log("Enabling submit button");
        }
        if (sender === this.submitBtn && event === "click") {
            console.log(`Submitting: ${this.dropdown.selected}`);
        }
    }
    
    // Expose components
    getDropdown(): Dropdown { return this.dropdown; }
    getSubmitBtn(): Button { return this.submitBtn; }
}

// Usage
const form = new FormMediator();
form.getDropdown().select("Option A");
form.getSubmitBtn().click();
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Single Responsibility: centralize communication | Mediator can become God Object |
| Open/Closed: add new mediators without changing components | |
| Reduce coupling between components | |
| Reuse components more easily | |

## Related Patterns
- **Facade**: Similar but Facade is one-way (doesn't know about subsystem); Mediator is bidirectional
- **Observer**: Mediator uses Observer to communicate with colleagues
- **Chain of Responsibility**: Colleagues can pass requests to mediator
