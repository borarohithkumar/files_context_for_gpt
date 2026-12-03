# 02 — DSA Post & Builder's Log
**Last Updated:** December 3, 2026 | **Published Count:** `33` DSA Posts (Media-Verified) + `1` Builder's Log

---

## 1. Ready-to-Publish Draft: DSA Journey #34 (Today — Dec 03)

```text
𝐃𝐒𝐀 𝐉𝐨𝐮𝐫𝐧𝐞𝐲 #𝟑𝟒 — 𝐕𝐚𝐥𝐢𝐝 𝐏𝐚𝐥𝐢𝐧𝐝𝐫𝐨𝐦𝐞 (𝐋𝐞𝐞𝐭𝐂𝐨𝐝𝐞 𝟏𝟐𝟓)

Continuing our Two Pointers series, Valid Palindrome applies converging pointers directly to string processing without allocating a cleaned copy of the input.

A straightforward approach filters alphanumeric characters into a new string and compares it with its reverse in O(n) extra space. Using two inward-moving pointers lets us validate the palindrome in-place in O(1) auxiliary space.

𝐌𝐲 𝐀𝐩𝐩𝐫𝐨𝐚𝐜𝐡: 𝐂𝐎𝐍𝐕𝐄𝐑𝐆𝐈𝐍𝐆 𝐓𝐖𝐎 𝐏𝐎𝐈𝐍𝐓𝐄𝐑𝐒 (𝐈𝐍-𝐏𝐋𝐀𝐂𝐄 𝐅𝐈𝐋𝐓𝐄𝐑𝐈𝐍𝐆)

🔹 𝐈𝐧𝐢𝐭𝐢𝐚𝐥𝐢𝐳𝐞 𝐛𝐨𝐮𝐧𝐝𝐚𝐫𝐲 𝐩𝐨𝐢𝐧𝐭𝐞𝐫𝐬: Place `left` at index `0` and `right` at the end of the string (`len(s) - 1`).

🔹 𝐒𝐤𝐢𝐩 𝐧𝐨𝐧-𝐚𝐥𝐩𝐡𝐚𝐧𝐮𝐦𝐞𝐫𝐢𝐜 𝐜𝐡𝐚𝐫𝐚𝐜𝐭𝐞𝐫𝐬: Advance `left` forward and `right` backward past any spaces or punctuation using an ASCII alphanumeric check (`'0'–'9'`, `'a'–'z'`, `'A'–'Z'`).

🔹 𝐂𝐨𝐦𝐩𝐚𝐫𝐞 𝐜𝐚𝐬𝐞-𝐢𝐧𝐬𝐞𝐧𝐬𝐢𝐭𝐢𝐯𝐞𝐥𝐲: Once both pointers rest on valid characters, compare `s[left].lower()` and `s[right].lower()`. Return `False` on the first mismatch; otherwise move both pointers inward until they meet.

𝐓𝐡𝐞 𝐊𝐞𝐲 𝐎𝐛𝐬𝐞𝐫𝐯𝐚𝐭𝐢𝐨𝐧: Because a palindrome reads identically from both ends, skipping irrelevant characters on the fly avoids building intermediate strings or regex buffers—keeping memory usage strictly constant.

𝐂𝐨𝐦𝐩𝐥𝐞𝐱𝐢𝐭𝐲 𝐀𝐧𝐚𝐥𝐲𝐬𝐢𝐬:
• Time Complexity: O(n) — each character in the string is visited at most once.
• Auxiliary Space: O(1) — only two index pointers are maintained.

#Python #DSA #LeetCode #TwoPointers #Strings #ProblemSolving #Coding #LearningInPublic
```

---

## 2. Queued Draft: DSA Journey #35 (Tomorrow — Dec 04)

