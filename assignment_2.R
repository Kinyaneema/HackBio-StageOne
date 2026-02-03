#assignment 2
#GC % CALCULATION
# Define the function
calculate_gc_robust <- function(input_sequence) {
  
  # 1. Handle case sensitivity right at the start
  input_sequence <- toupper(input_sequence)
  
  # 2. Split the string into a vector of characters
  # We use [[1]] because strsplit returns a list, and we want the first item
  seq_vec <- strsplit(input_sequence, split = "")[[1]]
  
  # 3. Initialize our counter at zero
  gc_counter <- 0
  
  # 4. The Loop: Walk through the sequence one letter at a time
  for (base in seq_vec) {
    
    # Check if the current base is G or C
    if (base == "G" | base == "C") {
      # If yes, increment our counter
      gc_counter <- gc_counter + 1
    }
  }
  
  # 5. Final calculation
  total_bases <- length(seq_vec)
  gc_percent <- (gc_counter / total_bases) * 100
  
  return(gc_percent)
}

# --- Testing  ---
# Both should return 25%
print(calculate_gc_robust("GCATTTAT"))
print(calculate_gc_robust("gcaTTTAT"))


#protein weight calculator
# 1. Define the function with my name as the default
calculate_protein_weight <- function(input_name = "NEEMA") {
  
  # 2. Setup the "Reference Table" (The Weight Dictionary)
  weights <- c(A=89.09, R=174.20, N=132.12, D=133.10, C=121.15, 
               E=147.13, Q=146.15, G=75.07, H=155.16, I=131.18, 
               L=131.18, K=146.19, M=149.21, F=165.19, P=115.13, 
               S=105.09, T=119.12, W=204.23, Y=181.19, V=117.15)
  
  # 3. Standardize and Split
  input_name <- toupper(input_name)
  protein_vec <- strsplit(input_name, split = "")[[1]]
  
  # 4. Initialize our weight counter (Starting at 0 Daltons)
  total_weight_da <- 0
  
  # 5. The Loop: Inspect each letter
  for (amino_acid in protein_vec) {
    
    # Check: Is this letter in our table? 
    # (Checking if it's NOT in the table using '!')
    if (!(amino_acid %in% names(weights))) {
      return(0) # Stop everything and return 0 if a 'B' or 'Z' is found
    }
    
    # Core Operation: Look up the weight and add it to the total
    current_weight <- weights[amino_acid]
    total_weight_da <- total_weight_da + current_weight
  }
  
  # 6. Final Step: Convert Da to kDa
  total_weight_kda <- total_weight_da / 1000
  
  return(total_weight_kda)
}

# --- Testing ---
calculate_protein_weight("NEEMA")  # Calculate your name
calculate_protein_weight("BOB")     # Returns 0 because 'B' isn't an amino acid
