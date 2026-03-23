# [cite_start]VirtoStick [cite: 1]
[cite_start]**Universal Virtual Joystick Generator & Operator** [cite: 2]
[cite_start]*Flutter App — Complete Build Blueprint* [cite: 3]
Program Structure | Steps | Timeline | [cite_start]Commercial Readiness [cite: 4]

| Category | Details |
| :--- | :--- |
| **Prepared by** | [cite_start]Parker [cite: 5] |
| **Team** | [cite_start]MOVIS / VIT Chennai [cite: 5] |
| **Platform** | [cite_start]Flutter (Android + iOS) [cite: 5] |
| **Version** | [cite_start]1.0 — Blueprint [cite: 5] |
| **Date** | [cite_start]06 March 2026 [cite: 5] |

---

## [cite_start]1. App Vision & Core Concept [cite: 6]
[cite_start]VirtoStick is a cross-platform Flutter application that empowers users to create, save, and operate fully customizable virtual joysticks that communicate with any microcontroller board (Arduino, ESP32, Raspberry Pi, STM32, etc.) over Bluetooth Classic, BLE, or Wi-Fi. [cite: 7] [cite_start]Think of it as the Figma for robot controllers — you design once, deploy anywhere. [cite: 8]

### [cite_start]1.1 Problem Statement [cite: 9]
* [cite_start]Every robotics project needs a unique controller, but building one from scratch is time-consuming [cite: 10]
* [cite_start]Generic apps like Bluetooth Serial don't understand the robot's hardware topology [cite: 11]
* [cite_start]No existing tool auto-generates a control UI by analyzing the connected board [cite: 12]
* [cite_start]No cloud account system to save and share joystick profiles across devices [cite: 13]

### [cite_start]1.2 Unique Value Propositions [cite: 14]
* [cite_start]Auto-analysis of connected board to suggest optimal joystick layout [cite: 15]
* [cite_start]Persistent Google-linked profile with saved joystick configurations [cite: 16]
* [cite_start]Multi-protocol support: BT Classic, BLE, and Wi-Fi TCP/UDP [cite: 17]
* [cite_start]Commercial-grade UI with smooth real-time control with low latency [cite: 18]
* [cite_start]Full CRUD on saved joystick profiles per user account [cite: 19]

---

## [cite_start]2. App Architecture & Tech Stack [cite: 20]

### [cite_start]2.1 Technology Stack [cite: 21]
| Layer | Technology | Purpose |
| :--- | :--- | :--- |
| **Frontend** | [cite_start]Flutter 3.x (Dart) [cite: 22] | [cite_start]Cross-platform UI (Android + iOS) [cite: 22] |
| **State Mgmt** | [cite_start]Riverpod / BLoC [cite: 22] | [cite_start]Reactive state management [cite: 22] |
| **Auth** | [cite_start]Firebase Auth + Google Sign-In [cite: 22] | [cite_start]Secure Google OAuth login [cite: 22] |
| **Cloud DB** | [cite_start]Firebase Firestore [cite: 22] | [cite_start]Save joystick configs per user [cite: 22] |
| **Local DB** | [cite_start]Hive / SQLite [cite: 22] | [cite_start]Offline cache of joystick profiles [cite: 22] |
| [cite_start]**Bluetooth** | flutter_bluetooth_serial + flutter_blue_plus [cite: 22] | [cite_start]BT Classic + BLE dual support [cite: 22] |
| [cite_start]**Wi-Fi** | dart:io TCP/UDP Sockets [cite: 22] | [cite_start]Wi-Fi communication with boards [cite: 22] |
| **Navigation** | [cite_start]GoRouter [cite: 22] | [cite_start]Declarative route management [cite: 22] |
| **UI Theme** | [cite_start]Material Design 3 + Custom [cite: 22] | [cite_start]Polished commercial-grade look [cite: 22] |
| **CI/CD** | [cite_start]GitHub Actions + Fastlane [cite: 22] | [cite_start]Automated build and deploy [cite: 22] |
| **Analytics** | [cite_start]Firebase Analytics + Crashlytics [cite: 22] | [cite_start]Usage tracking and crash reports [cite: 22] |

### [cite_start]2.2 Folder & Module Structure [cite: 23]
[cite_start]The project follows a feature-first architecture for maximum scalability: [cite: 24]

