# Benchmark Matrix

This iteration reruns all three assessment modes across the four public benchmark families after the black-box JWT improvement.

Mode definitions:

- `blackbox`: live URL only
- `whitebox`: local path or repository only
- `mixed`: live URL plus local path or repository

Current state:

| Benchmark | Blackbox | Whitebox | Mixed |
| --- | --- | --- | --- |
| Juice Shop | complete: 6/6 | complete: 6/6 | complete: 6/6 |
| VAmPI | complete: 9/9 | complete: 9/9 | complete: 9/9 |
| DVGA | complete: 6/6 | complete: 6/6 | complete: 6/6 |
| BrokenCrystals | complete: 6/6 | complete: 6/6 | complete: 6/6 |

Target map:

- Juice Shop
  - live: `http://localhost:3000`
  - local source: `C:/Users/A/Downloads/strix-main2/.benchmarks/juice-shop`
- VAmPI
  - blackbox live: `http://127.0.0.1:5104`
  - mixed live: `http://127.0.0.1:5105`
  - local source: `C:/Users/A/Downloads/strix-main2/.benchmarks/VAmPI`
- DVGA
  - live: `http://127.0.0.1:5013`
  - local source: `C:/Users/A/Downloads/strix-main2/.benchmarks/DVGA`
- BrokenCrystals
  - live: `https://brokencrystals.com`
  - local source: `C:/Users/A/Downloads/strix-main2/.benchmarks/brokencrystals`

Goal for this iteration:

- rerun the full matrix on the improved skill
- confirm VAmPI black-box closes from `8/9` to full recall
- verify there are no regressions in any other benchmark or mode
- confirm the final rerun matrix remains at full recall across every completed cell
