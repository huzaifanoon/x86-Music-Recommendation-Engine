INCLUDE Irvine32.inc
SONG_SIZE       EQU 130
USER_SIZE       EQU 334
MAX_SONGS       EQU 30
MAX_USERS       EQU 5
GENRE_COUNT     EQU 7
GENRE_ROCK      EQU 1
GENRE_POP       EQU 2
GENRE_JAZZ      EQU 3
GENRE_CLASS     EQU 4
GENRE_RNB       EQU 5
GENRE_HIPHOP    EQU 6
GENRE_ELEC      EQU 7
.data
songs_library   db (MAX_SONGS * SONG_SIZE) dup(0)
song_count      dd 0
users_array     db (MAX_USERS * USER_SIZE) dup(0)
user_count      dd 0
current_user    dd 0
rec_buffer      dd 20 dup(0)
rec_count       dd 0
temp_name       db 32 dup(0)
temp_artist     db 27 dup(0)
line_sep        db "---------------------------------------------", 13, 10, 0
newln           db 13, 10, 0
msg_title       db "===== MUSIC RECOMMENDATION ENGINE =====", 13, 10, 0
msg_menu        db "1. Add Song to Library", 13, 10
                db "2. Show All Songs", 13, 10
                db "3. Create / Switch User", 13, 10
                db "4. Listen to a Song", 13, 10
                db "5. Get Recommendations", 13, 10
                db "6. Analyze Listening Patterns", 13, 10
                db "7. Compare Two Songs", 13, 10
                db "8. Exit", 13, 10, 0
msg_choice      db "Enter choice: ", 0
msg_add_name    db "Song Name: ", 0
msg_add_artist  db "Artist Name: ", 0
msg_add_genre   db "Genre (1:Rock 2:Pop 3:Jazz 4:Classical 5:R&B 6:Hip-Hop 7:Elec): ", 0
msg_add_dur     db "Duration (60-600s): ", 0
msg_add_year    db "Year (1960-2026): ", 0
msg_added_ok    db "Song added! ID: ", 0
msg_lib_full    db "Library is full!", 0
msg_lib_empty   db "No songs in library.", 0
msg_dup_song    db "Song already exists!", 0
msg_bad_genre   db "Invalid genre choice.", 0
msg_bad_dur     db "Invalid duration.", 0
msg_bad_year    db "Invalid year.", 0
msg_badid       db "Invalid ID.", 0
msg_show_hdr    db "ID  Song Name                      Artist                  Genre  Year  Dur", 13, 10, 0
msg_show_hdr2   db "---  ------------------------------  -----------------------  -----  ----  ---", 13, 10, 0
msg_user_hdr    db "--- Users ---", 0
msg_user_create db "Enter username: ", 0
msg_user_max    db "Max users reached!", 0
msg_user_ok     db "Welcome: ", 0
msg_user_sel    db "Enter User ID: ", 0
msg_user_sw_ok  db "Switched to user: ", 0
msg_no_user     db "No user logged in!", 0
msg_listen_id   db "Enter Song ID: ", 0
msg_listen_ok   db "Now playing: ", 0
msg_pref_upd    db "Preferences updated!", 0
msg_rec_hdr     db "--- Your Recommendations ---", 13, 10, 0
msg_rec_none    db "Not enough data.", 0
msg_score       db "  Score: ", 0
msg_stats_hdr   db "--- Your Listening Stats ---", 13, 10, 0
msg_stats_tot   db "Total songs: ", 0
msg_stats_fav   db "Favorite Genre: ", 0
msg_stats_labels db "  Rock:      ", 0, "  Pop:       ", 0, "  Jazz:      ", 0, "  Classical: ", 0, "  R&B:       ", 0, "  Hip-Hop:   ", 0, "  Electronic:", 0
msg_cmp_hdr     db "--- Comparison ---", 13, 10, 0
msg_cmp_s1      db "First ID: ", 0
msg_cmp_s2      db "Second ID: ", 0
msg_sim_score   db "Similarity: ", 0
msg_sim_100     db " / 100", 0
msg_excellent   db "Excellent Match!", 0
msg_good        db "Good Match", 0
msg_fair        db "Fair Match", 0
msg_poor        db "Poor Match", 0
msg_exit        db "Goodbye!", 13, 10, 0
msg_return      db "Press any key to return...", 0
str_genres      db "Rock      ", 0, "Pop       ", 0, "Jazz      ", 0, "Classical ", 0, "R&B       ", 0, "Hip-Hop   ", 0, "Electronic", 0
str_logged_in   db " is logged in", 0
str_no_login    db "[No user logged in]", 0
prompt_create_or_switch db "1=Create  2=Switch: ", 0
str_secs        db " sec", 0
SONG_SIZE_helper dd SONG_SIZE
sample_songs db "Sayonee                      ", 0, "Junoon                  ", 0, 1, 0, 0, 0, 126, 1, 0, 0, 191, 7, 0, 0
db "Dil Dil Pakistan             ", 0, "Vital Signs             ", 0, 2, 0, 0, 0, 221, 0, 0, 0, 191, 7, 0, 0
db "Take Five (Sachal)           ", 0, "Sachal Orchestra        ", 0, 3, 0, 0, 0, 68, 1, 0, 0, 215, 7, 0, 0
db "Dum Mast Qalandar            ", 0, "Nusrat Fateh Ali Khan   ", 0, 4, 0, 0, 0, 148, 1, 0, 0, 186, 7, 0, 0
db "Jhok Ranjhan                 ", 0, "Mekaal Hasan Band       ", 0, 5, 0, 0, 0, 65, 1, 0, 0, 210, 7, 0, 0
db "Gumaan                       ", 0, "Young Stunners          ", 0, 6, 0, 0, 0, 70, 1, 0, 0, 225, 7, 0, 0
db "Aag                          ", 0, "Talal Qureshi           ", 0, 7, 0, 0, 0, 200, 0, 0, 0, 227, 7, 0, 0
db "Tum Hi Ho                    ", 0, "Arijit Singh            ", 0, 2, 0, 0, 0, 6, 1, 0, 0, 221, 7, 0, 0
db "Tajdar-e-Haram               ", 0, "Atif Aslam              ", 0, 4, 0, 0, 0, 244, 1, 0, 0, 223, 7, 0, 0
db "Kun Faya Kun                 ", 0, "A.R. Rahman             ", 0, 4, 0, 0, 0, 217, 1, 0, 0, 219, 7, 0, 0
dot_space       db ". ", 0
spaces3         db "   ", 0
.code
printNewline PROC
    push eax
    mov al, 0Ah
    call WriteChar
    pop eax
    ret