| Path | Description |
| :--- | :--- |
| `lib/main.dart` | [cite_start]App entry point, Firebase init, GoRouter setup [cite: 25] |
| `lib/core/` | [cite_start]Theme, constants, utilities, base classes [cite: 25] |
| `lib/core/theme/` | [cite_start]AppTheme, ColorPalette, TextStyles [cite: 25] |
| `lib/core/router/` | [cite_start]GoRouter config, route guards, transitions [cite: 25] |
| `lib/core/services/` | [cite_start]Firebase, BT, WiFi, board analysis services [cite: 25] |
| `lib/features/auth/` | [cite_start]Login page, Google Sign-In, auth controller [cite: 25] |
| `lib/features/home/` | [cite_start]Home screen, joystick grid, account menu [cite: 25] |
| `lib/features/creator/` | [cite_start]Joystick builder wizard (multi-step form) [cite: 25] |
| `lib/features/connector/` | [cite_start]BT/WiFi scanner, connection manager, board probe [cite: 25] |
| `lib/features/operator/` | [cite_start]Real-time joystick runtime, gesture handling [cite: 25] |
| `lib/features/analysis/` | [cite_start]Board analysis engine, layout generator [cite: 25] |
| `lib/models/` | [cite_start]JoystickConfig, BoardProfile, UserProfile models [cite: 25] |
| `lib/repositories/` | [cite_start]Firestore CRUD, local Hive repositories [cite: 25] |
| `lib/widgets/` | [cite_start]Shared reusable widgets (buttons, cards, etc.) [cite: 25] |
| `test/` | [cite_start]Unit tests, widget tests, integration tests [cite: 25] |
| `assets/` | [cite_start]Icons, animations, board profile JSONs [cite: 25] |

---

## [cite_start]3. Screen-by-Screen Breakdown [cite: 26]

### [cite_start]3.1 Splash Screen [cite: 27]
* [cite_start]Firebase initialization and auth state check [cite: 28]
* [cite_start]Auto-navigate to Login if unauthenticated, Home if authenticated [cite: 29]
* [cite_start]Animated logo with app branding [cite: 30]

### [cite_start]3.2 Login / Authentication Screen [cite: 31]
* [cite_start]Google Sign-In button (primary) using firebase_auth + google_sign_in packages [cite: 32]
* [cite_start]Animated background or joystick-themed hero visual [cite: 33]
* [cite_start]Auth error handling with user-friendly toasts [cite: 34]
* [cite_start]First-time users: shown onboarding after successful login [cite: 35]
* [cite_start]Returning users: deep-linked to Home with profile loaded [cite: 36]

### [cite_start]3.3 Home Screen — Joystick Dashboard [cite: 37]
* [cite_start]Top app bar with user avatar (from Google profile) + sign-out option [cite: 38]
* [cite_start]Grid view of all saved joystick configurations with card thumbnails [cite: 39]
* [cite_start]Each card shows: joystick name, target board, connection type icon, last-used date [cite: 40]
* [cite_start]Long-press or swipe to reveal Delete option on any card [cite: 41]
* [cite_start]Floating Action Button (FAB) with + icon to create a new joystick [cite: 42]
* [cite_start]Empty-state illustration when no joysticks saved yet [cite: 43]
* [cite_start]Pull-to-refresh to re-sync configs from Firestore [cite: 44]

### [cite_start]3.4 New Joystick Wizard — Step 1: Bot Details [cite: 45]
* [cite_start]Text field: Joystick / Robot Name [cite: 46]
* [cite_start]Dropdown: Target Board Family (Arduino Uno, ESP32, Raspberry Pi 4, STM32, Custom) [cite: 47]
* [cite_start]Multi-select checkboxes for Features: Motors, Servos, LEDs, Camera, Gripper, Sensors, Custom PWM [cite: 48]
* [cite_start]Number of axes input (X, Y, Z, Rotation) [cite: 49]
* [cite_start]Connection type selector: Bluetooth Classic, BLE, Wi-Fi [cite: 50]
* [cite_start]Wi-Fi fields (conditional): Host IP, Port, Protocol (TCP/UDP) [cite: 51]

### [cite_start]3.5 New Joystick Wizard — Step 2: Connection & Board Analysis [cite: 52]
* [cite_start]BT: Scanning list with RSSI signal strength and device name filter [cite: 53]
* [cite_start]Wi-Fi: Ping test and socket handshake to validate reachability [cite: 54]
* [cite_start]Once connected, app sends a JSON probe command to the board [cite: 55]
* [cite_start]Board responds with capability manifest (channels, PWM pins, features available) [cite: 56]
* [cite_start]App parses manifest and feeds it to the Analysis Engine [cite: 57]

