# Surrogate Models

This folder contains the trained **surrogate models** used for predicting the optimization objectives.  

## Contents

- **Model files**  
  - Saved in either **`.bson`** or **`.jld2`** format.  
  - Each file contains a surrogate model trained on the dataset described in [01_dataset](../01_dataset/README.md).  

- **Normalization values and Evaluation metrics**
  - The file [`evaluation.out`](./evaluation.out) contains the **mean** and **standard deviation** used to normalize the dataset’s numerical features, and the performance metrics (e.g., RMSE, R², MAE) computed on the validation/test sets.
  - The normalization values are required to preprocess new input data before passing it to the models, and to denormalize outputs.
  - The evaluation metrics are useful for comparing different surrogate models.