```text
𝐃𝐒𝐀 𝐉𝐨𝐮𝐫𝐧𝐞𝐲 #𝟑𝟓 — 𝐒𝐪𝐮𝐚𝐫𝐞𝐬 𝐨𝐟 𝐚 𝐒𝐨𝐫𝐭𝐞𝐝 𝐀𝐫𝐫𝐚𝐲 (𝐋𝐞𝐞𝐭𝐂𝐨𝐝𝐞 𝟗𝟕𝟕)

Continuing our Two Pointers series (1 problem per day), this problem shows how converging pointers can eliminate an O(n log n) sorting step when squaring a sorted array that contains negative numbers.

Squaring every element and re-sorting takes O(n log n) time. Because the input array is already sorted in non-decreasing order, the largest squared values are guaranteed to sit at the two outer ends.

𝐌𝐲 𝐀𝐩𝐩𝐫𝐨𝐚𝐜𝐡: 𝐂𝐎𝐍𝐕𝐄𝐑𝐆𝐈𝐍𝐆 𝐓𝐖𝐎 𝐏𝐎𝐈𝐍𝐓𝐄𝐑𝐒 + 𝐑𝐄𝐕𝐄𝐑𝐒𝐄 𝐅𝐈𝐋𝐋

🔹 𝐈𝐧𝐢𝐭𝐢𝐚𝐥𝐢𝐳𝐞 𝐩𝐨𝐢𝐧𝐭𝐞𝐫𝐬 & 𝐰𝐫𝐢𝐭𝐞 𝐢𝐧𝐝𝐞𝐱: Place `left` at `0`, `right` at `n - 1`, and a write pointer at the last index of the output array.

🔹 𝐂𝐨𝐦𝐩𝐚𝐫𝐞 𝐚𝐛𝐬𝐨𝐥𝐮𝐭𝐞 𝐦𝐚𝐠𝐧𝐢𝐭𝐮𝐝𝐞𝐬: At each step, compare `abs(nums[left])` and `abs(nums[right])`. Place the larger square at the current write position and move that pointer inward.

🔹 𝐅𝐢𝐥𝐥 𝐟𝐫𝐨𝐦 𝐥𝐚𝐫𝐠𝐞𝐬𝐭 𝐭𝐨 𝐬𝐦𝐚𝐥𝐥𝐞𝐬𝐭: Decrement the write pointer after each placement until `left > right`, producing a sorted squared array in a single pass.

𝐓𝐡𝐞 𝐊𝐞𝐲 𝐎𝐛𝐬𝐞𝐫𝐯𝐚𝐭𝐢𝐨𝐧: In a sorted array with negative values, magnitude decreases toward zero from both ends. Filling the output array from right to left lets us place the largest remaining square at each step without needing to reverse the result afterward.

𝐂𝐨𝐦𝐩𝐥𝐞𝐱𝐢𝐭𝐲 𝐀𝐧𝐚𝐥𝐲𝐬𝐢𝐬:
• Time Complexity: O(n) — every element is processed once.
• Auxiliary Space: O(1) — excluding the required O(n) output array.

#Python #DSA #LeetCode #TwoPointers #Arrays #ProblemSolving #Coding #LearningInPublic
```

---

## 3. Media-Verified DSA Journey Publication Ledger (`#1` to `#35`)

