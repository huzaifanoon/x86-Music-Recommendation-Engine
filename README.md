# x86 Music Recommendation Engine

A high-performance console-based music player tracker and personalized recommendation system built in **x86 Assembly Language (MASM)** using the **Irvine32** library. 

This engine allows users to register profiles, catalog songs, simulate listening, track listening histories/analytics, and receive real-time, content-based recommendation playlists using a custom similarity scoring algorithm.

---

## 📋 Features

- **User Profile Management**: Support for creating, switching, and tracking up to 5 custom user profiles.
- **Music Database (Library)**: Dynamically registers songs containing metadata such as Title, Artist, Genre, Duration, and Release Year. Prepopulated with 10 classic tracks at startup.
- **Smart Content-Based Recommendation Algorithm**: Evaluates unseen songs against user preferences and recent listening logs, adding a specialized favorite-genre bias.
- **Sorting Engine**: Sorts recommendations in descending order of similarity score using a bubble sort implemented at the assembly register level.
- **Interactive Console UI**: User-friendly, custom styled dark theme terminal (Black background, Yellow text).

---

## 🛠️ System Architecture & Workflow

The system operates as a stateful console menu loop. It continuously updates the logged-in user profile, logs song listens, recalculates genre percentages, and updates recommendation ranks.

### Overall System Flow

```mermaid
flowchart TD
    Start([Start Program]) --> LoadSample[Load Sample Songs & Clear Buffers]
    LoadSample --> MainMenu{User Menu}
    
    MainMenu --> |1| AddSong[Add Song to Library]
    MainMenu --> |2| ShowSongs[Show All Songs]
    MainMenu --> |3| SwitchUser[Create / Switch User]
    MainMenu --> |4| ListenSong[Listen to a Song]
    MainMenu --> |5| GetRecs[Get Playlist Recommendations]
    MainMenu --> |6| ShowStats[Analyze Listening Patterns]
    MainMenu --> |7| CompareSongs[Compare Two Songs]
    MainMenu --> |8| Exit[Exit Program]
    
    AddSong --> MainMenu
    ShowSongs --> MainMenu
    SwitchUser --> MainMenu
    
    ListenSong --> UpdateHistory[Update User Listening History & Favorite Genre]
    UpdateHistory --> MainMenu
    
    GetRecs --> RecommendationEngine[Calculate Similarity Scores & Sort Playlist]
    RecommendationEngine --> MainMenu
    
    ShowStats --> MainMenu
    CompareSongs --> MainMenu
    Exit --> End([Goodbye])
```

---

## 🧠 Smart Recommendation Engine Logic

The core of the recommendation system resides in the `recommendPlaylist` and `calculateSimilarity` procedures. When a user requests recommendations, the system processes candidate songs as follows:

```mermaid
flowchart TD
    StartRec([Request Recommendations]) --> UserCheck{Has User Listened to Songs?}
    UserCheck -->|No| Reject[Display 'Not enough data'] --> EndRec([Return])
    UserCheck -->|Yes| ClearBuf[Clear Recommendation Buffer]
    
    ClearBuf --> IterSongs[Iterate through Songs in Library]
    IterSongs --> HeardCheck{Has User Heard this Song?}
    
    HeardCheck -->|Yes| NextSong[Advance to Next Song]
    HeardCheck -->|No| CompareRecents[Sum similarity with up to last 10 listened songs]
    
    CompareRecents --> CalcSim[calculateSimilarity Procedure]
    CalcSim --> AddFavBonus{Is it user's Favorite Genre?}
    
    AddFavBonus -->|Yes| Add50[Add 50 Bonus Points] --> PushBuffer["Push [Song ID, Total Score] to Buffer"]
    AddFavBonus -->|No| PushBuffer
    
    PushBuffer --> DoneAll{Checked all songs?}
    DoneAll -->|No| NextSong
    DoneAll -->|Yes| SortRecs[Sort Buffer by Score DESC using Bubble Sort]
    
    SortRecs --> PrintTop[Output Top 5 Matches to User]
    PrintTop --> EndRec
```

### Similarity Scoring Formula (Max Score = 100)

Similarity scores are computed out of a baseline of 100 points for any two songs ($S_1$, $S_2$):

| Attribute | Criteria | Points Awarded |
| :--- | :--- | :--- |
| **Genre** | $S_1\text{.genre} == S_2\text{.genre}$ | **+30 points** |
| **Artist** | $S_1\text{.artist} == S_2\text{.artist}$ (String match) | **+20 points** |
| **Release Year** | $|S_1\text{.year} - S_2\text{.year}| \le 2$ years <br> $|S_1\text{.year} - S_2\text{.year}| \le 5$ years <br> $|S_1\text{.year} - S_2\text{.year}| \le 10$ years <br> $|S_1\text{.year} - S_2\text{.year}| \le 20$ years | **+20 points** <br> **+15 points** <br> **+10 points** <br> **+5 points** |
| **Duration** | $|S_1\text{.duration} - S_2\text{.duration}| \le 30$s <br> $|S_1\text{.duration} - S_2\text{.duration}| \le 60$s <br> $|S_1\text{.duration} - S_2\text{.duration}| \le 120$s | **+15 points** <br> **+10 points** <br> **+5 points** |
| **Default Rating** | $|S_1\text{.rating} - S_2\text{.rating}| == 0$ <br> $|S_1\text{.rating} - S_2\text{.rating}| \le 1$ <br> $|S_1\text{.rating} - S_2\text{.rating}| \le 2$ | **+15 points** <br> **+10 points** <br> **+5 points** |

