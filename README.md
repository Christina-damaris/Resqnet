ResQNet – Offline Bluetooth Mesh Emergency Communication System
---------------------------------------------------------

ResQNet is a decentralized communication platform designed for disaster zones, rural areas, and offline environments where the internet and cellular networks are unavailable. The system enables text-based messaging using Bluetooth mesh networking, allowing messages to hop across nearby devices until they reach the intended recipient. It supports encrypted communication, message retry logic, message queues, and device-to-device propagation.

---------------------------------------------------------

Overview
--------

The system performs the following core functions:

- Connects nearby devices using Bluetooth mesh networking
- Sends and receives offline messages through multi-hop routing
- Stores messages locally using SQLite for persistence
- Encrypts all messages end-to-end using AES encryption
- Tracks message delivery and prevents duplication
- Operates in real-time without internet or SIM connectivity

The platform is designed for emergency responders, rural deployment, student networks, and disaster scenarios.

---------------------------------------------------------

System Features
------------------

- Bluetooth mesh-based peer-to-peer networking
- Multi-hop message forwarding
- Local message queue with retry logic
- Offline message storage using SQLite
- AES encrypted secure messaging
- Delivery reports and message metadata
- Peer discovery and dynamic relay routing
- Extensible architecture for future modules

---------------------------------------------------------

App Data Structure
-----------------------

ResQNet/
 ├─ database/
 │    └─ messages.db
 ├─ logs/
 │    └─ mesh_history.log
 ├─ cache/
 └─ backups/

---------------------------------------------------------

Installation
--------------

Requirements:
- Flutter SDK
- Android Studio
- Bluetooth-enabled Android phone

Install dependencies:

flutter pub get

Required permissions (AndroidManifest.xml):
- BLUETOOTH
- BLUETOOTH_ADMIN
- ACCESS_FINE_LOCATION
- BLUETOOTH_CONNECT (Android 12+)
- POST_NOTIFICATIONS (Android 13+)

---------------------------------------------------------

Usage
-----

1. Install and open the app on 2 or more devices
2. Enable Bluetooth and approve permissions
3. Devices auto-discover and connect using mesh protocol
4. Send a message from the app home screen
5. Message will forward across nearby devices until delivered
6. View received messages in the inbox or delivery logs

Debug arguments (internal developer builds):

--debug-routing      => Show message hop chain
--stress-test        => Generate random messages
--broadcast-mode     => Send message to all nodes

---------------------------------------------------------

System Flow
-----------

Start
 ↓
Initialize Bluetooth Mesh + Permissions
 ↓
Scan and discover nearby nodes
 ↓
Message workflow:
   - Create payload
   - Encrypt with AES
   - Queue + broadcast to mesh
   - Retry until delivery confirmed
 ↓
Store message in SQLite + update UI
 ↓
Sync on new mesh nodes or returned devices

---------------------------------------------------------

Core Components
-----------------

- Flutter UI Layer
- Bluetooth Mesh Networking Service
- AES-256 Encryption Engine
- SQLite Local Storage System
- Message Queue and Retry Manager
- Multi-hop Forwarding Protocol Handler

---------------------------------------------------------

Future Extensions
--------------------

- Voice message support
- IoT-based distress beacons
- Satellite fallback integration
- Cloud sync when internet returns
- AI-based routing optimization
- SOS auto-broadcast safety mode

---------------------------------------------------------