printNewline ENDP
printSep PROC
    push edx
    mov edx, OFFSET line_sep
    call WriteString
    call printNewline
    pop edx
    ret
printSep ENDP
println PROC
    call WriteString
    call printNewline
    ret
println ENDP
copyBytes PROC
    push eax
    push esi
    push edi
    push ecx
copy_loop:
    cmp ecx, 0
    je copy_done
    mov al, [esi]
    mov [edi], al
    inc esi
    inc edi
    dec ecx
    jmp copy_loop
copy_done:
    pop ecx
    pop edi
    pop esi
    pop eax
    ret
copyBytes ENDP
strEqual PROC
    push eax
    push esi
    push edi
str_cmp_loop:
    mov al, [esi]
    cmp al, [edi]
    jne str_not_eq
    cmp al, 0
    je str_eq
    inc esi
    inc edi
    jmp str_cmp_loop
str_eq:
    pop edi
    pop esi
    pop eax
    mov eax, 1
    ret
str_not_eq:
    pop edi
    pop esi
    pop eax
    mov eax, 0
    ret
strEqual ENDP
getSongPtr PROC
    push ebx
    cmp eax, 0
    jle bad_song_ptr
    mov ebx, song_count
    cmp eax, ebx
    jg bad_song_ptr
    dec eax
    mov ebx, SONG_SIZE
    mul ebx
    add eax, OFFSET songs_library
    mov esi, eax
    pop ebx
    ret
bad_song_ptr:
    mov esi, 0
    pop ebx
    ret
getSongPtr ENDP
getCurrUserPtr PROC
    push eax
    push ebx
    mov eax, current_user
    cmp eax, 0
    je no_curr_user
    dec eax
    mov ebx, USER_SIZE
    mul ebx
    add eax, OFFSET users_array
    mov esi, eax
    pop ebx
    pop eax
    ret
no_curr_user:
    mov esi, 0
    pop ebx
    pop eax
    ret
getCurrUserPtr ENDP
getGenreStr PROC
    push eax
    push ebx
    dec eax
    mov ebx, 11
    mul ebx
    add eax, OFFSET str_genres
    mov edx, eax
    pop ebx
    pop eax
    ret