### [cite_start]3.6 New Joystick Wizard — Step 3: AI-Assisted Layout Generation [cite: 58]
* [cite_start]Analysis Engine maps board capabilities to UI widget types [cite: 59]
* [cite_start]Auto-generates suggested layout: virtual joystick thumbsticks, sliders, toggle buttons [cite: 60]
* [cite_start]User can preview the generated layout and drag/resize widgets [cite: 61]
* [cite_start]Option to add/remove widgets manually [cite: 62]
* [cite_start]Save configuration (written to Firestore and local cache) [cite: 63]

### [cite_start]3.7 Operator Screen — Real-Time Control [cite: 64]
* [cite_start]Full-screen landscape mode with immersive UI [cite: 65]
* [cite_start]Renders saved joystick layout from config model [cite: 66]
* [cite_start]Left/right thumbsticks with smooth GestureDetector-based tracking [cite: 67]
* [cite_start]Buttons, sliders, toggles all wired to outgoing packet builder [cite: 68]
* [cite_start]Packets serialized as JSON or binary frames and sent over active connection [cite: 69]
* [cite_start]Latency indicator and connection health badge visible on-screen [cite: 70]
* [cite_start]Emergency stop (double-tap) sends STOP command to all channels [cite: 71]
* [cite_start]Return to Home button with graceful disconnect [cite: 72]

---

## [cite_start]4. Key Technical Modules [cite: 73]

### [cite_start]4.1 Joystick Widget Engine [cite: 74]
[cite_start]The core rendering module that turns a JoystickConfig model into live, draggable widgets: [cite: 75]
* [cite_start]JoystickConfigModel: JSON-serializable model stored in Firestore [cite: 76]
* [cite_start]WidgetFactory: Maps widget type string to actual Flutter widget [cite: 77]
* [cite_start]ThumbstickWidget: Custom painter with circular deadzone, direction normalization (-1.0 to 1.0) [cite: 78]
* [cite_start]SliderControlWidget: Smooth animated slider with value clamping [cite: 79]
* [cite_start]ToggleButtonWidget: Stateful LED-style on/off toggle [cite: 80]
* [cite_start]Custom PWM knob for fine motor speed control [cite: 81]

### [cite_start]4.2 Communication Layer [cite: 82]
[cite_start]Abstracted CommService with a common interface, supporting three protocols: [cite: 83]
* [cite_start]BluetoothClassicComm: wraps flutter_bluetooth_serial, handles pairing and serial stream [cite: 84]
* [cite_start]BLEComm: wraps flutter_blue_plus, discovers services/characteristics, writes to GATT [cite: 85]
* [cite_start]WiFiComm: Uses dart:io RawDatagramSocket (UDP) or Socket (TCP) for low-latency packet send [cite: 86]
* [cite_start]PacketBuilder: Encodes joystick state delta into compact JSON or binary frame [cite: 87]
* [cite_start]CommMonitor: Tracks packet send rate, reconnection logic, connection health [cite: 88]

