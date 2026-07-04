# Music Recommendation Engine - Project Overview

This project is a high-performance **Music Recommendation Engine** developed in x86 Assembly Language (MASM) using the Irvine32 library. It manages a library of songs and provides personalized recommendations based on user listening habits and genre preferences.

## Project Features
- **User Management**: Create and switch between multiple user profiles.
- **Library Management**: Add new songs with details like genre, year, and duration.
- **Smart Recommendations**: An algorithm that calculates similarity scores between songs based on genre history and recency.
- **Listening Statistics**: Track total songs heard and break down preferences by genre (Rock, Pop, Jazz, etc.).
- **Song Comparison**: Manually compare any two songs to see how similar they are.
- **Custom UI**: A dark-themed (Black background, Yellow text) console interface for a premium feel.

---

## Irvine32 Library Functions (8 used)
The following procedures from the Irvine32 library are utilized for core system operations:

1. **`Clrscr`**: Clears the console window and applies the current background color.
2. **`ReadInt`**: Reads a 32-bit signed integer from the keyboard (used for menu choices and numeric input).
3. **`ReadString`**: Reads a sequence of characters from the keyboard (used for song and user names).
4. **`SetTextColor`**: Changes the foreground and background colors of the console text.
5. **`WaitMsg`**: Displays a "Press any key to continue..." prompt and waits for user input.
6. **`WriteChar`**: Writes a single character to the console.
7. **`WriteInt`**: Displays a 32-bit signed integer in decimal format.
8. **`WriteString`**: Displays a null-terminated string to the console.

---

## Custom Built Procedures (19 used)
The project includes a robust set of custom procedures designed specifically for music data management:

### Core Engine Logic
1. **`recommendPlaylist`**: The main algorithm. It iterates through the library, calculates similarity scores against the user's recent history, and sorts the top 5 matches.
2. **`calculateSimilarity`**: A scoring function that compares two songs across multiple attributes (Genre, Artist, Year, Duration).
3. **`trackUserPreference`**: Automatically updates a user's genre counts and listening history whenever they "listen" to a song.

### User & Data Management
4. **`createOrSwitchUser`**: Handles the logic for creating new user records or logging into existing ones.
5. **`listenToSong`**: Processes the selection of a song, verifies its existence, and triggers preference tracking.
6. **`addSongToLibrary`**: Allows dynamic expansion of the music database by taking user input.
7. **`loadSampleSongs`**: Pre-fills the library with 10 classic tracks at startup so the engine is ready to use immediately.

### Data Helpers
8. **`getSongPtr`**: Calculates the memory offset for a specific song ID.
9. **`getCurrUserPtr`**: Retrieves the memory address of the currently logged-in user.
10. **`getGenreStr`**: A lookup function that maps numeric genre codes to human-readable strings.
11. **`showAllSongs`**: Formats and prints the entire library in a clean table view.
12. **`analyzeListeningPatterns`**: Generates a detailed statistics report for the active user.
13. **`compareTwoSongs`**: A user-facing wrapper for the similarity logic.

### Utility Procedures
14. **`strEqual`**: Custom string comparison logic to detect duplicate songs or artists.
15. **`copyBytes`**: A memory-copying utility for moving data between buffers.
16. **`println`**: Streamlines output by printing a string followed by a newline.
17. **`printNewline`**: Simple utility for formatting console output.
18. **`printSep`**: Prints a visual divider line to organize the UI.
19. **`displayMenu`**: Renders the main navigation menu with the current user status.

---

## Technical Details
- **Memory Management**: Uses structured record layouts (130 bytes per song, 334 bytes per user) for efficient pointer arithmetic.
- **Sorting**: Implements a **Bubble Sort** algorithm to rank recommendation candidates by their calculated score.
- **Color Scheme**: Programmed to use a Black background (0) and Yellow text (14) for high readability.
