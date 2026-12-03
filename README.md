Laboratory Discussion

Guide Question

Discuss how you manage to do the posts and the notification efficiently. Also, how you've accomplished the enhancement states the challenges and how you address them.

I managed the posts and notifications efficiently by using reusable widgets and Flutter's ListView widgets. For the newsfeed, I created a reusable `NewsfeedCard` widget so I could display different posts without writing the same layout repeatedly. I used a list of post data to show 10 posts with different usernames, dates, descriptions, like counts, and image placeholders. I also added a comment field to make the newsfeed interface more complete.

For the Notifications screen, I created a separate `Notification` widget and used it to display 20 notifications through `ListView.separated`. This helped keep the notification layout consistent while making the list scrollable. Separating the screens and widgets into different files also made the project easier to organize and maintain.

I accomplished the enhancements by adding the Notifications and Profile tabs to the bottom navigation, making the AppBar title change depending on the selected tab, customizing the app's color palette, and giving the application its own name, **Fishbook**.

One of the challenges I encountered was organizing the project files and fixing errors caused by incorrect file placement and missing widget references. I addressed these by placing the files in their proper folders, checking the imports and class names, and running Flutter analysis to identify remaining issues. I also tested the application in Chrome to make sure the screens and navigation displayed properly.

Through this activity, I learned how to use Flutter list widgets, reusable components, and navigation to create a more organized and functional application. I also understood the importance of testing and properly organizing code when developing a Flutter project.
