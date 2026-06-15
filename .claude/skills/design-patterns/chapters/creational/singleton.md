# Singleton Pattern

## Intent

Ensure a class has only one instance and provide a global point of access to it.

## Structure

```
┌─────────────────────────────────────────────────────────┐
│                       Singleton                          │
│  ───────────────────────────────────────────────────────│
│  - instance: Singleton (static)                          │
│  - data                                                  │
│  ───────────────────────────────────────────────────────│
│  - Singleton() (private constructor)                     │
│  + getInstance(): Singleton (static)                     │
│  + businessLogic()                                       │
└─────────────────────────────────────────────────────────┘
```

## Participants

- **Singleton**: Declares static method `getInstance()` that returns same instance; private constructor prevents external instantiation

## When to Use

✅ When exactly one instance of a class is needed (database connection, file manager)  
✅ When you need stricter control over global variables  
✅ For managing shared resources (config, logging, caching)  

## ⚠️ Criticisms and Alternatives

Singleton is often considered an **anti-pattern** because:
- Violates Single Responsibility Principle (manages own lifecycle + business logic)
- Makes unit testing difficult (hidden dependencies, global state)
- Introduces tight coupling across codebase
- Can mask design problems (often used as glorified global variable)

**Alternatives:**
- **Dependency Injection**: Pass instance to classes that need it
- **Service Locator**: Registry that provides instances
- **Module-level instance**: Language features (Python modules, ES modules)

## Example Implementations

### Python - Thread-Safe Singleton

```python
import threading
from typing import Optional

class Singleton:
    _instance: Optional["Singleton"] = None
    _lock: threading.Lock = threading.Lock()
    
    def __new__(cls):
        if cls._instance is None:
            with cls._lock:
                # Double-checked locking
                if cls._instance is None:
                    cls._instance = super().__new__(cls)
                    cls._instance._initialized = False
        return cls._instance
    
    def __init__(self):
        if self._initialized:
            return
        self._initialized = True
        self.data = {}
    
    def set_value(self, key: str, value):
        self.data[key] = value
    
    def get_value(self, key: str):
        return self.data.get(key)

# Usage
s1 = Singleton()
s2 = Singleton()
print(s1 is s2)  # True

s1.set_value("config", "value")
print(s2.get_value("config"))  # "value"
```

### Python - Metaclass Singleton

```python
class SingletonMeta(type):
    _instances = {}
    _lock = threading.Lock()
    
    def __call__(cls, *args, **kwargs):
        if cls not in cls._instances:
            with cls._lock:
                if cls not in cls._instances:
                    instance = super().__call__(*args, **kwargs)
                    cls._instances[cls] = instance
        return cls._instances[cls]

class Database(metaclass=SingletonMeta):
    def __init__(self):
        self.connection = "Connected to database"
    
    def query(self, sql: str):
        return f"Executing: {sql}"

# Usage
db1 = Database()
db2 = Database()
print(db1 is db2)  # True
```

### Python - Module-Level (Pythonic)

```python
# config.py - The simplest Python "singleton"
class _Config:
    def __init__(self):
        self.settings = {}
    
    def get(self, key, default=None):
        return self.settings.get(key, default)
    
    def set(self, key, value):
        self.settings[key] = value

# Module-level instance
config = _Config()

# Usage (from other files)
# from config import config
# config.set("debug", True)
```

### TypeScript - Thread-Safe Singleton

```typescript
class Singleton {
    private static instance: Singleton;
    private data: Map<string, any> = new Map();
    
    private constructor() {
        // Private constructor prevents direct instantiation
    }
    
    public static getInstance(): Singleton {
        if (!Singleton.instance) {
            Singleton.instance = new Singleton();
        }
        return Singleton.instance;
    }
    
    public setValue(key: string, value: any): void {
        this.data.set(key, value);
    }
    
    public getValue(key: string): any {
        return this.data.get(key);
    }
}

// Usage
const s1 = Singleton.getInstance();
const s2 = Singleton.getInstance();
console.log(s1 === s2);  // true

s1.setValue("config", "value");
console.log(s2.getValue("config"));  // "value"
```

### Java - Thread-Safe with Enum (Recommended)

```java
// The most robust Java singleton - uses enum
public enum DatabaseConnection {
    INSTANCE;
    
    private Connection connection;
    
    DatabaseConnection() {
        // Initialize connection
        this.connection = createConnection();
    }
    
    private Connection createConnection() {
        // Create actual database connection
        return DriverManager.getConnection("jdbc:...");
    }
    
    public void query(String sql) {
        System.out.println("Executing: " + sql);
    }
}

// Usage
DatabaseConnection.INSTANCE.query("SELECT * FROM users");
```

### Java - Double-Checked Locking

```java
public class Singleton {
    private static volatile Singleton instance;
    private Map<String, Object> data = new HashMap<>();
    
    private Singleton() {}
    
    public static Singleton getInstance() {
        if (instance == null) {
            synchronized (Singleton.class) {
                if (instance == null) {
                    instance = new Singleton();
                }
            }
        }
        return instance;
    }
    
    public void setValue(String key, Object value) {
        data.put(key, value);
    }
    
    public Object getValue(String key) {
        return data.get(key);
    }
}
```

## Real-World Examples

### Logger Singleton

```python
import logging
from typing import Optional

class Logger:
    _instance: Optional["Logger"] = None
    
    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
            cls._instance._setup_logger()
        return cls._instance
    
    def _setup_logger(self):
        self._logger = logging.getLogger("app")
        self._logger.setLevel(logging.DEBUG)
        handler = logging.StreamHandler()
        formatter = logging.Formatter('%(asctime)s - %(levelname)s - %(message)s')
        handler.setFormatter(formatter)
        self._logger.addHandler(handler)
    
    def debug(self, msg): self._logger.debug(msg)
    def info(self, msg): self._logger.info(msg)
    def warning(self, msg): self._logger.warning(msg)
    def error(self, msg): self._logger.error(msg)

# Usage
logger = Logger()
logger.info("Application started")
```

### Configuration Manager

```python
import json
from pathlib import Path

class ConfigManager:
    _instance = None
    
    def __new__(cls):
        if cls._instance is None:
            cls._instance = super().__new__(cls)
            cls._instance._config = {}
        return cls._instance
    
    def load(self, filepath: str):
        with open(filepath) as f:
            self._config = json.load(f)
    
    def get(self, key: str, default=None):
        keys = key.split('.')
        value = self._config
        for k in keys:
            if isinstance(value, dict):
                value = value.get(k)
            else:
                return default
        return value if value is not None else default

# Usage
config = ConfigManager()
config.load("config.json")
db_host = config.get("database.host", "localhost")
```

## Pros and Cons

| Pros | Cons |
|------|------|
| Guaranteed single instance | Violates Single Responsibility Principle |
| Global access point | Makes unit testing difficult |
| Instance created only when first needed (lazy) | Requires special handling in multithreaded code |
| | Can mask bad design (global state) |
| | Tight coupling throughout codebase |

## Related Patterns

- **Abstract Factory, Builder, Prototype**: Can be implemented as Singletons
- **Facade**: Often a Singleton (single facade to subsystem)
- **State**: State objects are often Singletons
