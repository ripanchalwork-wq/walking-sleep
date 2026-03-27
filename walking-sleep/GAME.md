# Walking Sleep - Game Guide

## What is Walking Sleep?

Walking Sleep is a 2D pet rescue and town management game built in Godot 4.6. By day, you care for your pet — feeding, healing, and training it. By night, the town's residents transform into zombies, and only your pet can navigate the dangers to rescue them before dawn.

The core loop: **Care creates power.** A well-fed, trained, loyal pet is faster, stronger, and better at rescuing townspeople.

---

## How to Run the Game

### Requirements
- **Godot 4.6** (with Jolt Physics)
- Windows 10/11 (D3D12 rendering)

### Launch Methods

**From Godot Editor:**
1. Open Godot 4.6
2. Import the project from `walking-sleep/project.godot`
3. Press **F5** to run

**From Command Line:**
```
godot --path "C:\Users\qoneq\Downloads\Walking Sleep\walking-sleep"
```

---

## Controls

| Key | Action |
|-----|--------|
| **W / Up Arrow** | Move up |
| **A / Left Arrow** | Move left |
| **S / Down Arrow** | Move down |
| **D / Right Arrow** | Move right |
| **1** | Ability: Bark Stun (stuns nearby zombies) |
| **2** | Ability: Shield Zone (damage reduction aura) |
| **E** | Interact (talk to NPCs, collect resources) |
| **ESC** | Pause menu (resume, save, quit to menu) |

---

## Game Phases

### Day Phase (120 seconds)
During the day:
- **Feed your pet** — Click the food icon (bottom-right) to restore hunger
- **Heal your pet** — Click the medkit icon to restore health
- **Train your pet** — Click the toy icon to build skills (costs stamina)
- **Collect resources** — Walk near colored squares and press **E** to gather wood, cloth, herbs, or metal
- **Talk to NPCs** — Walk near residents and press **E**
- NPCs follow daily schedules: home → work → leisure → home

### Night Phase (90 seconds)
When night falls:
- The screen darkens (day/night cycle visual)
- Corrupted NPCs transform into **zombies**
- Zombies wander, chase your pet, and attack
- Use abilities (**1** = Bark Stun, **2** = Shield Zone) to survive
- **Panic meter** rises during night — high panic = stronger zombies
- Your pet's stamina drains and fear increases at night
- Dawn restores zombies back to human form

---

## HUD Guide

### Top-Left Panel
- **Pet portrait** with stat bars:
  - **HP** (red) — Pet health. Reaches 0 = pet is stunned
  - **HNG** (blue) — Hunger. Decays over time, feed to restore
  - **STA** (yellow) — Stamina. Recovers during day, drains at night
  - **LOY** (green) — Loyalty. Increases with care, decays slowly
  - **FEAR** (purple) — Fear. Rises at night, recovers during day

### Top-Right Panel
- **Day counter** — Current day number
- **Night timer** — Countdown to dawn (night only)
- **Town Humanity** — Overall town health (starts at 80%)
- **Resources** — Wood, Cloth, Herbs, Metal counts

### Top-Center
- **Panic bar** (night only) — Town panic level. Higher = harder enemies

### Bottom-Right
- **Action buttons** (day only):
  - Food icon = Feed pet (+25 hunger)
  - Medkit icon = Heal pet (+30 health)
  - Toy icon = Train pet (costs stamina, builds random skill)

---

## Core Systems

### Pet Stats
| Stat | Effect |
|------|--------|
| Health | Pet survivability. 0 = stunned, can't act |
| Stamina | Ability fuel. Drains at night, recovers during day |
| Hunger | Decays constantly. Low hunger = weaker pet |
| Loyalty | Bond with owner. High loyalty = better abilities |
| Fear | Stress from night. High fear = reduced performance |

### Corruption System (NPCs)
Each resident has a corruption level (5 stages):
1. **Human** — Normal behavior
2. **Disturbed** — Slightly affected
3. **Twilight-Shifted** — Partial zombie traits
4. **Nightwalker** — Fully transforms at night
5. **Lost** — Nearly permanent. Very hard to rescue

Successful rescues reduce corruption. Failed nights increase it.

### Town Humanity
- Starts at **80/100**
- Decays by 2 each day naturally
- **Increases** when you rescue residents (+5 per rescue)
- **Decreases** when residents aren't rescued
- Reaches 0 = **Game Over** (town is lost)
- Reaches 95+ after Day 20 = **Golden Dawn ending** (cure discovered!)

### Crafting
Collect resources and craft items:
| Item | Cost | Effect |
|------|------|--------|
| Tracking Collar | 2 Wood, 1 Metal | Better owner tracking |
| Glow Lantern | 1 Wood, 2 Cloth, 1 Herbs | Reveals safe routes |
| Repellent Incense | 3 Herbs, 1 Cloth | Repels zombies |
| Shield Collar | 2 Metal, 1 Cloth | Reduces damage taken |
| Speed Treat | 2 Herbs | Temporary speed boost |
| Mega Meal | 1 Herbs, 1 Wood | Instant energy restore |
| Rescue Whistle | 3 Metal, 1 Wood | Summon nearby allies |

### Season Events (Random)
Some nights have special events (25% chance):
- **Blood Moon** — Zombies are 50% stronger
- **Eclipse** — Reduced visibility
- **Storm** — Pet moves 20% slower

---

## Endings

| Ending | Condition |
|--------|-----------|
| **Golden Dawn** | Town Humanity >= 95 after Day 20 — Cure discovered! |
| **Wild Pact** | Town Humanity <= 30 after Day 15 — Embrace the wild |
| **Pet Ascension** | 5+ pets unlocked after Day 25 — Pets transcend |
| **Town Lost** | Town Humanity reaches 0 — The town falls |

---

## Pet Types (Planned)
| Type | Specialty |
|------|-----------|
| Dog | Fast tracking and rescue |
| Cat | Stealth and rooftop paths |
| Tortoise | Slow but high defense |
| Rabbit | Fastest movement |
| Elephant | Crowd control, path clearing |
| Bird | Aerial scouting |
| Fox | Trap detection |
| Monkey | Item interaction |

Currently playable: **Dog** (default starter pet)

---

## Tips
- **Feed your pet every day** — Hunger is the fastest-decaying stat
- **Train during early days** — Build skills before nights get harder
- **Don't stay near zombies** — They deal continuous damage
- **Use Bark Stun wisely** — It has a 5-second cooldown
- **Collect resources** — Walk near colored squares and press E
- **Watch Town Humanity** — It decays daily, rescue residents to keep it up
- **Save often** — Press ESC → Save Game before risky nights

---

## Project Structure
```
walking-sleep/
├── project.godot          # Godot project config
├── scenes/                # All .tscn scene files
│   ├── characters/        # Pet, NPC scenes
│   ├── enemies/           # Zombie scene
│   ├── ui/                # HUD, menus
│   └── world/             # Town gameplay scene
├── scripts/               # All GDScript files
│   ├── autoloads/         # Global singletons
│   ├── characters/        # Pet, NPC logic
│   ├── enemies/           # Zombie AI
│   ├── systems/           # Game systems
│   ├── abilities/         # Pet abilities
│   ├── ui/                # UI scripts
│   └── world/             # Town controller
├── assets/                # Art, audio, shaders
│   ├── sprites/           # Character + UI sprites
│   ├── audio/             # Music + SFX (todo)
│   └── shaders/           # Visual effects
└── resources/             # Godot resource files
```

---

*Walking Sleep v0.1 — Built with Godot 4.6*
