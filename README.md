# LSTM-Powered Kelly Criterion for Blackjack

Trains an LSTM to predict blackjack win probabilities from **deck-aware hand-history sequences**, then dynamically sizes bets via the Kelly Criterion — compared against a traditional Hi-Lo card-counting static-Kelly approach.

## Why Deck Composition Matters

Blackjack outcomes within a shoe are *not* i.i.d. As cards are dealt, the remaining deck shifts in composition. A shoe rich in high cards (10s, Aces) favours the player; one rich in low cards (2–6) favours the dealer. By feeding the LSTM true count, deck penetration, and remaining high/low card ratios, we give it a real, domain-grounded signal — the same information that professional card counters exploit.

## Approach

1. Simulate 100,000 realistic hands with a `Shoe` class that tracks deck composition
2. Use **basic strategy** (hit/stand rules based on dealer upcard and soft totals)
3. Benchmark baselines (Logistic Regression, Random Forest, MLP) before the LSTM
4. Run an **Optuna hyperparameter search** to justify the LSTM architecture
5. Evaluate with learning curves, a **calibration plot**, and cross-validation
6. Compare LSTM-Kelly vs static Hi-Lo Kelly over multiple Monte-Carlo simulation runs
7. Statistical validation via a corrected Welch's t-test

## Features

- **7 features per timestep**: player total, dealer upcard, outcome, true count, penetration, high card ratio, low card ratio
- **Sequence length**: 10 consecutive hands as input window
- **6-deck shoe** simulation with O(1) composition tracking
- **20 Monte-Carlo trials** with mean ± std confidence bands

## Requirements

```
numpy
pandas
matplotlib
scipy
scikit-learn
tensorflow
optuna
```

## Usage

Open `lstm-kelly-criterion.ipynb` in Jupyter or Kaggle and run all cells.

## License

MIT
