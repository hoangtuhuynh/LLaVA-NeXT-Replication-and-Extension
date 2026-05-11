# Extension: Stratified POPE Analysis

The baseline result reports one number over all 9,000 POPE examples. For the extension, we break that result down by POPE category:

- `adversarial`
- `popular`
- `random`

This is useful because POPE is designed to test different sources of object hallucination. The adversarial split should be harder because the negative objects are more likely to co-occur with objects in the image.

## What We Implemented

Script:

```bash
python scripts/pope_stratified_report.py path/to/*_samples_pope.jsonl
```

The script reads the saved `lmms-eval` sample log and joins each row to the Hugging Face POPE metadata by `doc_id`. We use `doc_id` because `question_id` repeats across the three POPE category blocks.

## Results

From the completed Colab run:

| POPE category | Accuracy |
|---|---:|
| adversarial | 0.8673 |
| popular | 0.8813 |
| random | 0.8877 |
| overall | 0.8788 |

The adversarial split is the lowest, which matches the expected behavior of POPE. The random split is the easiest.

## Future Work

A possible next step is LoRA or QLoRA fine-tuning on non-POPE instruction data, followed by the same POPE evaluation. We did not run that training experiment in this project because it requires more GPU time and a careful training dataset choice.