getGenreStr ENDP
loadPreSong PROC
    push eax
    push esi
    push edi
    push ecx
    push edx
    push ebx
    mov eax, song_count
    inc eax
    push eax
    dec eax
    mov eax, SONG_SIZE
    mov eax, song_count
    mov ecx, SONG_SIZE
    mul ecx
    add eax, OFFSET songs_library
    mov edi, eax
    pop ecx
    mov [edi], ecx
    add edi, 4
    pop ebx
    pop edx
    pop ecx
    pop edi
    pop esi
    pop eax
    ret
loadPreSong ENDP
loadSampleSongs PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    push edi
    mov ecx, 10
    mov esi, OFFSET sample_songs
load_loop:
    push ecx
    mov eax, song_count
    mov ebx, SONG_SIZE
    mul ebx
    add eax, OFFSET songs_library
    mov edi, eax
    mov eax, song_count
    inc eax
    mov [edi], eax
    add edi, 4
    mov ecx, 30
    call copyBytes
    add edi, 30
    add esi, 30
    mov ecx, 25
    call copyBytes
    add edi, 25
    add esi, 25
    mov eax, [esi]
    mov [edi], eax
    add edi, 4
    add esi, 4
    mov eax, [esi]
    mov [edi], eax
    add edi, 4
    add esi, 4
    mov eax, [esi]
    mov [edi], eax
    add edi, 4
    add esi, 4
    mov dword ptr [edi], 4
    add edi, 4
    mov dword ptr [edi], 0
    inc song_count
    pop ecx
    loop load_loop
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
loadSampleSongs ENDP
addSongToLibrary PROC
    push ebx
    push ecx
    push edx
    push esi
    push edi
    mov eax, song_count
    cmp eax, MAX_SONGS
    jl asl_can_add
    mov edx, OFFSET msg_lib_full
    call println
    mov eax, 0
    jmp asl_done
asl_can_add:
    call printSep
    mov edx, OFFSET msg_add_name
    call WriteString
    mov edx, OFFSET temp_name
    mov ecx, 30
    call ReadString
    cmp ecx, 0
    jne asl_name_ok
    mov eax, 0
    jmp asl_done
asl_name_ok:
    mov edx, OFFSET msg_add_artist
    call WriteString
    mov edx, OFFSET temp_artist
    mov ecx, 25
    call ReadString
    cmp ecx, 0
    jne asl_artist_ok
    mov eax, 0
    jmp asl_done
asl_artist_ok:
    mov ecx, 0
asl_dup_loop:
    mov eax, song_count
    cmp ecx, eax
    jge asl_no_dup
    push ecx
    mov eax, ecx
    mov ebx, SONG_SIZE
    mul ebx
    add eax, OFFSET songs_library
    mov esi, eax
    add esi, 4
    mov edi, OFFSET temp_name
    push esi
    push edi
    call strEqual
    pop edi
    pop esi
    cmp eax, 0
    je asl_next_dup
    add esi, 30
    mov edi, OFFSET temp_artist
    push esi
    push edi
    call strEqual
    pop edi
    pop esi
    cmp eax, 0
    je asl_next_dup
    mov edx, OFFSET msg_dup_song
    call println
    pop ecx
    mov eax, 0
    jmp asl_done
asl_next_dup:
    pop ecx
    inc ecx
    jmp asl_dup_loop
asl_no_dup:
    mov edx, OFFSET msg_add_genre
    call WriteString
    call ReadInt
    mov ebx, eax
    cmp ebx, 1
    jl asl_bad_genre
    cmp ebx, 7
    jg asl_bad_genre
    jmp asl_genre_ok
asl_bad_genre:
    mov edx, OFFSET msg_bad_genre
    call println
    mov eax, 0
    jmp asl_done
asl_genre_ok:
    mov edx, OFFSET msg_add_dur
    call WriteString
    call ReadInt
    mov ecx, eax
    cmp ecx, 60
    jl asl_bad_dur
    cmp ecx, 600
    jg asl_bad_dur
    jmp asl_dur_ok
asl_bad_dur:
    mov edx, OFFSET msg_bad_dur
    call println
    mov eax, 0
    jmp asl_done
asl_dur_ok:
    push ecx
    push ebx
    mov edx, OFFSET msg_add_year
    call WriteString
    call ReadInt
    mov edx, eax
    cmp edx, 1960
    jl asl_bad_year
    cmp edx, 2026
    jg asl_bad_year
    jmp asl_year_ok
