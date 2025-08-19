## Dataset Description

The dataset consists of **design parameters (inputs)** and **performance measures (outputs)**.  
Raw CSV files contain integer-encoded values that must be converted into their real-world values using the mappings below.

### Input Variables (`var1`–`var4`)

| Column (raw) | Name                | Description                                  | Encoding → Real Value  |
|--------------|---------------------|----------------------------------------------|------------------------|
| `var1`       | `material`          | Material type (categorical)                  | Integer values `1–6` (each represents a different material) |
| `var2`       | `bar_radius`        | Radius of the bar (continuous)               | `real = 0.035 + 0.005 * x` where `x` is the integer value (`0–8`). Range: **0.035 – 0.075** |
| `var3`       | `n_vertical`        | Number of vertical bars (discrete)           | Integer values directly represent the count (`4–12`) |
| `var4`       | `max_pyramid_height`| Maximum pyramid height (continuous)          | `real = 0.5 + 0.05 * x` where `x` is the integer value (`0–25`). Range: **0.50 – 1.75** |

### Output Variables (`obj1`–`obj2`)

| Column (raw) | Name            | Description                  |
|--------------|-----------------|------------------------------|
| `obj1`       | `displacement`  | Structural displacement      |
| `obj2`       | `cost`          | Structure's material cost    |

### Feature Types
- **Categorical**: `material`  
- **Numerical (inputs)**: `bar_radius`, `n_vertical`, `max_pyramid_height`  
- **Numerical (outputs)**: `displacement`, `cost`

### Data Conversion

The dataset values are stored as integers in the CSV files and need to be converted into real-world values using the mappings described above.  

The **Julia code** to perform this conversion and prepare the dataset is provided in the repository (see [`convert_dataset.jl`](./convert_dataset.jl)).