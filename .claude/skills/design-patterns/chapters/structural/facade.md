# Facade Pattern

## Intent
Provide a unified interface to a set of interfaces in a subsystem. Facade defines a higher-level interface that makes the subsystem easier to use.

## Structure
```
    Client ──────────► Facade
                       + operation() {
                           subsystem1.op()
                           subsystem2.op()
                           subsystem3.op()
                         }
                            │
           ┌────────────────┼────────────────┐
           ▼                ▼                ▼
      Subsystem1       Subsystem2       Subsystem3
      + operation()    + operation()    + operation()
```

## Participants
- **Facade**: Knows which subsystem classes handle requests; delegates to subsystems
- **Subsystem classes**: Implement functionality; unaware of facade
- **Client**: Uses facade instead of calling subsystem directly

## When to Use
✅ Provide simple interface to complex subsystem  
✅ Decouple clients from subsystem components  
✅ Layer your subsystems (each layer has a facade entry point)  
✅ Wrap poorly designed APIs  

## Example: Home Theater System

### Python
```python
# Complex subsystem classes
class Amplifier:
    def on(self): return "Amplifier on"
    def set_volume(self, level: int): return f"Volume set to {level}"
    def off(self): return "Amplifier off"

class DVDPlayer:
    def on(self): return "DVD Player on"
    def play(self, movie: str): return f"Playing '{movie}'"
    def stop(self): return "DVD stopped"
    def off(self): return "DVD Player off"

class Projector:
    def on(self): return "Projector on"
    def wide_screen_mode(self): return "Widescreen mode enabled"
    def off(self): return "Projector off"

class Lights:
    def dim(self, level: int): return f"Lights dimmed to {level}%"
    def on(self): return "Lights on"

class Screen:
    def down(self): return "Screen lowered"
    def up(self): return "Screen raised"

# Facade
class HomeTheaterFacade:
    def __init__(self):
        self.amp = Amplifier()
        self.dvd = DVDPlayer()
        self.projector = Projector()
        self.lights = Lights()
        self.screen = Screen()
    
    def watch_movie(self, movie: str) -> list:
        """Simplified interface for complex operation"""
        actions = [
            "=== Getting ready to watch movie ===",
            self.lights.dim(10),
            self.screen.down(),
            self.projector.on(),
            self.projector.wide_screen_mode(),
            self.amp.on(),
            self.amp.set_volume(5),
            self.dvd.on(),
            self.dvd.play(movie)
        ]
        return actions
    
    def end_movie(self) -> list:
        actions = [
            "=== Shutting down theater ===",
            self.dvd.stop(),
            self.dvd.off(),
            self.amp.off(),
            self.projector.off(),
            self.screen.up(),
            self.lights.on()
        ]
        return actions

# Usage - simple interface
theater = HomeTheaterFacade()

for action in theater.watch_movie("Inception"):
    print(action)

print()

for action in theater.end_movie():
    print(action)
```

### TypeScript
```typescript
class Amplifier {
    on(): string { return "Amplifier on"; }
    setVolume(level: number): string { return `Volume: ${level}`; }
    off(): string { return "Amplifier off"; }
}

class DVDPlayer {
    on(): string { return "DVD on"; }
    play(movie: string): string { return `Playing ${movie}`; }
    off(): string { return "DVD off"; }
}

class Projector {
    on(): string { return "Projector on"; }
    off(): string { return "Projector off"; }
}

class HomeTheaterFacade {
    private amp = new Amplifier();
    private dvd = new DVDPlayer();
    private projector = new Projector();
    
    watchMovie(movie: string): string[] {
        return [
            this.projector.on(),
            this.amp.on(),
            this.amp.setVolume(5),
            this.dvd.on(),
            this.dvd.play(movie)
        ];
    }
    
    endMovie(): string[] {
        return [
            this.dvd.off(),
            this.amp.off(),
            this.projector.off()
        ];
    }
}

const theater = new HomeTheaterFacade();
theater.watchMovie("Inception").forEach(console.log);
```

## Pros and Cons
| Pros | Cons |
|------|------|
| Isolate clients from subsystem complexity | Facade can become god object |
| Weak coupling between client and subsystem | |
| Doesn't prevent direct subsystem access if needed | |

## Related Patterns
- **Abstract Factory**: Can be used with Facade to create subsystem objects
- **Mediator**: Similar abstraction but Mediator's colleagues know about it
- **Singleton**: Facade is often a Singleton
- **Adapter**: Wraps one object; Facade wraps entire subsystem