asl_bad_year:
    pop ebx
    pop ecx
    mov edx, OFFSET msg_bad_year
    call println
    mov eax, 0
    jmp asl_done
asl_year_ok:
    mov eax, song_count
    mov esi, SONG_SIZE
    mul esi
    add eax, OFFSET songs_library
    mov edi, eax
    mov eax, song_count
    inc eax
    mov [edi], eax
    add edi, 4
    mov esi, OFFSET temp_name
    mov ecx, 30
    call copyBytes
    add edi, 30
    mov esi, OFFSET temp_artist
    mov ecx, 25
    call copyBytes
    add edi, 25
    pop eax
    mov [edi], eax
    add edi, 4
    pop eax
    mov [edi], eax
    add edi, 4
    mov [edi], edx
    add edi, 4
    mov dword ptr [edi], 3
    add edi, 4
    mov dword ptr [edi], 0
    add edi, 4
    inc song_count
    mov edx, OFFSET msg_added_ok
    call WriteString
    mov eax, song_count
    call WriteInt
    call printNewline
    mov eax, song_count
    jmp asl_done
asl_done:
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    ret
addSongToLibrary ENDP
trackUserPreference PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    push edi
    mov ebx, SONG_SIZE
    mul ebx
    add eax, OFFSET songs_library
    mov edi, eax
    mov eax, [edi + 59]
    mov ecx, eax
    dec ecx
    shl ecx, 2
    add esi, 28
    add esi, ecx
    inc dword ptr [esi]
    sub esi, 28
    sub esi, ecx
    inc dword ptr [esi + 24]
    mov ecx, [edi]
    mov ebx, [esi + 304]
    cmp ebx, 50
    jge tup_skip_hist
    push ebx
    shl ebx, 2
    add ebx, 56
    mov [esi + ebx], ecx
    pop ebx
    inc dword ptr [esi + 304]
tup_skip_hist:
    mov ebx, [esi + 308]
    cmp ebx, 10
    jl tup_recent_ok
    mov ebx, 9
    push esi
    add esi, 256
    mov ecx, 0
tup_shift_loop:
    cmp ecx, 9
    jge tup_shift_done
    mov ebx, [esi + ecx*4 + 4]
    mov [esi + ecx*4], ebx
    inc ecx
    jmp tup_shift_loop
tup_shift_done:
    pop esi
    mov ebx, 9
    jmp tup_do_recent
tup_recent_ok:
    mov ebx, [esi + 308]
tup_do_recent:
    push ebx
    shl ebx, 2
    add ebx, 256
    mov [esi + ebx], ecx
    pop ebx
    mov ebx, [esi + 308]
    cmp ebx, 10
    jge tup_no_inc_recent
    inc dword ptr [esi + 308]
tup_no_inc_recent:
    mov ecx, 0
    mov edx, 1
    mov ebx, 1
tup_fav_loop:
    cmp ebx, 8
    jge tup_fav_done
    push ebx
    dec ebx
    shl ebx, 2
    mov eax, [esi + 28 + ebx]
    pop ebx
    cmp eax, ecx
    jle tup_fav_next
    mov ecx, eax
    mov edx, ebx
tup_fav_next:
    inc ebx
    jmp tup_fav_loop
tup_fav_done:
    mov [esi + 300], edx
    mov edx, OFFSET msg_pref_upd
    call println
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
trackUserPreference ENDP
calculateSimilarity PROC
    push ebx
    push ecx
    push edx
    push esi
    push edi
    push ebx
    mov ebx, SONG_SIZE
    mul ebx
    add eax, OFFSET songs_library
    mov esi, eax
    pop eax
    mov ebx, SONG_SIZE
    mul ebx
    add eax, OFFSET songs_library
    mov edi, eax
    mov ecx, 0
    mov eax, [esi + 59]
    mov ebx, [edi + 59]
    cmp eax, ebx
    jne cs_genre_miss
    add ecx, 30
cs_genre_miss:
    push esi
    push edi
    add esi, 34
    add edi, 34
    call strEqual
    pop edi
    pop esi
    cmp eax, 0
    je cs_artist_miss
    add ecx, 20
cs_artist_miss:
    mov eax, [esi + 67]
    mov ebx, [edi + 67]
    sub eax, ebx
    jns cs_year_pos
    neg eax
cs_year_pos:
    cmp eax, 2
    jg cs_yr_5yr
    add ecx, 20
    jmp cs_year_done