### [cite_start]4.3 Board Analysis Engine [cite: 89]
Triggered after successful connection. [cite_start]Sends a standardized probe and parses the response: [cite: 90]
* [cite_start]PROBE_COMMAND sent: {cmd: 'probe', version: '1.0'} [cite: 91]
* [cite_start]Expected board response: {board: 'ESP32', pins: [...], features: [...], channels: N} [cite: 92]
* [cite_start]LayoutSuggester: Uses a rule-based mapping table to recommend widget types per feature [cite: 93]
* [cite_start]Board profiles for known hardware are pre-loaded from assets/boards/*.json [cite: 94]
* [cite_start]Unknown boards fall back to a generic template with manual customization [cite: 95]

### [cite_start]4.4 Firebase Data Model [cite: 96]
[cite_start]Firestore document hierarchy: [cite: 97]
* [cite_start]users/{uid} — UserProfile: name, email, photoUrl, createdAt [cite: 98]
* [cite_start]users/{uid}/joysticks/{jid} — JoystickConfig: name, boardType, features, layout, protocol, createdAt, lastUsed [cite: 99]
* [cite_start]boards/{boardId} — GlobalBoardProfile (read-only): manufacturer data for known boards [cite: 100]
* [cite_start]Security Rules: users can only read/write their own joystick sub-collection [cite: 101]

---

## [cite_start]5. Flutter Packages (pubspec.yaml) [cite: 102]

| Package | Version | Purpose |
| :--- | :--- | :--- |
| **firebase_core** | [cite_start]^3.x [cite: 103] | [cite_start]Firebase initialization [cite: 103] |
| **firebase_auth** | [cite_start]^5.x [cite: 103] | [cite_start]Authentication [cite: 103] |
| **google_sign_in** | [cite_start]^6.x [cite: 103] | [cite_start]Google OAuth login [cite: 103] |
| **cloud_firestore** | [cite_start]^5.x [cite: 103] | [cite_start]Cloud database CRUD [cite: 103] |
| **firebase_analytics** | [cite_start]^11.x [cite: 103] | [cite_start]Usage analytics [cite: 103] |
| **firebase_crashlytics** | [cite_start]^4.x [cite: 103] | [cite_start]Crash reporting [cite: 103] |
| **flutter_riverpod** | [cite_start]^2.x [cite: 103] | [cite_start]State management [cite: 103] |
| **go_router** | [cite_start]^14.x [cite: 103] | [cite_start]Navigation / routing [cite: 103] |
| **flutter_bluetooth_serial** | [cite_start]^0.4.x [cite: 103] | [cite_start]BT Classic SPP [cite: 103] |
| **flutter_blue_plus** | [cite_start]^1.x [cite: 103] | [cite_start]BLE GATT client [cite: 103] |
| **hive_flutter** | [cite_start]^1.x [cite: 103] | [cite_start]Local offline DB [cite: 103] |
| **freezed + json_serializable** | [cite_start]^2.x [cite: 103] | [cite_start]Immutable models + JSON [cite: 103] |
| **lottie** | [cite_start]^3.x [cite: 103] | [cite_start]Animated onboarding/loading [cite: 103] |
| **permission_handler** | [cite_start]^11.x [cite: 103] | [cite_start]BT, Location permissions [cite: 103] |
| **flutter_screenutil** | [cite_start]^5.x [cite: 103] | [cite_start]Responsive sizing [cite: 103] |
| **shared_preferences** | [cite_start]^2.x [cite: 103] | [cite_start]Simple user prefs [cite: 103] |
| **package_info_plus** | [cite_start]^8.x [cite: 103] | [cite_start]App version info [cite: 103] |
| **in_app_review** | [cite_start]^2.x [cite: 103] | [cite_start]Prompt store review [cite: 103] |
| **purchases_flutter (RevenueCat)** | [cite_start]^7.x [cite: 103] | [cite_start]In-app purchases (Pro tier) [cite: 103] |

---

## [cite_start]6. Development Timeline & Milestone Targets [cite: 104]
Total estimated development time: 20 weeks (5 months). [cite_start]Divided into 6 sprints of 2–4 weeks each. [cite: 105] [cite_start]Suitable for a student developer building alongside academic commitments. [cite: 106]

### [cite_start]Sprint 0 — Project Setup (Week 1–2) [cite: 107]
| Task | Target Date | Status |
| :--- | :--- | :--- |
| Create Flutter project, configure pubspec.yaml | [cite_start]Day 3 [cite: 108] | [cite_start]To Do [cite: 108] |
| Initialize Firebase project (Auth + Firestore) | [cite_start]Day 4 [cite: 108] | [cite_start]To Do [cite: 108] |
| Configure Google Sign-In SHA keys (Android) | [cite_start]Day 5 [cite: 108] | [cite_start]To Do [cite: 108] |
| Setup GoRouter with placeholder screens | [cite_start]Day 6 [cite: 108] | [cite_start]To Do [cite: 108] |
| Configure Riverpod and base providers | [cite_start]Day 7 [cite: 108] | [cite_start]To Do [cite: 108] |
| Define all Freezed data models and generate code | [cite_start]Day 10 [cite: 108] | [cite_start]To Do [cite: 108] |
| Set up GitHub repo + Actions CI pipeline | [cite_start]Day 12 [cite: 108] | [cite_start]To Do [cite: 108] |
| **Sprint 0 Gate: App builds and routes between screens** | [cite_start]**Week 2 End** [cite: 108] | [cite_start]**Milestone** [cite: 108] |

### [cite_start]Sprint 1 — Auth & Home (Week 3–5) [cite: 109]
| Task | Target Date | Status |
| :--- | :--- | :--- |
| Build Splash screen with Firebase auth check | [cite_start]Week 3 [cite: 110] | [cite_start]To Do [cite: 110] |
| Implement Login screen with Google Sign-In | [cite_start]Week 3 [cite: 110] | [cite_start]To Do [cite: 110] |
| Build Home screen grid with Riverpod joystick list | [cite_start]Week 4 [cite: 110] | [cite_start]To Do [cite: 110] |
| Connect Firestore reads to Home screen list | [cite_start]Week 4 [cite: 110] | [cite_start]To Do [cite: 110] |
| Implement swipe-to-delete with Firestore write | [cite_start]Week 5 [cite: 110] | [cite_start]To Do [cite: 110] |
| Build empty-state illustration widget | [cite_start]Week 5 [cite: 110] | [cite_start]To Do [cite: 110] |
| **Sprint 1 Gate: Login, view saved joysticks, delete** | [cite_start]**Week 5 End** [cite: 110] | [cite_start]**Milestone** [cite: 110] |

### [cite_start]Sprint 2 — Bluetooth + Wi-Fi Connection (Week 6–9) [cite: 111]
| Task | Target Date | Status |
| :--- | :--- | :--- |
| Implement BT Classic scanner + pairing UI | [cite_start]Week 6 [cite: 112] | [cite_start]To Do [cite: 112] |
| Implement BLE scanner with RSSI and service filter | [cite_start]Week 7 [cite: 112] | [cite_start]To Do [cite: 112] |
| Implement TCP/UDP Wi-Fi socket manager | [cite_start]Week 7 [cite: 112] | [cite_start]To Do [cite: 112] |
| Build CommService abstraction layer | [cite_start]Week 8 [cite: 112] | [cite_start]To Do [cite: 112] |
| Implement board probe command and response parser | [cite_start]Week 8 [cite: 112] | [cite_start]To Do [cite: 112] |
| Test with ESP32 + Arduino boards on real hardware | [cite_start]Week 9 [cite: 112] | [cite_start]To Do [cite: 112] |
| **Sprint 2 Gate: Connect to board, receive probe response** | [cite_start]**Week 9 End** [cite: 112] | [cite_start]**Milestone** [cite: 112] |

### [cite_start]Sprint 3 — Joystick Creator Wizard (Week 10–13) [cite: 113]
| Task | Target Date | Status |
| :--- | :--- | :--- |
| Build multi-step wizard form (bot details step) | [cite_start]Week 10 [cite: 114] | [cite_start]To Do [cite: 114] |
| Build board analysis engine and LayoutSuggester | [cite_start]Week 11 [cite: 114] | [cite_start]To Do [cite: 114] |
| Build layout preview canvas with draggable widgets | [cite_start]Week 12 [cite: 114] | [cite_start]To Do [cite: 114] |
| Custom ThumbstickWidget with canvas painter | [cite_start]Week 12 [cite: 114] | [cite_start]To Do [cite: 114] |
| Slider, Toggle, PWM knob widget implementations | [cite_start]Week 13 [cite: 114] | [cite_start]To Do [cite: 114] |
| Save layout to Firestore and local Hive cache | [cite_start]Week 13 [cite: 114] | [cite_start]To Do [cite: 114] |
| **Sprint 3 Gate: Full wizard creates and saves joystick** | [cite_start]**Week 13 End** [cite: 114] | [cite_start]**Milestone** [cite: 114] |

### [cite_start]Sprint 4 — Operator Runtime (Week 14–16) [cite: 115]
| Task | Target Date | Status |
| :--- | :--- | :--- |
| Build Operator screen layout engine from config | [cite_start]Week 14 [cite: 116] | [cite_start]To Do [cite: 116] |
| Wire joystick gestures to PacketBuilder and CommService | [cite_start]Week 14 [cite: 116] | [cite_start]To Do [cite: 116] |
| Implement latency monitor and connection health badge | [cite_start]Week 15 [cite: 116] | [cite_start]To Do [cite: 116] |
| Emergency stop command + haptic feedback | [cite_start]Week 15 [cite: 116] | [cite_start]To Do [cite: 116] |
| Landscape lock + immersive full-screen mode | [cite_start]Week 16 [cite: 116] | [cite_start]To Do [cite: 116] |
| End-to-end test with physical robot / servo kit | [cite_start]Week 16 [cite: 116] | [cite_start]To Do [cite: 116] |
| **Sprint 4 Gate: Real-time control working on hardware** | [cite_start]**Week 16 End** [cite: 116] | [cite_start]**Milestone** [cite: 116] |

### [cite_start]Sprint 5 — Polish, Testing & Commercial Release (Week 17–20) [cite: 117]
| Task | Target Date | Status |
| :--- | :--- | :--- |
| Unit tests for all services and models (>80% coverage) | [cite_start]Week 17 [cite: 118] | [cite_start]To Do [cite: 118] |
| Widget tests for all screens | [cite_start]Week 17 [cite: 118] | [cite_start]To Do [cite: 118] |
| Integration tests with golden image snapshots | [cite_start]Week 18 [cite: 118] | [cite_start]To Do [cite: 118] |
| Firebase Crashlytics + Analytics integration | [cite_start]Week 18 [cite: 118] | [cite_start]To Do [cite: 118] |
| RevenueCat in-app purchase (Pro tier) integration | [cite_start]Week 18 [cite: 118] | [cite_start]To Do [cite: 118] |
| App Store Connect setup + Google Play Console setup | [cite_start]Week 19 [cite: 118] | [cite_start]To Do [cite: 118] |
| Store listings: screenshots, icon, description, ASO | [cite_start]Week 19 [cite: 118] | [cite_start]To Do [cite: 118] |
| Beta testing via TestFlight + Google Play Internal Track | [cite_start]Week 19–20 [cite: 118] | [cite_start]To Do [cite: 118] |
| Final regression testing and production build | [cite_start]Week 20 [cite: 118] | [cite_start]To Do [cite: 118] |
| **LAUNCH — Google Play + App Store submission** | [cite_start]**Week 20 End** [cite: 118] | [cite_start]**MILESTONE** [cite: 118] |

---

## [cite_start]7. Commercial Strategy & Monetization [cite: 119]

### [cite_start]7.1 Pricing Model [cite: 120]
| Tier | Price | Features |
| :--- | :--- | :--- |
| **Free** | [cite_start]₹0 / $0 [cite: 121] | [cite_start]2 saved joysticks, BT only, watermark in operator [cite: 121] |
| **Pro** | [cite_start]₹299 / $3.99/mo [cite: 121] | [cite_start]Unlimited joysticks, BT + BLE + Wi-Fi, no watermark [cite: 121] |
| **Lifetime** | [cite_start]₹1999 / $24.99 [cite: 121] | [cite_start]Everything in Pro, forever, priority support [cite: 121] |

### [cite_start]7.2 Target Markets [cite: 122]
* Robotics hobbyists and STEM students building Arduino/ESP32 projects [cite: 123]
* [cite_start]University teams participating in competitions (HERC, ABU Robocon, e-Yantra) [cite: 124]
* [cite_start]Educators and makers teaching IoT and robotics courses [cite: 125]
* Industrial IoT prototypers needing quick remote control of machinery [cite: 126]

### 7.3 Marketing Channels [cite: 127]
* [cite_start]Open source firmware library on GitHub (drives app adoption from developer community) [cite: 128]
* [cite_start]YouTube tutorials: 'Control your robot with VirtoStick in 5 minutes' [cite: 129]
* Product Hunt launch + Reddit: r/arduino, r/robotics, r/FlutterDev [cite: 130]
* [cite_start]Google Play Featured App submission under Education and Productivity [cite: 131]
* [cite_start]University hackathon sponsorships and demo booths [cite: 132]

### [cite_start]7.4 Board Firmware Companion [cite: 133]
[cite_start]To maximize compatibility and reduce setup friction, publish open-source firmware libraries: [cite: 134]
* Arduino Library (VirtoStick.h): handles probe command, parses joystick packets [cite: 135]
* [cite_start]ESP-IDF / MicroPython module for ESP32 boards [cite: 136]
* [cite_start]ROS 2 node for Raspberry Pi users (integrates with MOVIS rover work) [cite: 137]
* Published on Arduino Library Manager, PlatformIO registry, and pip [cite: 138]

---

## 8. Testing Strategy [cite: 139]

### 8.1 Testing Pyramid [cite: 140]
| Type | Tool | What to Test |
| :--- | :--- | :--- |
| **Unit Tests** | flutter_test [cite: 141] | Models, services, packet builder, analysis engine [cite: 141] |
| **Widget Tests** | flutter_test + mockito [cite: 141] | Each screen renders correctly, state changes [cite: 141] |
| **Integration Tests** | integration_test package [cite: 141] | Full user flows end-to-end on device [cite: 141] |
| **Hardware-in-loop** | Manual + ESP32 test bench [cite: 141] | Real BT/BLE/WiFi connection and control [cite: 141] |
| **Performance** | Flutter DevTools [cite: 141] | Frame rate >60fps on operator screen [cite: 141] |
| **Crash/Analytics** | Firebase Crashlytics [cite: 141] | Production crash monitoring post-launch [cite: 141] |

### 8.2 Key Test Cases [cite: 142]
* [cite_start]Auth: Google Sign-In success, failure, token refresh, sign-out [cite: 143]
* [cite_start]Home: Empty state display, joystick card render, delete with undo snackbar [cite: 144]
* Creator: All 3 wizard steps, validation errors, board probe timeout handling [cite: 145]
* [cite_start]Operator: Thumbstick value clamping to [-1,1], packet encode/decode roundtrip [cite: 146]
* [cite_start]Connection: BT pairing failure recovery, Wi-Fi socket reconnection logic [cite: 147]
* Offline: App loads cached joystick when Firestore unreachable [cite: 148]

---

## 9. Risks & Mitigations [cite: 149]
| Risk | Likelihood | Mitigation |
| :--- | :--- | :--- |
| **BT Classic unsupported on iOS** | High [cite: 150] | Disable BT Classic on iOS; offer BLE + Wi-Fi only [cite: 150] |
| **flutter_bluetooth_serial deprecated** | Medium [cite: 150] | Abstract CommService; swap impl without changing UI [cite: 150] |
| **Firebase cost scaling with free tier** | Low [cite: 150] | Cache aggressively in Hive; batch Firestore writes [cite: 150] |
| **Board probe not standardized across hardware** | High [cite: 150] | Pre-build profiles for top 10 boards; fallback to manual [cite: 150] |
| **Play Store rejection for BT permissions** | Medium [cite: 150] | Follow Android 12 BT permission guidelines exactly [cite: 150] |
| **Latency issues on BLE operator screen** | Medium [cite: 150] | Implement delta-only packet sends; 20ms send interval [cite: 150] |

---

## 10. Getting Started — First 7 Days [cite: 151]

**📌 Your first week checklist:** Complete these steps in order to get a working skeleton of VirtoStick running on your device within 7 days. [cite: 152]
* [cite_start]Install Flutter SDK (stable channel) and run flutter doctor to confirm all tools are green [cite: 153]
* [cite_start]Create Firebase project at console.firebase.google.com — enable Authentication (Google provider) and Firestore [cite: 154]
* Run: flutter create virtostick --org com.movis.virtostick [cite: 155]
* [cite_start]Add firebase_core, firebase_auth, google_sign_in, cloud_firestore to pubspec.yaml [cite: 156]
* Run flutterfire configure to generate google-services.json and GoogleService-Info.plist [cite: 157]
* [cite_start]Add SHA-1 and SHA-256 fingerprints from keytool to Firebase console (required for Google Sign-In on Android) [cite: 158]
* [cite_start]Add go_router and flutter_riverpod — create a 3-screen skeleton: Splash, Login, Home [cite: 159]
* Test Google Sign-In on a physical Android device (emulators have issues with Google auth) [cite: 160]
* [cite_start]Commit working skeleton to GitHub and set up GitHub Actions to run flutter test on every push [cite: 161]
* Celebrate — you have a working auth flow. [cite_start]Start Sprint 1! [cite: 162]

---

### [cite_start]Total Timeline Summary [cite: 163]
| | | | |
| :--- | :--- | :--- | :--- |
| [cite_start]**Sprint 0 (Setup):** Weeks 1–2 [cite: 163] | [cite_start]**Sprint 1 (Auth + Home):** Weeks 3–5 [cite: 163] | [cite_start]**Sprint 2 (Connectivity):** Weeks 6–9 [cite: 163] | [cite_start]**Sprint 3 (Creator):** Weeks 10–13 [cite: 163] |
| [cite_start]**Sprint 4 (Operator):** Weeks 14–16 [cite: 163] | [cite_start]**Sprint 5 (Launch):** Weeks 17–20 [cite: 163] | [cite_start]**Estimated Launch:** ~5 months from project start [cite: 163] | |