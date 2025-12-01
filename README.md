> **Note:** To access all shared projects, get information about environment setup, and view other guides, please visit [Explore-In-HMOS-Wearable Index](https://github.com/Explore-In-HMOS-Wearable/hmos-index).

# HydrationWave

A fun, visual and interactive daily hydration tracker designed for HarmonyOS wearable devices.

Instead of a boring water counter, HydrationWave turns your daily hydration into a game-like experience.
Tap the growing water drop, fill the progress ring, and celebrate when you complete your daily goal.


| Feature        | Description                        |
|--------------|--------------------------------|
| Interactive Water Drop         | Each tap adds water and grows the drop briefly with animation.             |
| Progress Ring     | Shows hydration progress (0 → 100%).        |
| Daily Goal Tracking        | Default 2000 ml goal, fully state-driven.              |
| Celebration Mode  | When you reach the goal, sparkly text appears.   |
| Lightweight Design     | Optimized for small round watch screens.                |
---

### Preview
<div>
  <img src="screenshots/output_1.png" width="25%">
  <img src="screenshots/output_2.png" width="25%">
  <img src="screenshots/output_3.png" width="25%">
</div>

---

### Use Cases
- Minimal & touch-friendly hydration tracker for watches

- Gamified drinking habit formation

- Visual drop growth animation per sip

- Circular progress ring synced with daily goal

- Celebration animation when target is reached

- No phone needed — fully standalone wearOS experience

---

### Tech Stack

**Language**
- ArkTS

**SDK / Tools**
- HarmonyOS SDK (API 18+ recommended)
- DevEco Studio 5.x

**Libraries / Kits**
- UIAbility / ArkUI

---

### Directory Structure
|--- entryability
| |--- EntryAbility.ets # app launcher ability

|--- entrybackupability
| |--- EntryBackupAbility.ets # optional backup ability

|--- pages
| |--- HydrationWave.ets # main app screen

---

### App Flow
Home Screen
↓
Tap Drop → Add Water
↓
Progress Ring Updates
↓
Goal Achieved → Celebration Animation


---

### Supported Device
- Huawei Watch (HarmonyOS wearable series)
- Recommended: HarmonyOS 5.1.0 / API 18+

---

### License
MindMaze is distributed under the terms of the MIT License.
See the [LICENSE](LICENSE) file for more information.