cs_yr_5yr:
    cmp eax, 5
    jg cs_yr_10yr
    add ecx, 15
    jmp cs_year_done
cs_yr_10yr:
    cmp eax, 10
    jg cs_yr_20yr
    add ecx, 10
    jmp cs_year_done
cs_yr_20yr:
    cmp eax, 20
    jg cs_year_done
    add ecx, 5
cs_year_done:
    mov eax, [esi + 63]
    mov ebx, [edi + 63]
    sub eax, ebx
    jns cs_dur_pos
    neg eax
cs_dur_pos:
    cmp eax, 30
    jg cs_dur_60
    add ecx, 15
    jmp cs_dur_done
cs_dur_60:
    cmp eax, 60
    jg cs_dur_120
    add ecx, 10
    jmp cs_dur_done
cs_dur_120:
    cmp eax, 120
    jg cs_dur_done
    add ecx, 5
cs_dur_done:
    mov eax, [esi + 71]
    mov ebx, [edi + 71]
    sub eax, ebx
    jns cs_rat_pos
    neg eax
cs_rat_pos:
    cmp eax, 0
    jg cs_rat_1
    add ecx, 15
    jmp cs_rat_done
cs_rat_1:
    cmp eax, 1
    jg cs_rat_2
    add ecx, 10
    jmp cs_rat_done
cs_rat_2:
    cmp eax, 2
    jg cs_rat_done
    add ecx, 5
cs_rat_done:
    mov eax, ecx
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    ret
calculateSimilarity ENDP
recommendPlaylist PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    push edi
    mov rec_count, 0
    mov ecx, 0
    mov edi, OFFSET rec_buffer
rp_clear:
    cmp ecx, 20
    jge rp_clear_done
    mov dword ptr [edi + ecx*4], 0
    inc ecx
    jmp rp_clear
rp_clear_done:
    call getCurrUserPtr
    cmp esi, 0
    je rp_no_user
    mov eax, [esi + 304]
    cmp eax, 0
    je rp_no_data
    mov ebx, 0
rp_song_loop:
    mov eax, song_count
    cmp ebx, eax
    jge rp_sort
    push ebx
    push esi
    mov ecx, [esi + 304]
    mov edx, 0
    mov eax, ebx
    mov edi, SONG_SIZE
    mul edi
    add eax, OFFSET songs_library
    mov edi, [eax]
rp_hist_check:
    cmp edx, ecx
    jge rp_not_heard
    push edx
    shl edx, 2
    add edx, 56
    mov eax, [esi + edx]
    pop edx
    cmp eax, edi
    je rp_already_heard
    inc edx
    jmp rp_hist_check
rp_already_heard:
    pop esi
    pop ebx
    inc ebx
    jmp rp_song_loop
rp_not_heard:
    pop esi
    pop ebx
    push esi
    push ebx
    mov edx, 0
    mov ecx, [esi + 308]
    cmp ecx, 0
    je rp_no_recent
    mov edi, 0
rp_sim_loop:
    cmp edi, ecx
    jge rp_sim_done
    push ecx
    push edi
    mov eax, ebx
    push eax
    mov eax, edi
    shl eax, 2
    add eax, 256
    mov eax, [esi + eax]
    pop ebx
    cmp eax, 0
    je rp_sim_skip
    dec eax
    call calculateSimilarity
    add edx, eax
rp_sim_skip:
    pop edi
    pop ecx
    inc edi
    jmp rp_sim_loop
rp_sim_done:
    pop ebx
    pop esi
    jmp rp_got_score
rp_no_recent:
    mov edx, 10
    pop ebx
    pop esi
rp_got_score:
    push esi
    push ebx
    mov eax, [esi + 300]
    cmp eax, 0
    je rp_no_fav_bonus
    mov ecx, eax
    mov eax, ebx
    mov edi, SONG_SIZE
    mul edi
    add eax, OFFSET songs_library
    mov eax, [eax + 59]
    cmp eax, ecx
    jne rp_no_fav_bonus
    add edx, 50
rp_no_fav_bonus:
    pop ebx
    pop esi
    mov ecx, rec_count
    cmp ecx, 10
    jge rp_next_song
    push edx
    mov eax, ebx
    mov edi, SONG_SIZE
    mul edi
    add eax, OFFSET songs_library
    mov eax, [eax]
    pop edx
    push edx
    push eax
    mov eax, rec_count
    mov ecx, eax
    shl ecx, 3
    pop eax
    pop edx
    mov [OFFSET rec_buffer + ecx], eax
    mov [OFFSET rec_buffer + ecx + 4], edx
    inc rec_count
