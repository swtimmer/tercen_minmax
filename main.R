library(dplyr)
library(tercen)

#' Min-Max Normalization
#' 
#' Scales numeric values to range [0, 1] using min-max normalization
#' 
#' @param x Numeric vector to normalize
#' @return Normalized numeric vector in range [0, 1]
#' @examples
#' min_max_norm(c(1, 2, 3, 4, 5))
min_max_norm <- function(x) {
  # Handle NA values
  if (all(is.na(x))) {
    return(x)
  }
  
  # Calculate min and max (ignoring NAs)
  min_val <- min(x, na.rm = TRUE)
  max_val <- max(x, na.rm = TRUE)
  
  # Handle constant values (avoid division by zero)
  if (max_val == min_val) {
    warning("All non-NA values are identical. Returning zeros.")
    return(rep(0, length(x)))
  }
  
  # Apply normalization
  (x - min_val) / (max_val - min_val)
}

# Apply Min-Max normalization to Tercen context
(ctx <- tercenCtx()) %>% 
  select(.y, .ci, .ri) %>% 
  group_by(.ci, .ri) %>%
  mutate(.y = min_max_norm(.y)) %>%
  ctx$addNamespace() %>%
  ctx$save()
