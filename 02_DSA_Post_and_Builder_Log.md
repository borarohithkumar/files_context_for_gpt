# 02 — DSA Post & Builder's Log
**Last Updated:** December 2, 2026 | **Published Count:** `32` DSA Posts + `1` Builder's Log

---

## 1. Ready-to-Publish Draft: DSA Journey #33 (Today)

```text
𝐃𝐒𝐀 𝐉𝐨𝐮𝐫𝐧𝐞𝐲 #𝟑𝟑 — 𝟑𝐒𝐮𝐦 (𝐋𝐞𝐞𝐭𝐂𝐨𝐝𝐞 𝟏𝟓)

Continuing our Two Pointers series, 3Sum extends Two Sum II from finding a single pair to finding all unique triplets in an unsorted array that sum to zero.

Instead of relying on nested hash sets that introduce extra memory and duplicate-filtering overhead, sorting first unlocks both early pruning and O(1) auxiliary-space duplicate skipping.

𝐌𝐲 𝐀𝐩𝐩𝐫𝐨𝐚𝐜𝐡: 𝐒𝐎𝐑𝐓𝐈𝐍𝐆 + 𝐅𝐈𝐗𝐄𝐃 𝐀𝐍𝐂𝐇𝐎𝐑 + 𝐂𝐎𝐍𝐕𝐄𝐑𝐆𝐈𝐍𝐆 𝐓𝐖𝐎 𝐏𝐎𝐈𝐍𝐓𝐄𝐑𝐒

🔹 𝐒𝐨𝐫𝐭 & 𝐚𝐧𝐜𝐡𝐨𝐫 𝐭𝐡𝐞 𝐟𝐢𝐫𝐬𝐭 𝐞𝐥𝐞𝐦𝐞𝐧𝐭: Sort the array in ascending order and iterate through each index `i` as the fixed first element of a candidate triplet. If `nums[i] > 0`, break immediately since no three positive numbers can sum to zero.

🔹 𝐂𝐨𝐧𝐯𝐞𝐫𝐠𝐞 𝐭𝐰𝐨 𝐩𝐨𝐢𝐧𝐭𝐞𝐫𝐬 𝐟𝐨𝐫 𝐭𝐡𝐞 𝐫𝐞𝐦𝐚𝐢𝐧𝐢𝐧𝐠 𝐩𝐚𝐢𝐫: Set `left = i + 1` and `right = n - 1`, adjusting pointers inward based on whether `nums[i] + nums[left] + nums[right]` is less than, greater than, or equal to zero.

🔹 𝐒𝐤𝐢𝐩 𝐝𝐮𝐩𝐥𝐢𝐜𝐚𝐭𝐞𝐬 𝐢𝐧-𝐩𝐥𝐚𝐜𝐞: Skip repeated values for the anchor `i` as well as for `left` and `right` after recording a valid triplet so every triplet in the output is strictly unique.

𝐓𝐡𝐞 𝐊𝐞𝐲 𝐎𝐛𝐬𝐞𝐫𝐯𝐚𝐭𝐢𝐨𝐧: Sorting transforms a 3-variable search into a linear sweep of 2-pointer subproblems. Once the array is ordered, identical elements sit side-by-side—allowing us to eliminate duplicate triplets with simple pointer advances rather than extra set lookups.

𝐂𝐨𝐦𝐩𝐥𝐞𝐱𝐢𝐭𝐲 𝐀𝐧𝐚𝐥𝐲𝐬𝐢𝐬:
• Time Complexity: O(n²) — O(n log n) sorting followed by an O(n) anchor loop paired with an O(n) converging scan.
• Auxiliary Space: O(1) — excluding the output list and in-place sorting overhead.

#Python #DSA #LeetCode #TwoPointers #Arrays #ProblemSolving #Coding #LearningInPublic
```

---

## 2. Drive-Verified DSA Journey Publication Ledger (`#1` to `#33`)