rp_next_song:
    inc ebx
    jmp rp_song_loop
rp_sort:
    mov ecx, rec_count
    cmp ecx, 1
    jle rp_show
    dec ecx
rp_sort_outer:
    cmp ecx, 0
    jle rp_show
    push ecx
    mov ecx, 0
rp_sort_inner:
    mov eax, [esp]
    cmp ecx, eax
    jge rp_sort_inner_done
    mov eax, ecx
    shl eax, 3
    mov ebx, [OFFSET rec_buffer + eax + 4]
    lea edx, [eax + 8]
    mov edi, [OFFSET rec_buffer + edx + 4]
    cmp ebx, edi
    jge rp_no_swap
    mov esi, [OFFSET rec_buffer + eax]
    mov edx, [OFFSET rec_buffer + eax + 4]
    push eax
    lea eax, [eax + 8]
    mov ebx, [OFFSET rec_buffer + eax]
    mov edi, [OFFSET rec_buffer + eax + 4]
    mov [OFFSET rec_buffer + eax], esi
    mov [OFFSET rec_buffer + eax + 4], edx
    pop eax
    mov [OFFSET rec_buffer + eax], ebx
    mov [OFFSET rec_buffer + eax + 4], edi
rp_no_swap:
    inc ecx
    jmp rp_sort_inner
rp_sort_inner_done:
    pop ecx
    dec ecx
    jmp rp_sort_outer
rp_show:
    call printSep
    mov edx, OFFSET msg_rec_hdr
    call println
    call printSep
    mov ecx, 0
    mov ebx, 0
rp_disp_loop:
    cmp ecx, rec_count
    jge rp_disp_done
    cmp ebx, 5
    jge rp_disp_done
    push ecx
    shl ecx, 3
    mov eax, [OFFSET rec_buffer + ecx]
    mov edx, [OFFSET rec_buffer + ecx + 4]
    push edx
    pop ecx
    push eax
    call getSongPtr
    pop eax
    cmp esi, 0
    je rp_disp_next
    mov eax, ebx
    inc eax
    call WriteInt
    mov edx, OFFSET dot_space
    call WriteString
    push esi
    add esi, 4
    mov edx, esi
    call WriteString
    pop esi
    mov edx, OFFSET spaces3
    call WriteString
    push esi
    add esi, 34
    mov edx, esi
    call WriteString
    pop esi
    mov edx, OFFSET msg_score
    call WriteString
    pop eax
    push eax
    pop eax
    mov edx, ebx
    shl edx, 3
    mov eax, [OFFSET rec_buffer + edx + 4]
    call WriteInt
    call printNewline
rp_disp_next:
    pop ecx
    inc ecx
    inc ebx
    jmp rp_disp_loop
rp_disp_done:
    cmp ebx, 0
    jg rp_done
    mov edx, OFFSET msg_rec_none
    call println
rp_no_data:
    mov edx, OFFSET msg_rec_none
    call println
    jmp rp_done
rp_no_user:
    mov edx, OFFSET msg_no_user
    call println
rp_done:
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    call WaitMsg
    ret
recommendPlaylist ENDP
analyzeListeningPatterns PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    call getCurrUserPtr
    cmp esi, 0
    je alp_no_user
    call printSep
    mov edx, OFFSET msg_stats_hdr
    call println
    call printSep
    mov edx, OFFSET msg_stats_tot
    call WriteString
    mov eax, [esi + 24]
    call WriteInt
    call printNewline
    mov ebx, 0
    mov edi, OFFSET msg_stats_labels
alp_loop:
    cmp ebx, 7
    jge alp_fav_part
    mov edx, edi
    call WriteString
    mov eax, [esi + 28 + ebx*4]
    call WriteInt
    call printNewline
    push esi
    mov esi, edi
    call StrLength
    add edi, eax
    inc edi
    pop esi
    inc ebx
    jmp alp_loop
alp_fav_part:
    mov edx, OFFSET msg_stats_fav
    call WriteString
    mov eax, [esi + 300]
    cmp eax, 0
    je alp_no_fav
    call getGenreStr
    call WriteString
    call printNewline
    jmp alp_done
alp_no_fav:
    mov edx, OFFSET msg_rec_none
    call println
    jmp alp_done
