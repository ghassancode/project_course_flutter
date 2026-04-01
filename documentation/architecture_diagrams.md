# Application Architecture & Workflows

This document details the core architectural flows and user journeys of the Home Decor Application.

## 1. Application Navigation Workflow

The following flowchart describes the high-level navigation logic from app launch (Splash) to the final Checkout.

```mermaid
graph LR
    %% Class Definitions for Styling
    classDef start finish stroke:#391713,stroke-width:2px,fill:#F4B5A4,color:white,font-weight:bold;
    classDef decision stroke:#CC7861,stroke-width:2px,fill:#FBECE8,color:#391713,font-style:italic;
    classDef screen stroke:#CC7861,stroke-width:1px,fill:white,color:#391713;
    classDef action stroke:#F4B5A4,stroke-width:1px,fill:#FBECE8,color:#CC7861;

    subgraph Launch ["🚀 First Launch"]
        A([Splash Screen]):::start
        B{First Time?}:::decision
    end

    subgraph Onboarding ["📖 Welcome"]
        C[Onboarding Screen]:::screen
    end

    subgraph Auth ["🔐 Access"]
        D{Authenticated?}:::decision
        E[Login Screen]:::screen
    end

    subgraph Main ["🏠 Main App"]
        F[Home Screen]:::screen
        G[Product Details]:::screen
        I[Favorites Screen]:::screen
    end

    subgraph Shopping ["🛒 Cart & Order"]
        H[Add to Cart]:::action
        J[Cart Screen]:::screen
        K[Checkout Screen]:::screen
        L([Order Success]):::start
    end

    %% Connections
    A --> B
    B -->|Yes| C
    B -->|No| D
    C --> D
    D -->|No| E
    D -->|Yes| F
    E -->|Success| F

    F --> G
    G --> H
    G --> F
    
    H --> J
    J --> K
    K --> L

    G --- I
    F --- I

    %% Navigation
    linkStyle default stroke:#CC7861,stroke-width:1px;
```

---

## 2. Authentication Sequence Diagram

This diagram explains the flow of user login, token persistence, and profile fetching.

```mermaid
    sequenceDiagram
        actor User
        participant UI as LoginScreen
        participant Prov as AuthProvider
        participant Srv as AuthService
        participant SES as UserSessionService (SharedPrefs)
        participant API as Backend API

        User->>UI: Enter Credentials (Email/Pass)
        UI->>Prov: login(email, password)
        Prov->>Srv: login(email, password)
        Srv->>API: POST /login
        API-->>Srv: 200 OK (JWT Token)
        Srv-->>Prov: Return Token
        Prov->>SES: saveToken(token)
        Prov->>Srv: getProfile()
        Srv->>API: GET /profile (with Token)
        API-->>Srv: 200 OK (User Data)
        Srv-->>Prov: Return UserModel
        Prov-->>UI: Notify Listeners (Authenticated)
        UI->>User: Navigate to HomeScreen
```

---

## 3. Product Loading Sequence Diagram

This diagram shows how product data is fetched and state is managed globally.

```mermaid
sequenceDiagram
    participant UI as HomeScreen
    participant Prov as FurnitureProvider
    participant Srv as FurnitureService
    participant API as Backend API

    UI->>Prov: fetchBestSellingFurniture()
    Prov->>Prov: set isLoading = true
    Prov->>Srv: getBestSelling()
    Srv->>API: GET /furniture/best-selling
    API-->>Srv: 200 OK (JSON List)
    Srv-->>Prov: Return List<FurnitureModel>
    Prov->>Prov: set isLoading = false
    Prov-->>UI: notifyListeners() (Update Grid)
```

---

## 4. Cart & Favorite Management Flow

How temporary states (Cart/Fav) interact with the UI.

```mermaid
sequenceDiagram
    actor User
    participant UI as ProductDetails
    participant Cart as CartProvider
    participant Fav as FavoriteProvider

    User->>UI: Click Favorite Icon
    UI->>Fav: toggleFavorite(furniture)
    Fav-->>UI: notifyListeners() (Fill Heart)

    User->>UI: Click "Add To Cart"
    UI->>Cart: addToCart(furniture)
    Cart-->>UI: notifyListeners() (Show SnackBar)
    
    User->>Cart: Increment Quantity
    Cart-->>UI: Recalculate Subtotal
```

---

## 🛠️ Technical Stack Summary

| Layer | Responsibility |
| :--- | :--- |
| **UI Layer** | Screens and Widgets (Flutter) |
| **Provider Layer** | Global State Management (`AuthProvider`, `CartProvider`, etc.) |
| **Service Layer** | API Communication (`Dio`) and Local Persistence (`SharedPrefs`) |
| **Model Layer** | Data Structures (`UserModel`, `FurnitureModel`, `CartItem`) |
| **DI Layer** | Dependency Injection (`GetIt`) |