| Post # | Date | Problem / Exercise | Drive Media | Pattern Batch | Status |
|---:|---|---|---|---|---|
| 1 | Oct 17 | LC 146 — LRU Cache | `dsa1` | Design / Linked Lists | Published |
| 2 | Oct 18 | LC 56 — Merge Intervals | `dsa2` | Greedy / Intervals | Published |
| 3 | Oct 19 | LC 1833 + Termux `maxsubspass.py` | `dsa3` | Greedy / Sorting | Published |
| 4 | Oct 20 | LC 435 — Non-overlapping Intervals | `dsa4` | Greedy / Intervals | Published |
| 5 | Oct 21 | LC 57 — Insert Interval | `dsa5` | Greedy / Intervals | Published |
| 6 | Oct 25 | LC 452 — Minimum Number of Arrows to Burst Balloons | `dsa6` | Greedy / Intervals | Published |
| 7 | Oct 26 | LC 26 — Remove Duplicates from Sorted Array | `dsa7` | Two Pointers (In-Place) | Published |
| 8 | Oct 27 | LC 88 — Merge Sorted Array | `dsa8` | Two Pointers (Reverse Merge) | Published |
| 9 | Oct 29 | LC 53 — Maximum Subarray | `dsa9` | Arrays / Kadane | Published |
| 10 | Oct 30 | LC 121 — Best Time to Buy and Sell Stock | `dsa10` | Arrays / One-Pass | Published |
| 11 | Nov 02 | LC 1299 — Replace Elements with Greatest on Right | `dsa11` | Arrays / Suffix Scan | Published |
| 12 | Nov 03 | LC 238 — Product of Array Except Self | `dsa12` | Arrays / Prefix-Suffix | Published |
| 13 | Nov 05 | LC 242 — Valid Anagram | `dsa13` | Hashing / Frequency | Published |
| 14 | Nov 06 | LC 49 — Group Anagrams | `dsa14` | Hashing / Frequency | Published |
| 15 | Nov 08 | LC 560 — Subarray Sum Equals K | `dsa15` | Prefix Sum + HashMap | Published |
| 16 | Nov 09 | LC 35 — Search Insert Position | `dsa16` | Binary Search | Published |
| 17 | Nov 10 | LC 33 — Search in Rotated Sorted Array *(Historical Refreshed)* | `dsa17` | Binary Search | Published |
| 18 | Nov 11 | LC 153 — Find Minimum in Rotated Sorted Array | `dsa18` | Binary Search | Published |
| 19 | Nov 12 | LC 875 — Koko Eating Bananas | `dsa19` | Binary Search on Answer | Published |
| 20 | Nov 15 | LC 2187 + Termux `icsl_1.py` | `dsa20` | Binary Search on Answer | Published |
| 21 | Nov 16 | LC 74 — Search a 2D Matrix | `dsa21` | Binary Search | Published |
| 22 | Nov 17 | LC 1648 + Termux `infosys_easy.py` | `dsa22` | Binary Search on Answer | Published |
| 23 | Nov 18 | LC 4 — Median of Two Sorted Arrays | `dsa23` | Binary Search | Published |
| 24 | Nov 19 | LC 200 — Number of Islands | `dsa24` | Grid / Graph Traversal | Published |
| 25 | Nov 20 | LC 695 — Max Area of Island | `dsa25` | Grid / Graph Traversal | Published |
| 26 | Nov 22 | LC 79 — Word Search | `dsa26` | Grid / Graph Traversal | Published |
| 27 | Nov 24 | LC 133 — Clone Graph | `dsa27` | Grid / Graph Traversal | Published |
| 28 | Nov 25 | LC 417 — Pacific Atlantic Water Flow | `dsa28` | Grid / Graph Traversal | Published |
| 29 | Nov 26 | LC 167 — Two Sum II *(Historical Refreshed)* | `dsa29` | Two Pointers | Published |
| 30 | Nov 27 | LC 881 — Boats to Save People | `dsa30` | Two Pointers | Published |
| 31 | Nov 30 | LC 11 — Container With Most Water | `dsa31` | Two Pointers | Published |
| 32 | Dec 02 | LC 42 — Trapping Rain Water | `dsa32` (Upload to Drive) | Two Pointers (Hard Capstone) | **Published** |
| **33** | **Dec 02** | **LC 15 — 3Sum** | **Pending** | **Two Pointers** | **Accepted & Draft Ready (Today)** |

---

## 3. Builder's Log Ledger (Independent Series)
| Log # | Topic | Drive Media | Status |
|---:|---|---|---|
| 1 | TerMind-CLI Architecture & Hybrid NLP-to-Bash Design | `build1` + `TerMind_Showcase_Video.mp4` | **Published** |
| 2 | Linux Journey: Moving from Windows to Fedora to Arch Linux + Hyprland | — | Planned |
| 3 | Configuring Hyprland & Wayland Productivity (`ArcHypr-w-Configs`) | — | Planned |
| 4 | Building a Portable CLI Dev Environment on Android (`Termux_Android`) | — | Planned |
| 5 | Containerizing a Real-Time Collaborative Text Editor (`Collaborative-Editor`) | — | Planned |
| 6 | Full-Stack Academic Resource Sharing (`NoteShare`) | — | Planned |
| 7 | Productionizing TerMind API on AWS EC2 with Terraform, Nginx, Certbot & Grafana | — | Planned |
| 8 | Visualizing Algorithms & Intuition (`AlgoPulse`) | — | Planned |
