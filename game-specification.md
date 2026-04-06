## Playing field
Game board consists of square rows and columns. The columns are fixed to 9. The rows total 9 initially but grow as rounds are added. Each square contains a number from 1–9 (0 is not used). At the start of a stage, only the top N rows are filled with numbers; the rest are empty. Stage 1 starts with 2 filled rows, stage 2 with 3, and so on.

## How the game is played
The game is a one-person game. The goal is to remove all numbers to advance to the next stage. Losing the game isn't possible.

Numbers are removed when the player finds certain patterns. Removed numbers are still visible greyed out but are not affecting the game anymore (greyed-out numbers do not block patterns).

A pair can be removed if the two numbers are **equal** (e.g. 4 and 4) **or sum to 10** (e.g. 3 and 7). Both match types apply to all four spatial patterns below:

1. Two matching numbers adjacent in the same row
2. Two matching numbers where the first is the last cell in a row and the second is the first cell in the next row
3. Two matching numbers in the same column with no non-greyed numbers between them
4. Two matching numbers on a strict 1:1 diagonal (±1 column per row) with no non-greyed numbers between them

When no numbers can be removed anymore and numbers still remain, the player has the possibility to add more numbers (start a new round). Numbers are added as follows:

- The count of remaining (non-greyed) numbers is determined
- That many random numbers (1–9) are generated and placed left-to-right starting at the **next free row** — the first row after the last row that contains any non-null cell (active or greyed)
- If the existing empty rows are enough to hold the new cells plus the minimum 5 blank padding rows, the board size stays the same (cells are filled in-place)
- Otherwise the board is extended just enough so that at least 5 blank rows exist after the last filled row

Adding more numbers is considered a round. The game only has **5 rounds**. The remaining round count is shown on the "+" button.

When 5 rounds are exhausted without clearing the board, the game ends for that session. The player stays on the same stage and resumes from that state in the next session.

## Points and Scoring
Each number pair removed earns the player points. Points are calculated as follows:

- Base: **10 points** per pair
- Multiplier based on row distance:
  - Same row: ×1 (no multiplier)
  - Adjacent rows (including row-wrap): ×2
  - 1 row between them: ×3
  - 2 rows between them: ×4
  - N rows between them: ×(2+N)

Points are accumulated over all games and stages until the player resets. A stage is complete when all numbers are removed. Stages are numbered from 1, 2, … In each stage the number of initial filled rows increases by one. Stage 1 starts with 2 filled rows.

## UI/UX
UI can be simple e.g. white background and black lines.

Numbers are selected by tap and hold and then drag to the valid pair and then releasing. A line follows the drag. The board shows only 7 rows at a time; the rest is hidden and accessible by scrolling (to increase the challenge of spotting distant patterns).

Number color rules:
- Numbers from the initial fill and the most recent round are displayed in a non-black color
- When a new round is added, all previously non-black numbers become black

A fixed bottom bar contains:
- **"+" button** — adds the next round; also shows the remaining round count (out of 5)
- **Help button** — the game finds and highlights the next valid pair to remove; also shows how many valid pairs remain

The top bar shows the current stage number and the player's total accumulated points.
