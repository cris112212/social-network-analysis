# Copyright (c) 2026 cris112212. MIT License — see LICENSE.
# =============================================================================
# Bipartite Network Analysis - Professor-Student Affiliation
# =============================================================================
# Constructs a bipartite (two-mode) network from professor-student teaching
# relationships. Projects it onto one-mode networks (student-student and
# professor-professor) where edges represent shared affiliations.
# =============================================================================

library(igraph)

# --- Incidence matrix: professors (columns) x students (rows) ---
# Entry = 1 if the professor teaches the student, 0 otherwise

Prof.Ana    <- c(1, 1, 1, 0, 0, 1, 1, 1, 1, 0, 1, 1, 1, 1, 1)
Prof.Sonia  <- c(1, 1, 1, 1, 1, 1, 0, 0, 1, 0, 1, 1, 1, 1, 1)
Prof.Leonel <- c(1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 1, 1, 1, 1, 1)
Prof.Sandra <- c(1, 1, 1, 0, 1, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1)
Prof.Iola   <- c(0, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
Prof.Carlos <- c(0, 1, 1, 0, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1)
Prof.Artur  <- c(0, 1, 1, 0, 1, 0, 0, 1, 1, 1, 1, 1, 1, 1, 1)
Prof.Lucia  <- c(0, 1, 1, 0, 0, 0, 0, 1, 1, 0, 1, 1, 1, 1, 1)
Prof.Luis   <- c(0, 1, 1, 0, 0, 0, 0, 1, 1, 0, 1, 1, 1, 1, 1)
Prof.Teresa <- c(0, 1, 1, 0, 0, 0, 0, 0, 1, 1, 1, 1, 1, 1, 1)

# Build incidence matrix as a data frame
incidence_df <- data.frame(
  Prof.Ana, Prof.Sonia, Prof.Leonel, Prof.Sandra, Prof.Iola,
  Prof.Carlos, Prof.Artur, Prof.Lucia, Prof.Luis, Prof.Teresa
)

rownames(incidence_df) <- c(
  "Adriana", "Beatriz", "Tomas", "David", "Joao",
  "Rui", "Fabio", "Jose", "Cristian", "Maria",
  "Juliana", "Diana", "Catarina", "Ines", "Diogo"
)

cat("Incidence matrix (students x professors):\n")
print(incidence_df)


# =============================================================================
# 1. Build Bipartite Graph from Incidence Matrix
# =============================================================================

bn <- graph.incidence(incidence_df)
cat("\nBipartite network summary:\n")
print(bn)

cat("\nIncidence matrix from graph:\n")
print(get.incidence(bn))

# Plot the bipartite network
# Circles = students (blue), Squares = professors (red)
shapes <- c("circle", "square")
colors <- c("blue", "red")

plot(bn,
     vertex.color = colors[V(bn)$type + 1],
     vertex.shape = shapes[V(bn)$type + 1],
     vertex.size = 12,
     vertex.label.degree = -pi / 2,
     vertex.label.dist = 1.2,
     vertex.label.cex = 0.9,
     main = "Bipartite Network: Students and Professors")


# =============================================================================
# 2. Build from Edge List (alternative construction for verification)
# =============================================================================

edge_list <- data.frame(rbind(
  # Prof. Ana's students
  c("Prof.Ana", "Adriana"), c("Prof.Ana", "Beatriz"), c("Prof.Ana", "Tomas"),
  c("Prof.Ana", "Rui"), c("Prof.Ana", "Fabio"), c("Prof.Ana", "Jose"),
  c("Prof.Ana", "Cristian"), c("Prof.Ana", "Juliana"), c("Prof.Ana", "Diana"),
  c("Prof.Ana", "Catarina"), c("Prof.Ana", "Ines"), c("Prof.Ana", "Diogo"),

  # Prof. Sonia's students
  c("Prof.Sonia", "Adriana"), c("Prof.Sonia", "Beatriz"), c("Prof.Sonia", "Tomas"),
  c("Prof.Sonia", "Rui"), c("Prof.Sonia", "David"), c("Prof.Sonia", "Joao"),
  c("Prof.Sonia", "Cristian"), c("Prof.Sonia", "Juliana"), c("Prof.Sonia", "Diana"),
  c("Prof.Sonia", "Catarina"), c("Prof.Sonia", "Ines"), c("Prof.Sonia", "Diogo"),

  # Prof. Leonel's students
  c("Prof.Leonel", "Adriana"), c("Prof.Leonel", "Beatriz"), c("Prof.Leonel", "Tomas"),
  c("Prof.Leonel", "Rui"), c("Prof.Leonel", "David"), c("Prof.Leonel", "Joao"),
  c("Prof.Leonel", "Jose"), c("Prof.Leonel", "Cristian"), c("Prof.Leonel", "Juliana"),
  c("Prof.Leonel", "Diana"), c("Prof.Leonel", "Catarina"), c("Prof.Leonel", "Ines"),
  c("Prof.Leonel", "Diogo"),

  # Prof. Sandra's students
  c("Prof.Sandra", "Adriana"), c("Prof.Sandra", "Beatriz"), c("Prof.Sandra", "Tomas"),
  c("Prof.Sandra", "Rui"), c("Prof.Sandra", "Joao"), c("Prof.Sandra", "Fabio"),
  c("Prof.Sandra", "Cristian"), c("Prof.Sandra", "Maria"), c("Prof.Sandra", "Juliana"),
  c("Prof.Sandra", "Diana"), c("Prof.Sandra", "Catarina"), c("Prof.Sandra", "Ines"),
  c("Prof.Sandra", "Diogo"),

  # Prof. Iola's students
  c("Prof.Iola", "Beatriz"), c("Prof.Iola", "Tomas"), c("Prof.Iola", "Rui"),
  c("Prof.Iola", "Joao"), c("Prof.Iola", "Fabio"), c("Prof.Iola", "Jose"),
  c("Prof.Iola", "Cristian"), c("Prof.Iola", "Maria"), c("Prof.Iola", "Juliana"),
  c("Prof.Iola", "Diana"), c("Prof.Iola", "Catarina"), c("Prof.Iola", "Ines"),
  c("Prof.Iola", "Diogo"),

  # Prof. Carlos's students
  c("Prof.Carlos", "Beatriz"), c("Prof.Carlos", "Tomas"), c("Prof.Carlos", "Rui"),
  c("Prof.Carlos", "Joao"), c("Prof.Carlos", "Fabio"), c("Prof.Carlos", "Jose"),
  c("Prof.Carlos", "Cristian"), c("Prof.Carlos", "Maria"), c("Prof.Carlos", "Juliana"),
  c("Prof.Carlos", "Diana"), c("Prof.Carlos", "Catarina"), c("Prof.Carlos", "Ines"),
  c("Prof.Carlos", "Diogo"),

  # Prof. Artur's students
  c("Prof.Artur", "Beatriz"), c("Prof.Artur", "Tomas"), c("Prof.Artur", "Joao"),
  c("Prof.Artur", "Jose"), c("Prof.Artur", "Cristian"), c("Prof.Artur", "Maria"),
  c("Prof.Artur", "Juliana"), c("Prof.Artur", "Diana"), c("Prof.Artur", "Catarina"),
  c("Prof.Artur", "Ines"), c("Prof.Artur", "Diogo"),

  # Prof. Lucia's students
  c("Prof.Lucia", "Beatriz"), c("Prof.Lucia", "Tomas"), c("Prof.Lucia", "Jose"),
  c("Prof.Lucia", "Cristian"), c("Prof.Lucia", "Juliana"), c("Prof.Lucia", "Diana"),
  c("Prof.Lucia", "Catarina"), c("Prof.Lucia", "Ines"), c("Prof.Lucia", "Diogo"),

  # Prof. Luis's students
  c("Prof.Luis", "Beatriz"), c("Prof.Luis", "Tomas"), c("Prof.Luis", "Jose"),
  c("Prof.Luis", "Cristian"), c("Prof.Luis", "Juliana"), c("Prof.Luis", "Diana"),
  c("Prof.Luis", "Catarina"), c("Prof.Luis", "Ines"), c("Prof.Luis", "Diogo"),

  # Prof. Teresa's students
  c("Prof.Teresa", "Beatriz"), c("Prof.Teresa", "Tomas"), c("Prof.Teresa", "Cristian"),
  c("Prof.Teresa", "Maria"), c("Prof.Teresa", "Juliana"), c("Prof.Teresa", "Diana"),
  c("Prof.Teresa", "Catarina"), c("Prof.Teresa", "Ines"), c("Prof.Teresa", "Diogo")
))

bn2 <- graph.data.frame(edge_list, directed = FALSE)

# Verify both construction methods yield equivalent networks
cat("\nBoth construction methods produce same density:",
    graph.density(bn) == graph.density(bn2), "\n")


# =============================================================================
# 3. Bipartite Projections
# =============================================================================

# Project the bipartite network onto two one-mode networks
projections <- bipartite.projection(bn)

student_net  <- projections$proj1   # student-student (shared professors)
professor_net <- projections$proj2  # professor-professor (shared students)

# Weighted adjacency matrix: students connected by number of shared professors
cat("\nStudent-Student Adjacency Matrix (weights = shared professors):\n")
print(get.adjacency(student_net, sparse = FALSE, attr = "weight"))

# Weighted adjacency matrix: professors connected by number of shared students
cat("\nProfessor-Professor Adjacency Matrix (weights = shared students):\n")
print(get.adjacency(professor_net, sparse = FALSE, attr = "weight"))


# =============================================================================
# 4. Visualization of Projections
# =============================================================================

op <- par(mfrow = c(1, 2))

plot(student_net,
     vertex.color = "green",
     vertex.shape = "circle",
     main = "Student-Student Projection")

plot(professor_net,
     vertex.color = "red",
     vertex.shape = "square",
     main = "Professor-Professor Projection")

par(op)
