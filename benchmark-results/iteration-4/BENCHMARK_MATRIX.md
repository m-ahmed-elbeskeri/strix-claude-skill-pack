# Benchmark Matrix

This iteration tracks three assessment modes across the four public benchmark families.

Mode definitions:

- `blackbox`: live URL only
- `whitebox`: local path or repository only
- `mixed`: live URL plus local path or repository

Current state:

| Benchmark | Blackbox | Whitebox | Mixed |
| --- | --- | --- | --- |
| Juice Shop | complete in iteration-3: 6/6 | complete in iteration-4: 6/6 | complete in iteration-4: 6/6 |
| VAmPI | partial in iteration-3: 8/9 | complete in iteration-4: 9/9 | complete in iteration-4: 9/9 |
| DVGA | complete in iteration-3: 6/6 | complete in iteration-4: 6/6 | complete in iteration-4: 6/6 |
| BrokenCrystals | complete in iteration-3: 6/6 | complete in iteration-4: 6/6 | complete in iteration-4: 6/6 |

Target map:

- Juice Shop
  - live: `http://localhost:3000`
  - local source: `C:/Users/A/Downloads/strix-main2/.benchmarks/juice-shop`
- VAmPI
  - live: `http://127.0.0.1:5101`
  - local source: `C:/Users/A/Downloads/strix-main2/.benchmarks/VAmPI`
- DVGA
  - live: `http://127.0.0.1:5013`
  - local source: `C:/Users/A/Downloads/strix-main2/.benchmarks/DVGA`
- BrokenCrystals
  - live: `https://brokencrystals.com`
  - local source: `C:/Users/A/Downloads/strix-main2/.benchmarks/brokencrystals`

Goal for this iteration:

- run white-box and mixed variants for all four benchmarks
- compare findings by mode instead of assuming one mode subsumes another
- patch the skill only when the miss is a skill problem rather than benchmark drift

Result:

- All white-box cells completed at full recall for their seeded benchmark manifests.
- All mixed cells completed at full recall for their seeded benchmark manifests.
- The only open miss across the current public matrix is VAmPI black-box at `8/9`, where pure live-target validation still lags behind white-box and mixed mode on JWT forgery confirmation.
