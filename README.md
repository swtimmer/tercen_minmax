# Min-Max Normalization Operator for Tercen

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)

## Overview

This operator performs min-max normalization on scientific data within the [Tercen Data Analysis Platform](https://www.tercen.com). Min-max normalization scales numeric values to a range of [0, 1], making it ideal for standardizing data across different scales in cytometry, instrument, and biomedical datasets.

## About Tercen

[Tercen](https://www.tercen.com) is a data analysis platform that allows you to explore scientific data without learning how to code. It brings AI-powered insights to any device, making advanced data analysis accessible to researchers and scientists.

## What is Min-Max Normalization?

Min-max normalization (also known as feature scaling) transforms data to a fixed range [0, 1] using the formula:

```
normalized_value = (value - min) / (max - min)
```

This technique is particularly useful for:
- Comparing measurements with different units or scales
- Preparing data for machine learning algorithms
- Visualizing multi-dimensional data
- Standardizing cytometry and biomedical instrument outputs

## Features

- ✅ Robust handling of missing values (NA)
- ✅ Protection against division by zero for constant values
- ✅ Group-aware normalization (by `.ci` and `.ri`)
- ✅ Detailed documentation and error messages
- ✅ Seamless integration with Tercen workflows

## Installation

This operator can be installed directly within your Tercen workflow:

1. Open your Tercen project
2. Add an operator step
3. Search for "min-max normalization" or use the repository URL
4. The operator will be available in your workflow

## Usage in Tercen

### Input

- **Y-axis**: Numeric values to normalize
- **Colors (.ci)**: Optional grouping variable
- **Rows (.ri)**: Optional grouping variable

### Output

Normalized values in the range [0, 1], with the same structure as input data.

### Example Workflow

1. Load your dataset into Tercen
2. Create a data step with numeric measurements
3. Add the min-max normalization operator
4. Map your measurement column to the Y-axis
5. Optionally group by experimental conditions using colors/rows
6. Run the workflow to obtain normalized values

## Technical Details

### Edge Case Handling

- **All NA values**: Returns unchanged (preserves missing data structure)
- **Constant values**: Returns zeros with warning (prevents division by zero)
- **Mixed NA and values**: Normalizes valid values while preserving NA positions

### Dependencies

- `dplyr`: Data manipulation
- `tercen`: Tercen platform integration

See `renv.lock` for complete dependency specifications.

## Development

### Local Testing

```r
# Install dependencies
renv::restore()

# Test the normalization function
source("main.R")
test_data <- c(1, 2, 3, 4, 5)
min_max_norm(test_data)
# [1] 0.00 0.25 0.50 0.75 1.00
```

### Contributing

Contributions are welcome! Please:
1. Fork the repository
2. Create a feature branch
3. Submit a pull request with clear description

## License

MIT License - see [LICENSE](LICENSE) file for details.

## Author

Developed by Sander Timmer for the Tercen platform.

## Support

For issues or questions:
- Open an issue on GitHub
- Visit [Tercen documentation](https://www.tercen.com)
- Contact Tercen support

---

*Explore scientific data without learning how to code with [Tercen](https://www.tercen.com).*
