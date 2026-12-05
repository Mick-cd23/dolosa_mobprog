# dolosa_mobprog

Lab Activity 1A: File Structuring | Design Pattern
Lab Activity 2A: List Widgets
Lab Activity 3A: Layout Widgets

A Flutter replication of a social media app (newsfeed and notifications) built using `flutter_screenutil` and a widget-based file structure.

## Lab Activity 3: discussion

### Changes (Lab Activity 3A)

- Added `profile_screen.dart` and `custom_button.dart`.
- Renamed `newsfeed_card.dart` to `post_card.dart` (`PostCard`) and `notification_widget.dart` to `custom_info.dart` (`CustomInfo`).

### Enhancements (Lab Activity 3)

1. **Name and images:** The profile name is now **Mickey Joy C. Dolosa** (stored in `constants.dart` as `profileName`). `newsfeed_screen` and `notification_screen` accept an asset image, a network image, or an empty value. Empty values (or images that fail to load) show a fallback image.
2. **Followers and following:** Customized to 1.2K followers and 350 following.
3. **Wall posts:** The Posts tab reuses `PostCard` (the former `newsfeed_card`).
4. **About tab:** Created with `CustomInfo` (works, education, hobbies).
5. **Photos tab:** Created using `GridView.count` (2 columns, mix of asset and network images).

### Demo Video (Lab Activity 3)

<p align="center">
  <img src="screenshots/lab3_demo.gif" alt="Lab 3 demo" width="300">
</p>

### Screenshots (Lab Activity 3)

**Before Enhancement**

| Newsfeed | Notification | Profile |
|---|---|---|
| ![Before Newsfeed](screenshots/lab3_before_newsfeed.png) | ![Before Notification](screenshots/lab3_before_notification.png) | ![Before Profile](screenshots/lab3_before_profile.png) |

**After Enhancement**

| Newsfeed | Notification |
|---|---|
| ![After Newsfeed](screenshots/lab3_after_newsfeed.png) | ![After Notification](screenshots/lab3_after_notification.png) |

| Profile (Posts) | Profile (About) | Profile (Photos) |
|---|---|---|
| ![After Posts](screenshots/lab3_after_profile_posts.png) | ![After About](screenshots/lab3_after_profile_about.png) | ![After Photos](screenshots/lab3_after_profile_photos.png) |

### Laboratory Discussion

**Question:** Discuss how you integrate the widgets to another screen. What are the challenges that you've encountered and how you addressed it.

**How I integrated the widgets into another screen**

The Profile page is a new screen (`ProfileScreen`) that is built almost entirely from reusable widgets. `HomeScreen` already had a `PageView` with a Profile slot, so I replaced the placeholder `Center(child: Text('Profile'))` with `ProfileScreen()` and the bottom navigation bar opens it like the other pages. I also changed the AppBar title for that page to the profile name.

Inside `ProfileScreen`, I reused the widgets from the earlier labs instead of writing new layouts:

- `CustomText` for all the text (name, followers, tab labels).
- `CustomButton` for **Follow** (elevated) and **Message** (outlined). One widget handles both styles through its `buttonType` property.
- `PostCard` (the old `newsfeed_card`) for the wall posts in the Posts tab, so a post looks the same on the newsfeed and on the profile.
- `CustomInfo` (the old `notification_widget`) for the About tab.
- `GridView.count` for the Photos tab.

The layout widgets are combined like this: a `Stack` with a `Positioned` avatar overlaps the cover photo, a `Column` inside a `SingleChildScrollView` holds the whole page, a `Row` holds the followers and buttons, and a `TabBar` switches between Posts, About and Photos.

```dart
PostCard(
  userName: profileName,
  postContent: 'Learning Flutter layout widgets today!',
  date: 'Yesterday at 3:45 PM',
  numOfLikes: 850,
  avatarImage: 'assets/images/profile.jpg',
),
```

**Challenges and how I addressed them**

