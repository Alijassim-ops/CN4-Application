# CN4 Application – Project Introduction
#Ali Jasim Musa
#Dep : Computer Networks
# St : Four - Morning
#Date: 2026/12/23


My project is about developing an application for fourth-year students. The main goal of this application is to solve the problem of communication and sharing lectures, files, and assignments between students.

In the past, we depended mostly on Telegram. We had different groups for each subject, where lecturers and students shared lecture files and other materials. We also had a special group for assignments, notes, and important announcements related to our subjects.

After Telegram was stopped in Iraq, we faced some difficulties when we tried to move to WhatsApp. It became harder to organize files and information between students. Because of this problem, I got the idea to develop a special application for fourth-year students to collect everything in one place.

#1 How the Application Works

When a student opens the application, he can enter directly without creating an account. This is because the application is designed only for fourth-year students.

After entering the application, the home page shows six sections. Five sections are for the study subjects, and the sixth section is for assignments (Tasks).

At the top of the application, there is a button for Representative Login.

#2 Representative Permissions

I created a login system using Firebase Authentication. It contains the email and password of the class representative.

After the representative logs in successfully, he gets administrative permissions. These permissions allow him to add lectures, announcements, and assignments. He can also edit and delete the published posts.

The text information, such as the title, description, and file link, is stored in Cloud Firestore using Firebase.

#3 How Files Are Stored

I faced a problem with storing PDF files directly in Firebase, so I decided to use Google Drive to store the files.

After uploading the files to Google Drive, I save the sharing link inside Cloud Firestore.

When a student clicks on the file link, the application opens the file using a Flutter package called URL Launcher.

#5 Using Artificial Intelligence

I also used Artificial Intelligence (AI) to help me during some development stages, especially for understanding programming errors and improving some parts of the code.
The AI contribution was approximately 20 to 30 percent. I was responsible for following the development process, understanding the code, and implementing the other parts of the project.


#6 Current Application Status and Notes

Currently, the application works in displaying the subjects, representative login, adding posts, and saving data in Cloud Firestore.

However, there is one issue related to opening Google Drive files using the Android Emulator.

To open some Google Drive files directly through the emulator, I may need to add a Google account to the emulator. But currently, I prefer not to add my personal Google account for privacy reasons.

Because of this, the Google Drive opening feature still needs more testing, either on the emulator or on a real Android device.

Also, to allow all students to access the lecture files, I need to change the sharing permission of each file in Google Drive to:

**Anyone with the link – Viewer**

This means that anyone who has the file link can open and view it without requesting permission from the owner.

The application data is stored in Cloud Firestore. Students can read the published information, while adding, editing, and deleting posts are permissions reserved for the representative after login.