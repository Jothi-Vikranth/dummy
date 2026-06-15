# Proxy Pattern

## Intent
Provide a surrogate or placeholder for another object to control access to it.

## Structure
```
    Client ──────────► Subject (interface)
                       + request()
                            │
              ┌─────────────┴─────────────┐
              │                           │
         RealSubject                    Proxy
         + request()                 - realSubject: RealSubject
                                     + request() {
                                         // access control
                                         realSubject.request()
                                         // additional behavior
                                       }
```

## Proxy Types

| Type | Purpose | Use Case |
|------|---------|----------|
| **Virtual Proxy** | Lazy initialization | Defer expensive object creation |
| **Protection Proxy** | Access control | Check permissions before access |
| **Remote Proxy** | Remote object | Local representative for remote service |
| **Logging Proxy** | Logging | Log all requests |
| **Caching Proxy** | Caching | Cache expensive operation results |
| **Smart Reference** | Reference counting | Track object references |

## Participants
- **Subject**: Common interface for RealSubject and Proxy
- **RealSubject**: Real object the proxy represents
- **Proxy**: Controls access to RealSubject

## When to Use
✅ Lazy initialization of heavyweight objects  
✅ Access control (permissions)  
✅ Local execution of remote service  
✅ Logging requests  
✅ Caching request results  

## Example: Image Loading with Virtual Proxy

### Python
```python
from abc import ABC, abstractmethod
import time

# Subject
class Image(ABC):
    @abstractmethod
    def display(self) -> str:
        pass
    
    @abstractmethod
    def get_dimensions(self) -> tuple:
        pass

# RealSubject - expensive to create
class HighResImage(Image):
    def __init__(self, filename: str):
        self.filename = filename
        self._load_from_disk()  # Expensive operation
    
    def _load_from_disk(self):
        print(f"Loading {self.filename} from disk...")
        time.sleep(1)  # Simulate slow loading
        self._width = 4000
        self._height = 3000
        print(f"Loaded {self.filename}")
    
    def display(self) -> str:
        return f"Displaying {self.filename} ({self._width}x{self._height})"
    
    def get_dimensions(self) -> tuple:
        return (self._width, self._height)

# Virtual Proxy - lazy loading
class ImageProxy(Image):
    def __init__(self, filename: str):
        self.filename = filename
        self._real_image: HighResImage = None
        # Store lightweight metadata
        self._cached_dimensions = (4000, 3000)  # From file metadata
    
    def _load_real_image(self):
        if self._real_image is None:
            self._real_image = HighResImage(self.filename)
    
    def display(self) -> str:
        # Load only when needed
        self._load_real_image()
        return self._real_image.display()
    
    def get_dimensions(self) -> tuple:
        # Return cached data without loading
        return self._cached_dimensions

# Usage
print("Creating image proxies...")
images = [
    ImageProxy("photo1.jpg"),
    ImageProxy("photo2.jpg"),
    ImageProxy("photo3.jpg"),
]
print("Proxies created (no loading yet)\n")

# Get dimensions without loading
for img in images:
    print(f"Dimensions: {img.get_dimensions()}")

print("\nDisplaying first image only...")
print(images[0].display())  # Only this one loads
```

### Protection Proxy Example

```python
class Document:
    def __init__(self, content: str):
        self.content = content
    
    def read(self) -> str:
        return self.content
    
    def write(self, content: str):
        self.content = content

class DocumentProxy:
    def __init__(self, document: Document, user_role: str):
        self._document = document
        self._user_role = user_role
    
    def read(self) -> str:
        return self._document.read()
    
    def write(self, content: str):
        if self._user_role != "admin":
            raise PermissionError("Only admins can write")
        self._document.write(content)

# Usage
doc = Document("Original content")
user_proxy = DocumentProxy(doc, "user")
admin_proxy = DocumentProxy(doc, "admin")

print(user_proxy.read())  # OK
admin_proxy.write("New content")  # OK
user_proxy.write("Hack!")  # PermissionError
```

### TypeScript - Caching Proxy

```typescript
interface YouTubeAPI {
    getVideo(id: string): string;
    listVideos(): string[];
}

class RealYouTubeAPI implements YouTubeAPI {
    getVideo(id: string): string {
        console.log(`Fetching video ${id} from YouTube...`);
        return `Video data for ${id}`;
    }
    
    listVideos(): string[] {
        console.log("Fetching video list from YouTube...");
        return ["video1", "video2", "video3"];
    }
}

class CachingYouTubeProxy implements YouTubeAPI {
    private cache = new Map<string, string>();
    private listCache: string[] | null = null;
    
    constructor(private api: RealYouTubeAPI) {}
    
    getVideo(id: string): string {
        if (!this.cache.has(id)) {
            this.cache.set(id, this.api.getVideo(id));
        }
        return this.cache.get(id)!;
    }
    
    listVideos(): string[] {
        if (!this.listCache) {
            this.listCache = this.api.listVideos();
        }
        return this.listCache;
    }
}

// Usage
const proxy = new CachingYouTubeProxy(new RealYouTubeAPI());
proxy.getVideo("abc123");  // Fetches from API
proxy.getVideo("abc123");  // Returns cached
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Control service without clients knowing | Code complexity |
| Manage lifecycle of service object | Response delay from proxy |
| Works even if service isn't ready | |
| Open/Closed: add new proxies without changing service | |

## Related Patterns
- **Adapter**: Different interface; Proxy provides same interface
- **Decorator**: Same interface but adds behavior; Proxy controls access
- **Facade**: Buffers complex subsystem; Proxy has same interface as subject