1. *Renaming the widgets broke the imports and class names.* After renaming the files (`newsfeed_card` to `post_card`, `notification_widget` to `custom_info`), the old class names and imports were still used by the screens. I used `git mv` to keep the history, renamed the classes (`PostCard`, `CustomInfo`) and fixed every import and parameter name (`userName`, `postContent`, `numOfLikes`, `avatarImage`).
2. *The `CustomButton` snippet did not compile.* The snippet reassigns `widget.buttonType`, but the property is `final`. I stored the lowercase value in a local variable (`final type = widget.buttonType.toLowerCase();`) and compared that instead. I also made the `onPressed` type `VoidCallback`.
3. *Handling asset images, network images, and empty values.* `AssetImage` crashes when the path is empty or is a URL. I created the helpers `resolveImage`, `appImage` and `appAvatar` in `constants.dart`. They check if the value is empty, starts with `http`, or is an asset path, and they show a fallback image (`default_avatar.jpg`) when the value is empty or fails to load. Both the newsfeed and notification screens use them.
4. *A `TabBarView` inside a scroll view needs a fixed height.* The snippet used a `SizedBox` of 2000, which leaves a big blank space under short tabs like About. I kept the `DefaultTabController` and `TabBar`, but showed the selected tab's content directly using `DefaultTabController.of(context)` with an `AnimatedBuilder`, so each tab takes only the height it needs and the page scrolls as one.
5. *`GridView` inside a `SingleChildScrollView`.* The grid has unbounded height, which causes an error. I set `shrinkWrap: true` and `physics: NeverScrollableScrollPhysics()` so the page's scroll view handles the scrolling.
6. *Large images.* The cover and profile photos were large, so I resized them (profile 400x400, cover 800 wide) before adding them to `assets/images/`, and used `cacheWidth` to keep the app from crashing like in Lab 2.

---

## Project Structure

```
lib/
├── screens/
│   ├── home_screen.dart
│   ├── newsfeed_screen.dart
│   ├── notification_screen.dart
│   └── profile_screen.dart
├── widgets/
│   ├── custom_button.dart
│   ├── custom_info.dart
│   ├── custom_text.dart
│   └── post_card.dart
├── constants.dart
└── main.dart
```

## Enhancements (Lab Activity 1)

1. **Image widget:** The post image area now uses the `Image.asset` widget instead of a hardcoded `AssetImage`.
2. **Avatar:** The plain person icon was replaced with a `CircleAvatar` for the user profile image (post header and comment box).
3. **Like, Comment and Share buttons:** All three are now widget-based using `TextButton.icon`.

## Screenshots (Lab Activity 1)

### Before Enhancement
The profile image is a plain person icon, the post image is a hardcoded `AssetImage` with square corners, and the Comment button is plain text (not a button widget).

![Before top](screenshots/before_top.png)
![Before bottom](screenshots/before_bottom.png)

### After Enhancement
The profile image is now a `CircleAvatar`, the post image uses a dynamic `Image.asset` with rounded corners, and Like, Comment and Share are all widget-based `TextButton.icon` buttons.

![After top](screenshots/after_top.png)
![After bottom](screenshots/after_bottom.png)

## Lab Activity 1: discussion

**Question:** Discuss how you integrate the Image to the newsfeed_card.dart and make it dynamic whether it has image or not.

**Answer:**

First, I added the image file inside `assets/images/` and registered the folder in `pubspec.yaml` under the `assets:` section so Flutter can load it.

Then, I added two optional (nullable) properties to the `NewsfeedCard` widget:

```dart
final bool? hasImage;
final String? imagePath;
```

Because both are optional, a post can be created with or without an image. In `newsfeed_card.dart`, I created a method that decides what to display:

```dart
Widget _buildPostImage() {
  if (hasImage == true && imagePath != null) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(
        imagePath!,
        width: double.infinity,
        fit: BoxFit.cover,
      ),
    );
  }
  return const SizedBox.shrink();
}
```

If `hasImage` is `true` and an `imagePath` is provided, the card shows the picture using `Image.asset`. If not, it returns `SizedBox.shrink()`, which takes up no space, so the card simply has no image area.

Finally, in `newsfeed_screen.dart`, each post decides if it has an image by passing the values:

```dart
// Post without image
NewsfeedCard(
  userName: 'Steve Rogers',
  postContent: 'I can do this all day! #AvengersAssemble',
  date: '2 hours ago',
  numOfLikes: 10,
),

// Post with image
NewsfeedCard(
  userName: 'Crisanta',
  postContent: 'Meet my rainbow pup! #MyDog',
  date: 'November 23, 2026',
  numOfLikes: 3000,
  hasImage: true,
  imagePath: 'assets/images/mydog.jpg',
),
```