---

## 💾 Memory Layout & Data Structures

Because the engine is written in assembly, memory is managed via structured record layouts with manual offset calculations.

### 1. Song Struct Layout (130 Bytes per Record)
```
+------------------+------------------+-------------------+----------------+------------------+---------------+-----------------+------------------+
| ID (dd)          | Title (db)       | Artist (db)       | Genre ID (dd)  | Duration (dd)    | Year (dd)     | Rating (dd)     | Play Count (dd)  |
| Offset 0         | Offset 4         | Offset 34         | Offset 59      | Offset 63        | Offset 67     | Offset 71       | Offset 75        |
| 4 Bytes (int)    | 30 Bytes (str)   | 25 Bytes (str)    | 4 Bytes (int)  | 4 Bytes (seconds)| 4 Bytes (int) | 4 Bytes (int)   | 4 Bytes (int)    |
+------------------+------------------+-------------------+----------------+------------------+---------------+-----------------+------------------+
```

### 2. User Struct Layout (334 Bytes per Record)
```
+------------------+------------------+------------------------------------+---------------------------------------+-----------------------------+-------------------+-----------------+------------------+--------------------+
| ID (dd)          | Username (db)    | Genre Listening Counters (7 x dd)  | Complete Listening History (50 x dd)  | Recent History (10 x dd)    | Target Rating(dd) | Fav Genre (dd)  | Hist Count (dd)  | Recent Count (dd)  |
| Offset 0         | Offset 4         | Offset 28                          | Offset 56                             | Offset 256                  | Offset 296        | Offset 300      | Offset 304       | Offset 308         |
| 4 Bytes (int)    | 24 Bytes (str)   | 28 Bytes (7 integers)              | 200 Bytes (50 song IDs)               | 40 Bytes (10 song IDs)      | 4 Bytes           | 4 Bytes (int)   | 4 Bytes (int)    | 4 Bytes (int)      |
+------------------+------------------+------------------------------------+---------------------------------------+-----------------------------+-------------------+-----------------+------------------+--------------------+
```

---

## 📁 Repository Directory Structure

```
├── .gitignore                  # Git ignore rules for build files, reports and caches
├── MusicEngine.slnx            # Visual Studio Solution metadata file
├── MusicEngine.vcxproj         # VC++ Build Project Configuration for MASM
├── MusicEngine.vcxproj.filters # Visual Studio IDE folder/filter mappings
├── music.asm                   # The primary x86 Assembly MASM source code
└── README.md                   # System description, architecture and manuals
```

---

## 🚀 Setting Up & Compilation in Visual Studio

Follow these steps to compile and run this project inside Microsoft Visual Studio:

### 1. Prerequisites
- **Visual Studio** (Community/Professional/Enterprise).
- **Irvine32 Link Library**: Ensure you have downloaded the Irvine32 library containing `Irvine32.lib`, `Irvine32.inc`, and `SmallWin.inc`. (Default install path is usually `C:\Irvine`).

### 2. Project Configuration
1. Open Visual Studio.
2. Go to **File** -> **Open** -> **Project/Solution** and select [MusicEngine.slnx](file:///f:/6th%20sem/coal/lab/MusicEngine/MusicEngine.slnx) (or `MusicEngine.vcxproj`).
3. Right-click the Project in the Solution Explorer, select **Build Dependencies** -> **Build Customizations...**, check the box for **masm** (.targets, .props), and click OK.
4. Ensure [music.asm](file:///f:/6th%20sem/coal/lab/MusicEngine/music.asm) is included in your source files:
   - If not, right-click Project -> **Add** -> **Existing Item...** -> select `music.asm`.
   - Right-click `music.asm` -> **Properties** -> ensure **Item Type** is set to **Microsoft Macro Assembler**.
5. Set up Irvine32 Library Paths:
   - Right-click Project -> **Properties**.
   - Navigate to **Configuration Properties** -> **Linker** -> **General**. In **Additional Library Directories**, add `C:\Irvine` (or your Irvine install path).
   - Navigate to **Configuration Properties** -> **Linker** -> **Input**. In **Additional Dependencies**, add `Irvine32.lib;` to the list.
   - Navigate to **Configuration Properties** -> **Microsoft Macro Assembler** -> **General**. In **Include Paths**, add `C:\Irvine` (or your Irvine install path).
6. Set the Solution Configuration platform to **x86** (Irvine32 library does not support x64 execution).

### 3. Build & Run
- Press `Ctrl + F5` or click **Debug -> Start Without Debugging** to compile and run the application.