alp_no_user:
    mov edx, OFFSET msg_no_user
    call println
alp_done:
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    call WaitMsg
    ret
analyzeListeningPatterns ENDP
showAllSongs PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    mov eax, song_count
    cmp eax, 0
    jne sas_go
    mov edx, OFFSET msg_lib_empty
    call println
    jmp sas_done
sas_go:
    call printSep
    mov edx, OFFSET msg_show_hdr
    call println
    mov edx, OFFSET msg_show_hdr2
    call println
    mov ecx, 0
sas_loop:
    mov eax, song_count
    cmp ecx, eax
    jge sas_done
    mov eax, ecx
    mul dword ptr [OFFSET SONG_SIZE_helper]
    push ecx
    mov eax, ecx
    mov ebx, SONG_SIZE
    mul ebx
    add eax, OFFSET songs_library
    mov esi, eax
    mov eax, [esi]
    call WriteInt
    mov edx, OFFSET dot_space
    call WriteString
    push esi
    add esi, 4
    mov edx, esi
    call WriteString
    pop esi
    mov edx, OFFSET spaces3
    call WriteString
    push esi
    add esi, 34
    mov edx, esi
    call WriteString
    pop esi
    mov edx, OFFSET spaces3
    call WriteString
    mov eax, [esi + 59]
    call getGenreStr
    call WriteString
    mov edx, OFFSET spaces3
    call WriteString
    mov eax, [esi + 67]
    call WriteInt
    mov edx, OFFSET spaces3
    call WriteString
    mov eax, [esi + 63]
    call WriteInt
    mov edx, OFFSET str_secs
    call WriteString
    call printNewline
    pop ecx
    inc ecx
    jmp sas_loop
sas_done:
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    call WaitMsg
    ret
showAllSongs ENDP
createOrSwitchUser PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    push edi
    mov edx, OFFSET msg_user_hdr
    call println
    mov ecx, 0
cosu_list:
    mov eax, user_count
    cmp ecx, eax
    jge cosu_list_done
    push ecx
    mov eax, ecx
    mov ebx, USER_SIZE
    mul ebx
    add eax, OFFSET users_array
    mov esi, eax
    mov eax, [esi]
    call WriteInt
    mov edx, OFFSET dot_space
    call WriteString
    add esi, 4
    mov edx, esi
    call WriteString
    call printNewline
    pop ecx
    inc ecx
    jmp cosu_list
cosu_list_done:
    mov eax, user_count
    cmp eax, MAX_USERS
    jge cosu_switch_only
    mov edx, OFFSET prompt_create_or_switch
    call println
    call ReadInt
    cmp eax, 1
    je cosu_create
    cmp eax, 2
    je cosu_switch
    jmp cosu_done
cosu_create:
    mov edx, OFFSET msg_user_create
    call WriteString
    mov eax, user_count
    mov ebx, USER_SIZE
    mul ebx
    add eax, OFFSET users_array
    mov edi, eax
    mov eax, user_count
    inc eax
    mov [edi], eax
    push edi
    add edi, 4
    mov edx, edi
    pop edi
    mov ecx, 20
    call ReadString
    mov dword ptr [edi + 304], 0
    mov dword ptr [edi + 308], 0
    mov dword ptr [edi + 296], 3
    mov dword ptr [edi + 300], 0
    inc user_count
    mov eax, user_count
    mov current_user, eax
    mov edx, OFFSET msg_user_ok
    call WriteString
    push edi
    add edi, 4
    mov edx, edi
    pop edi
    call println
    jmp cosu_done
cosu_switch_only:
cosu_switch:
    mov edx, OFFSET msg_user_sel
    call WriteString
    call ReadInt
    cmp eax, 0
    jle cosu_bad_id
    cmp eax, user_count
    jg cosu_bad_id
    mov current_user, eax
    mov edx, OFFSET msg_user_sw_ok
    call WriteString
    push eax
    dec eax
    mov ebx, USER_SIZE
    mul ebx
    add eax, OFFSET users_array
    add eax, 4
    mov edx, eax
    call println
    pop eax
    jmp cosu_done
cosu_bad_id:
    mov edx, OFFSET msg_badid
    call println
cosu_done:
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
createOrSwitchUser ENDP
listenToSong PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    push edi
    mov eax, current_user
    cmp eax, 0
    jne lts_user_ok
    mov edx, OFFSET msg_no_user
    call println
    jmp lts_done