This makes the card reusable: the same `NewsfeedCard` widget can display any image by changing `imagePath`, or no image at all.

---

## Lab Activity 2: discussion

### Enhancements (Lab Activity 2)

1. **Dynamic post:** Every post has its own number of likes, a date, and either a picture, a grey placeholder box, or nothing.
2. **Dynamic AppBar title:** The title changes depending on the selected tab (Buzzly, Notifications, Profile).
3. **More BottomNavigationBarItem:** Added a third item (Profile) with its own page.
4. **App name:** Changed to **Buzzly**, stored in `constants.dart` as `appName`.
5. **Color palette:** Changed to a teal palette (UXITANCE 3) in `constants.dart`.

New files added: `notification_screen.dart` and `notification_widget.dart`.

### Screenshots (Lab Activity 2)

**Before Enhancement**

| Newsfeed | Notification |
|---|---|
| ![Before Newsfeed](screenshots/before_newsfeed.png) | ![Before Notification](screenshots/before_notification.png) |

**After Enhancement**

| Newsfeed | Notification |
|---|---|
| ![After Newsfeed](screenshots/after_newsfeed.png) | ![After Notification](screenshots/after_notification.png) |

### Laboratory Discussion

**Question:** Discuss how you manage to do the posts and the notification efficiently. Also, how you've accomplished the enhancement states the challenges and how you address them.

**How I managed the posts and notifications efficiently**

Instead of writing every post and notification as a separate widget, I stored the data in lists and let Flutter build the screens from them. The 10 posts are kept in a list of maps (name, date, text, likes, avatar, and an optional image). `ListView.builder` loops through that list and passes each item to one reusable `NewsfeedCard`. The 20 notifications work the same way: they are stored in one list (name, post, message, avatar) and displayed with `ListView.separated`, which makes the screen scrollable and adds a divider between items. One reusable `NotificationWidget` renders all of them, so adding or editing an item only means changing the data, not the layout code.

To make the posts dynamic, I added parameters to `NewsfeedCard`:

- `likes`: assigns the number of likes for each post
- `date`: assigns a date to every post
- `image` and `hasPlaceholder`: decide if a post shows a picture, a grey placeholder box, or nothing

```dart
Widget _buildMedia() {
  if (image != null) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Image.asset(image!, width: double.infinity, fit: BoxFit.cover),
    );
  }
  if (hasPlaceholder) {
    return Container(height: 180, color: Colors.grey.shade200);
  }
  return const SizedBox.shrink();
}
```

Note: in this lab I reorganized `NewsfeedCard`, so the parameter names changed from Lab 1 (`userName`, `postContent`, `numOfLikes`, `hasImage`, `imagePath` became `name`, `text`, `likes`, `image`, `hasPlaceholder`). The idea of showing or hiding the image is the same as in Lab 1.

**How I accomplished the enhancements**

1. *Dynamic post:* added the `likes`, `date`, `image`, and `hasPlaceholder` parameters described above.
2. *Dynamic AppBar title:* created a `_titles` list in `home_screen.dart` and used `_titles[_selectedIndex]` as the AppBar text, so it changes when the tab changes.
3. *More BottomNavigationBarItem:* added a Profile item and a matching page in the `PageView`, so the number of pages equals the number of nav items.
4. *App name:* saved the name in `constants.dart` (`appName`) and used it in `main.dart` and the AppBar, so it only needs to be changed in one place.
5. *Color palette:* replaced the color constants in `constants.dart` and set the theme in `main.dart` with `colorSchemeSeed: fbPrimary`.

**Challenges and how I addressed them**

1. *The bell icon showed a blank or old screen.* The `PageView` had only one page but the bottom bar had more items. I added `NotificationScreen()` and a Profile page so the pages match the nav items, and I used a full restart instead of a hot reload.
2. *Chrome crashed ("Aw, Snap!").* My original images were too large (some over 10 MB). I resized and compressed them to about 5 KB for avatars and under 60 KB for posts, and used `cacheWidth` in `Image.asset`. I also ran the app on a different device.
3. *Notifications looked repetitive.* My first version used auto-generated entries ("User 5", "User 6") that all looked the same. I replaced them with a complete list of 20 entries with real names, messages, and different avatars.
4. *Changes did not show up.* New assets and some list changes need a full restart (Shift + F5, then F5) instead of a hot reload.
