# adres_mobprog

## Laboratory Activity 2A: List Widgets

This Flutter application implements a social media-style home screen and notification screen using reusable widgets and dynamic lists.

### Implemented enhancements

- Added 10 feed posts generated with `ListView.builder`.
- Added 20 notifications in `NotificationScreen` using the reusable `NotificationItem` widget.
- Each post has a name, avatar, date, like count, content, and optional image placeholder.
- Added dynamic AppBar titles that change for Home, Notifications, Messages, and Profile.
- Expanded the bottom navigation from two items to four items.
- Changed the application name to **Cyrus Connect**.
- Updated the color palette in `constants.dart`.

### Laboratory discussion

I managed the posts and notifications efficiently by storing each item in a Dart list and rendering it through `ListView.builder`. This builds visible list entries on demand, avoids manually repeating 10 or 20 widgets, and makes the UI easier to maintain. Reusable widgets such as `NewsFeedCard` and `NotificationItem` keep the layout consistent while accepting parameters for names, descriptions, dates, likes, avatars, and optional images.

The most important enhancement was the dynamic post model. I represented image support with `hasImage` and `imagePath`, allowing a post to include a placeholder or no image. Dates and values are passed as separate properties instead of hardcoding one layout. The challenge was keeping the existing layout compatible while adding ten varied entries; I solved this by giving image and count values sensible defaults in `NewsFeedCard`.

The dynamic AppBar title was handled by maintaining the selected bottom-navigation index and referencing a title list from the current index. The PageView and navigation callback keep the selected page and AppBar synchronized. Adding more navigation destinations required coordinating four list entries with four PageView children. I also handled PageView swiping and bottom-navigation taps through separate callbacks.

The palette was centralized in `constants.dart`, so changing primary, secondary, dark, light, and text colors updates related widgets consistently. The main challenge was preserving readable contrast; I used a purple palette with a light background and dark text for cards and labels.