lts_user_ok:
    call showAllSongs
    mov edx, OFFSET msg_listen_id
    call WriteString
    call ReadInt
    cmp eax, 0
    jle lts_bad
    cmp eax, song_count
    jg lts_bad
    push eax
    call getSongPtr
    pop eax
    cmp esi, 0
    je lts_bad
    mov edx, OFFSET msg_listen_ok
    call WriteString
    push esi
    add esi, 4
    mov edx, esi
    call println
    pop esi
    inc dword ptr [esi + 75]
    push esi
    call getCurrUserPtr
    mov edi, esi
    pop esi
    push eax
    mov eax, esi
    sub eax, OFFSET songs_library
    mov ebx, SONG_SIZE
    xor edx, edx
    div ebx
    push edi
    mov esi, edi
    pop edi
    call trackUserPreference
    pop eax
    jmp lts_done
lts_bad:
    mov edx, OFFSET msg_badid
    call println
lts_done:
    pop edi
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    ret
listenToSong ENDP
compareTwoSongs PROC
    push eax
    push ebx
    push ecx
    push edx
    push esi
    call showAllSongs
    call printSep
    mov edx, OFFSET msg_cmp_hdr
    call println
    mov edx, OFFSET msg_cmp_s1
    call WriteString
    call ReadInt
    cmp eax, 0
    jle cts_bad
    cmp eax, song_count
    jg cts_bad
    mov ebx, eax
    dec ebx
    mov edx, OFFSET msg_cmp_s2
    call WriteString
    call ReadInt
    cmp eax, 0
    jle cts_bad
    cmp eax, song_count
    jg cts_bad
    dec eax
    push eax
    mov eax, ebx
    pop ebx
    call calculateSimilarity
    mov edx, OFFSET msg_sim_score
    call WriteString
    call WriteInt
    mov edx, OFFSET msg_sim_100
    call println
    cmp eax, 80
    jl cts_good
    mov edx, OFFSET msg_excellent
    call println
    jmp cts_done
cts_good:
    cmp eax, 60
    jl cts_fair
    mov edx, OFFSET msg_good
    call println
    jmp cts_done
cts_fair:
    cmp eax, 40
    jl cts_poor
    mov edx, OFFSET msg_fair
    call println
    jmp cts_done
cts_poor:
    mov edx, OFFSET msg_poor
    call println
    jmp cts_done
cts_bad:
    mov edx, OFFSET msg_badid
    call println
cts_done:
    pop esi
    pop edx
    pop ecx
    pop ebx
    pop eax
    call WaitMsg
    ret
compareTwoSongs ENDP
displayMenu PROC
    push edx
    call printSep
    mov edx, OFFSET msg_title
    call println
    mov eax, current_user
    cmp eax, 0
    je dm_no_user
    push eax
    dec eax
    mov ebx, USER_SIZE
    mul ebx
    add eax, OFFSET users_array
    add eax, 4
    mov edx, eax
    call WriteString
    pop eax
    mov edx, OFFSET str_logged_in
    call println
    jmp dm_menu
dm_no_user:
    mov edx, OFFSET str_no_login
    call println
dm_menu:
    call printSep
    mov edx, OFFSET msg_menu
    call WriteString
    call printSep
    mov edx, OFFSET msg_choice
    call WriteString
    pop edx
    ret
displayMenu ENDP
.code
main PROC
    mov eax, 14
    call SetTextColor
    call Clrscr
    call loadSampleSongs
main_loop:
    call displayMenu
    call ReadInt
    cmp eax, 1
    je do_add
    cmp eax, 2
    je do_show
    cmp eax, 3
    je do_user
    cmp eax, 4
    je do_listen
    cmp eax, 5
    je do_recs
    cmp eax, 6
    je do_stats
    cmp eax, 7
    je do_compare
    cmp eax, 8
    je do_exit
    jmp main_loop
do_add:
    call addSongToLibrary
    jmp main_loop
do_show:
    call showAllSongs
    jmp main_loop
do_user:
    call createOrSwitchUser
    jmp main_loop
do_listen:
    call listenToSong
    jmp main_loop
do_recs:
    call recommendPlaylist
    jmp main_loop
do_stats:
    call analyzeListeningPatterns
    jmp main_loop
do_compare:
    call compareTwoSongs
    jmp main_loop
do_exit:
    mov edx, OFFSET msg_exit
    call println
    call WaitMsg
    exit
main ENDP
END main
