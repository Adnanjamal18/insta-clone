# Instagram Feed Clone

A "Pixel-Perfect" replication of the current Instagram Home Feed, built as a Flutter UI/UX challenge to demonstrate an obsessive eye for detail, clean architectural patterns, and the ability to handle complex touch interactions (gestures).

## Project Overview

The objective of this project was to replicate the Instagram Home Feed exactly, including the top bar (Logo, Notifications, Messages), the Stories tray, and the post feed, with a focus on high fidelity and performance and adaptiveness used media queries.

## Key Features & Technical Decisions

### 1. Clean Architecture & Organization
The project follows a decoupled architecture pattern separated into `models`, `providers`, `services`, and `widgets` to ensure maintainability and testability.
- **`models/`**: Strongly-typed `User` and `Post` data structures.
- **`services/`**: Contains `PostRepository` to simulate a backend API. It injects a 1.5-second artificial latency to validate asynchronous loading and shimmer states.
- **`providers/`**: Leverages the `provider` package (`FeedProvider`) for clean state management, keeping the UI entirely reactive. Tapping 'Like' or 'Save' instantly updates local state without rebuilding the entire list.
- **`widgets/`**: Highly reusable and compartmentalized components (`PostCard`, `PostMedia`, `StoriesTray`).

### 2. Advanced Touch Interactions
- **Carousel Support**: Posts with multiple images are handled using a `PageView` nested in the `PostMedia` widget. It accurately mimics Instagram's synchronized dot indicator and dynamic `{current}/{total}` badge overlay.
- **Pinch-to-Zoom**: Utilizing Flutter's `InteractiveViewer` constrained to a `Matrix4` logic, users can double-tap or pinch to scale images. On gesture release, it seamlessly animates back to `Matrix4.identity()`, exactly like the live app.
- **Mock Actions**: Graceful handling of unimplemented actions (Share, Comment) via custom `SnackBar` components.

### 3. Performance & Optimization
- **Pagination (Infinite Scroll)**: The main `CustomScrollView` listens to a `ScrollController`. When the user is near the bottom of the visible feed, a flag triggers asynchronous lazy-loading of the next page of mock posts without jank.
- **Image Caching**: All high-quality mock images are rendered via `cached_network_image`. This ensures smooth scrolling without repetitive network hits by leveraging local disk caching.
- **Shimmer Skeletons**: Rather than basic spinners, a polished `ShimmerPostCard` acts as a placeholder during network latency, dramatically improving perceived fast loading times.

### 4. Responsiveness
- **Device-Agnostic Layout**: Built a custom `ResponsiveHelper` utility class driving `MediaQuery` constraints. 
- **Proportional Scaling**: Applied relative sizing rules across fonts, margins, paddings, and critical UI hierarchies (`StoriesTray`, `PostCard`, `PostActions`). The feed maintains structural harmony without stretching awkwardly on tablets or cramping on small phones.

## How to Run

Ensure you have Flutter installed (SDK version ^3.7.2).
flutter pub get
flutter run

*Note: This project strictly runs on mock data provided by the repository service layer, so no external API keys or robust backends are needed to build and run the clone locally.*
