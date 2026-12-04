# cruz_mobprog

Laboratory Activity 2A: List Widgets
Name: Jonjuan Cruz  |  Section: INF243

Builds on Lab 1A. The app is a Facebook-style social media app with a
newsfeed and Notifications tabs. The posts and names are
funny, made-up Filipino characters. The point is list widgets, not the feed
itself.

## Project structure

```
cruz_mobprog/
|-- assets/
|   |-- images/        (10 avatar_*.png profile pictures, post_sunset.png, post_rain.png, post_food.png)
|   |-- lib/
|   |-- screens/
|   |   |-- home_screen.dart           (dynamic app bar + bottom navigation, 2 items)
|   |   |-- newsfeed_screen.dart       (Post model + composer, stories, 10 posts)
|   |   |-- notification_screen.dart   (list of 20 notifications)
|   |-- widgets/
|   |   |-- custom_text.dart           (reusable text, DRY)
|   |   |-- app_logo.dart              (app bar title on Home)
|   |   |-- profile_avatar.dart        (picture, or colored initials)
|   |   |-- composer.dart              (the "Ano'ng iniisip mo?" box)
|   |   |-- stories_row.dart           (horizontal story cards)
|   |   |-- newsfeed_card.dart         (one post)
|   |   |-- notification.dart          (one notification row)
|   |-- constants.dart                 (app name + color palette)
|   |-- main.dart                      (ScreenUtilInit 360x690)
|-- pubspec.yaml
|-- README.md
```

## Run it

```
flutter pub get
flutter run
```

## Dynamic app bar title

The app is named **facecard**. The app bar title changes with the selected
`BottomNavigationBar` item: Home shows "facecard", and Notifications shows its
own name.

## Enhancements

1. **Dynamic post** - `Post` holds `likes`, `comments`, `shares`, a `date`,
   and an optional `imageAsset`. The card reads all of them, so no value is
   hard-coded. The photo shows only when `imageAsset` is not null.
2. **Facebook layout** - app name and round search / messenger buttons on top, the
   bottom navigation bar with filled blue icons for the selected tab and a red
   badge on Notifications, a "what's on your mind" box, stories, and edge to
   edge white post cards on a light grey feed.
3. **Bottom navigation items** - Home and Notifications. Each one is its own
   screen, and the feed keeps its likes when you switch items.
4. **Notifications** - unread rows have a light blue background and a blue dot,
   and each avatar has a like / comment / share badge, split into "Bago" and
   "Mas Maaga".
5. **Color palette** - `AppColors` in `constants.dart` uses the Facebook blue
   (#1877F2) and greys. The names did not change from Lab 1A.

## Profile pictures

Every author has a profile picture, and so do I (`avatar_me.png`).
`AppAvatars.byName` in `constants.dart` maps a name to its image, and
`ProfileAvatar` looks it up. Posts, stories, the composer and notifications
all use the same widget, so a picture is set in one place only.

## Lab Activity 2: discussion

**How I made the posts and notifications in an easy way**

I used a list of data and one widget for each item. For the newsfeed, I made a
`Post` class. It keeps the name, date, text, likes, comments, shares, and image
of one post. I put 10 posts in a list, and `ListView.builder` makes one
`NewsFeedCard` for each post. The notifications work the same way. I made a
`NotificationData` class and a list of 20 notifications. `ListView.builder`
makes one `Notification` row for each item.

This is easy and fast. If I want one more post or notification, I only add one
line of data. I do not write new widget code. The list can also scroll, and it
only builds the items that are on the screen.

**How I did the five enhancements**

1. **Dynamic post:** Each post has its own likes, comments, shares, and date.
   The image shows only when the post has one.
2. **Dynamic app bar title:** The title changes when I tap a tab. Home shows
   "facecard" and Notifications shows "Notifications".
3. **Bottom navigation:** The bar has Home and Notifications. Each one opens
   its own screen.
4. **App name:** I changed the app name to "facecard". It is in
   `constants.dart`, so I can change it in one place.
5. **Color palette:** I changed the colors in `constants.dart`. I kept the
   same color names, so the other files did not need changes.

**Challenges and how I fixed them**

- **Two classes with the same name:** Flutter already has a class called
  `Notification`. I imported my file with a short name (`as notif`).
- **Text was too big:** `CustomText` already makes the text size fit the
  screen, so I used plain numbers like 20, 13, and 12.
- **Long text went outside the screen:** I used `Expanded` so the text goes to
  the next line.
- **Likes went back to zero when I changed tabs:** I used `IndexedStack` and
  `AutomaticKeepAliveClientMixin` so the newsfeed keeps its data.
- **Profile pictures:** I made one list of names and pictures in
  `constants.dart`. `ProfileAvatar` uses this list, so every post, story, and
  notification shows the correct picture.
- **Composer and stories in the same list:** I checked the index number. Index
  0 is the composer, index 1 is the stories, and the rest are posts.
