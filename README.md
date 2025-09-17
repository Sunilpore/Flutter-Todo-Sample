# todo_sample

📌 **TODO Sample**
A Todo CRUD operation sample project demonstrating Clean Architecture with Flutter.

## Getting Started

This project follows Clean Architecture principles and uses:
- __Cubit__ → State management
- __Dio__ → Networking
- __GetX__ → Dependency injection, service locator & routing


--------------------------------------------------------------
🏗️ Architecture Overview
--------------------------------------------------------------

The project is divided into 3 main layers:

🔹 Data Layer
- Handles API calls, parsing, and response mapping
- Validations and error handling
- Repository implementation

🔹 Domain Layer
- Entities → Core business objects
- Use Cases → Business logic, interacts with repositories
- Defines contracts between Domain and Data

🔹 Presentation Layer
- UI widgets
- Cubit (Bloc) for state management
- Handles UI logic and user interaction


***API → Parser → Entity → Model → UI***

__Parser:__ Converts raw API response to usable format
__Entity:__ Core domain objects (business rules)
__Model:__ Data representation at the UI layer
__Cubit:__ Controls state for UI based on model


# 📂 Project Structure

```plaintext
lib/
│── 📡 data/                      
│   ├── 🌐 api/          # Dio setup, endpoints  
│   ├── 🧩 models/       # Data models  
│   ├── 📦 repositories/ # Repository implementation  
│
│── 🏗️ domain/  
│   ├── 🏷️ entities/     # Business objects  
│   ├── ⚙️ usecases/     # Business logic  
│
│── 🎨 presentation/  
│   ├── 🎛️ cubit/        # Cubit state management  
│   ├── 📱 pages/        # Screens (UI)  
│   ├── 🔁 widgets/      # Reusable widgets  
│
│── 🛠️ core/             # Common utils, constants, error handling  


⚡ **Features**
✅ Fetch todos from API
✅ Add new todo
✅ Update existing todo
✅ Delete todo
✅ Mark todo completed/pending

▶️ Running the Project
- flutter pub get
- flutter run