| Post # | Date | Problem / Exercise | Media File | Pattern Batch | Status |
|---:|---|---|---|---|---|
| 1 | Oct 17 | LC 146 — LRU Cache | `dsa1_20261017_225607.jpg` | Design / Linked Lists | Published |
| 2 | Oct 18 | LC 56 — Merge Intervals | `dsa2_20261018_215347.jpg` | Greedy / Intervals | Published |
| 3 | Oct 19 | LC 1833 + Termux `maxsubspass.py` | `dsa3_20261019_214233.jpg` | Greedy / Sorting | Published |
| 4 | Oct 20 | LC 435 — Non-overlapping Intervals | `dsa4_20261020_211031.jpg` | Greedy / Intervals | Published |
| 5 | Oct 21 | LC 57 — Insert Interval | `dsa5_20261021_210411.jpg` | Greedy / Intervals | Published |
| 6 | Oct 25 | LC 452 — Minimum Number of Arrows to Burst Balloons | `dsa6_20261025_210603.jpg` | Greedy / Intervals | Published |
| 7 | Oct 26 | LC 26 — Remove Duplicates from Sorted Array | `dsa7_20261026_180052.jpg` | Two Pointers (In-Place) | Published |
| 8 | Oct 27 | LC 88 — Merge Sorted Array | `dsa8_20261027_124113.jpg` | Two Pointers (Reverse Merge) | Published |
| 9 | Oct 29 | LC 53 — Maximum Subarray | `dsa9_20261029_182659.jpg` | Arrays / Kadane | Published |
| 10 | Oct 30 | LC 121 — Best Time to Buy and Sell Stock | `dsa10_20261030_115433.jpg` | Arrays / One-Pass | Published |
| 11 | Nov 02 | LC 1299 — Replace Elements with Greatest on Right | `dsa11_20261102_124623.jpg` | Arrays / Suffix Scan | Published |
| 12 | Nov 03 | LC 238 — Product of Array Except Self | `dsa12_20261103_123740.jpg` | Arrays / Prefix-Suffix | Published |
| 13 | Nov 05 | LC 242 — Valid Anagram | `dsa13_20261105_120509.jpg` | Hashing / Frequency | Published |
| 14 | Nov 06 | LC 49 — Group Anagrams | `dsa14_20261106_120145.jpg` | Hashing / Frequency | Published |
| 15 | Nov 08 | LC 560 — Subarray Sum Equals K | `dsa15_20261108_120753.jpg` | Prefix Sum + HashMap | Published |
| 16 | Nov 09 | LC 35 — Search Insert Position | `dsa16_20261109_083003.jpg` | Binary Search | Published |
| 17 | Nov 10 | LC 33 — Search in Rotated Sorted Array *(Historical Refreshed)* | `dsa17_20261110_083003.jpg` | Binary Search | Published |
| 18 | Nov 11 | LC 153 — Find Minimum in Rotated Sorted Array | `dsa18_20261111_154056.jpg` | Binary Search | Published |
| 19 | Nov 12 | LC 875 — Koko Eating Bananas | `dsa19_20261112_080004.jpg` | Binary Search on Answer | Published |
| 20 | Nov 15 | LC 2187 + Termux `icsl_1.py` | `dsa20_20261115_081038.jpg` | Binary Search on Answer | Published |
| 21 | Nov 16 | LC 74 — Search a 2D Matrix | `dsa21_20261116_084513.jpg` | Binary Search | Published |
| 22 | Nov 17 | LC 1648 + Termux `infosys_easy.py` | `dsa22_20261117_080742.jpg` | Binary Search on Answer | Published |
| 23 | Nov 18 | LC 4 — Median of Two Sorted Arrays | `dsa23_20261118_160000.jpg` | Binary Search | Published |
| 24 | Nov 19 | LC 200 — Number of Islands | `dsa24_20261119_083526.jpg` | Grid / Graph Traversal | Published |
| 25 | Nov 20 | LC 695 — Max Area of Island | `dsa25_20261120_081221.jpg` | Grid / Graph Traversal | Published |
| 26 | Nov 22 | LC 79 — Word Search | `dsa26_20261122_114001.jpg` | Grid / Graph Traversal | Published |
| 27 | Nov 24 | LC 133 — Clone Graph | `dsa27_20261124_081340.jpg` | Grid / Graph Traversal | Published |
| 28 | Nov 25 | LC 417 — Pacific Atlantic Water Flow | `dsa28_20261125_153732.jpg` | Grid / Graph Traversal | Published |
| 29 | Nov 26 | LC 167 — Two Sum II *(Historical Refreshed)* | `dsa29_20261126_080549.jpg` | Two Pointers | Published |
| 30 | Nov 27 | LC 881 — Boats to Save People | `dsa30_20261127_151001.jpg` | Two Pointers | Published |
| 31 | Nov 30 | LC 11 — Container With Most Water | `dsa31_20261130_080642.jpg` | Two Pointers | Published |
| 32 | Dec 01 | LC 42 — Trapping Rain Water | `dsa32_20261201_110038.jpg` | Two Pointers (Hard Capstone) | Published |
| 33 | Dec 02 | LC 15 — 3Sum | `dsa33_20261202_154500.jpg` | Two Pointers | **Published** |
| **34** | **Dec 03** | **LC 125 — Valid Palindrome** | **Pending (`dsa34`)** | **Two Pointers** | **Accepted & Draft Ready (Today)** |
| **35** | **Dec 04** | **LC 977 — Squares of a Sorted Array *(Refreshed)*** | **Pending (`dsa35`)** | **Two Pointers** | **Accepted & Draft Ready (Tomorrow)** |

---

## 4. Builder's Log Ledger (Independent Series)
| Log # | Topic | Media File | Status |
|---:|---|---|---|
| 1 | TerMind-CLI Architecture & Hybrid NLP-to-Bash Design | `build1_20261023_155054.jpg` + `TerMind_Showcase_Video.mp4` | **Published** |
| 2 | Linux Journey: Moving from Windows to Fedora to Arch Linux + Hyprland | — | Planned |
| 3 | Configuring Hyprland & Wayland Productivity (`ArcHypr-w-Configs`) | — | Planned |
| 4 | Building a Portable CLI Dev Environment on Android (`Termux_Android`) | — | Planned |
| 5 | Containerizing a Real-Time Collaborative Text Editor (`Collaborative-Editor`) | — | Planned |
| 6 | Full-Stack Academic Resource Sharing (`NoteShare`) | — | Planned |
| 7 | Productionizing TerMind API on AWS EC2 with Terraform, Nginx, Certbot & Grafana | — | Planned |
| 8 | Visualizing Algorithms & Intuition (`AlgoPulse`) | — | Planned |
