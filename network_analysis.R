# Copyright (c) 2026 cris112212. MIT License — see LICENSE.
# =============================================================================
# Social Network Analysis - Graph Metrics and Community Detection
# =============================================================================
# Analyzes a social network of 15 university students connected through shared
# professors. Computes graph metrics, detects cohesive subgroups, and compares
# community detection algorithms.
# =============================================================================

library(igraph)

# --- Build the student social network ---
# Nodes: 15 students (2-letter abbreviations)
# Edges: students share at least one professor
# Cliques represent groups of students who all share a common professor

g <- graph.formula(
  DA:JO:ZE:RU -- DA:JO:ZE:RU,
  CR:MA:DI:CA -- CR:MA:DI:CA,
  CR:AD:FA:RU -- CR:AD:FA:RU,
  CA - TO - DO - CA,
  IN - JU - BE - IN,
  ZE - FA,
  ZE - CR,
  ZE - DI,
  ZE - CA,
  AD - CA,
  AD - DI
)

cat("Vertices:", V(g)$name, "\n")


# =============================================================================
# 1. Graph Metrics
# =============================================================================

# Degree of each vertex
deg <- degree(g)
cat("\nDegree sequence:\n")
print(deg)

# Number of triangles each vertex participates in
cat("\nTriangles per vertex:\n")
print(adjacent.triangles(g))

# Total number of triangles in the graph
num_triangles <- length(triangles(g)) / 3
cat("\nTotal triangles:", num_triangles, "\n")

# Number of triples centered at each vertex: C(degree, 2)
triples <- deg * (deg - 1) / 2
cat("\nTriples per vertex:\n")
print(triples)

# Global transitivity (fraction of closed triples)
cat("\nTransitivity (global):", transitivity(g), "\n")

# Local clustering coefficient per vertex
local_cc <- adjacent.triangles(g) / triples
cat("\nLocal clustering coefficients:\n")
print(local_cc)

# Average clustering coefficient
avg_cc <- (1 / length(V(g))) * sum(adjacent.triangles(g) / triples)
cat("\nAverage clustering coefficient:", avg_cc, "\n")

# Visualize graph with triangle counts as vertex labels
plot(g, vertex.label = adjacent.triangles(g),
     main = "Student Network (labels = triangle count)")

# Edge connectivity and density
cat("\nEdge connectivity:", edge_connectivity(g), "\n")
cat("Edge density:", edge_density(g), "\n")

# Shortest paths from selected vertices
cat("\nShortest paths from DA:\n")
print(all_shortest_paths(g, "DA"))

cat("\nShortest paths from IN:\n")
print(all_shortest_paths(g, "IN"))

# Number of simple paths from TO
n_paths_TO <- length(all_simple_paths(g, "TO"))
cat("\nNumber of simple paths from TO:", n_paths_TO, "\n")


# =============================================================================
# 2. Cohesive Subgroups - Cliques
# =============================================================================

# All cliques of size >= 3
cat("\nCliques of size >= 3:\n")
print(cliques(g, min = 3))

# Maximal cliques (not contained in any larger clique)
cat("\nMaximal cliques:\n")
print(maximal.cliques(g))

# Clique number (size of the largest clique)
cat("\nClique number:", clique.number(g), "\n")

# All largest cliques
cat("\nLargest cliques:\n")
print(largest.cliques(g))

# Plot a subgraph induced by one of the largest cliques
g_clique <- induced.subgraph(graph = g, vids = largest.cliques(g)[[3]])
plot(g_clique, main = "Largest Clique Subgraph")


# =============================================================================
# 3. K-Core Decomposition
# =============================================================================

core <- coreness(g)
cat("\nCoreness values:\n")
print(core)
cat("\nCoreness distribution:\n")
print(table(core))
cat("Maximum coreness:", max(core), "\n")

# Plot the full network colored by k-core membership
core_colors <- rainbow(max(core))
plot(g, vertex.color = core_colors[core],
     main = "Network Colored by K-Core")

# Extract subgraphs for individual k-core layers
g_k2 <- induced.subgraph(graph = g, vids = which(core < 3))
g_k3 <- induced.subgraph(graph = g, vids = which(core == 3))
g_k4 <- induced.subgraph(graph = g, vids = which(core > 3))
g_k5 <- induced.subgraph(graph = g, vids = which(core > 4))
g_k3plus <- induced.subgraph(graph = g, vids = which(core > 2))

op <- par(mfrow = c(3, 2), mar = c(3, 0, 2, 0))
plot(g, main = "All K-Cores", vertex.color = core_colors[core])
plot(g_k2, main = "2-Cores")
plot(g_k3, main = "3-Cores")
plot(g_k4, main = "4-Cores")
plot(g_k5, main = "K-Cores > 4")
plot(g_k3plus, main = "K-Cores > 2", vertex.color = core_colors[core])
par(op)


# =============================================================================
# 4. Modularity - Manual Group Assignments
# =============================================================================

# Five candidate group partitions for modularity comparison
V(g)$grp_1 <- c(1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 3, 3, 4, 4, 4)
V(g)$grp_2 <- c(1, 1, 2, 1, 2, 2, 2, 3, 2, 2, 3, 3, 4, 4, 4)
V(g)$grp_3 <- c(1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 3, 3, 4, 4, 4)
V(g)$grp_4 <- c(1, 1, 1, 1, 1, 2, 2, 2, 2, 1, 3, 3, 4, 4, 4)
V(g)$grp_5 <- c(1, 1, 1, 1, 2, 2, 2, 2, 2, 1, 3, 3, 3, 3, 3)

cat("\nModularity scores for manual partitions:\n")
cat("  Group 1:", modularity(g, V(g)$grp_1), "\n")
cat("  Group 2:", modularity(g, V(g)$grp_2), "\n")
cat("  Group 3:", modularity(g, V(g)$grp_3), "\n")
cat("  Group 4:", modularity(g, V(g)$grp_4), "\n")
cat("  Group 5:", modularity(g, V(g)$grp_5), "\n")


# =============================================================================
# 5. Community Detection Algorithms
# =============================================================================

# Walktrap (random walks)
cw <- cluster_walktrap(g)
cat("\nWalktrap - membership:", membership(cw), "\n")
cat("Walktrap - modularity:", modularity(cw), "\n")

# Edge Betweenness
ceb <- cluster_edge_betweenness(g)
cat("\nEdge Betweenness - membership:", membership(ceb), "\n")
cat("Edge Betweenness - modularity:", modularity(ceb), "\n")

# Fast Greedy
cfg <- cluster_fast_greedy(g)
cat("\nFast Greedy - membership:", membership(cfg), "\n")
cat("Fast Greedy - modularity:", modularity(cfg), "\n")

# Label Propagation
clp <- cluster_label_prop(g)
cat("\nLabel Propagation - membership:", membership(clp), "\n")
cat("Label Propagation - modularity:", modularity(clp), "\n")

# Leading Eigenvector
cle <- cluster_leading_eigen(g)
cat("\nLeading Eigenvector - membership:", membership(cle), "\n")
cat("Leading Eigenvector - modularity:", modularity(cle), "\n")

# Optimal (exact, slow for large graphs)
co <- cluster_optimal(g)
cat("\nOptimal - membership:", membership(co), "\n")
cat("Optimal - modularity:", modularity(co), "\n")

# Comparative visualization of all community detection results
op <- par(mfrow = c(3, 2), mar = c(3, 0, 2, 0))
plot(cw, g, vertex.label = V(g)$name, main = "Walktrap")
plot(ceb, g, vertex.label = V(g)$name, main = "Edge Betweenness")
plot(cfg, g, vertex.label = V(g)$name, main = "Fast Greedy")
plot(clp, g, vertex.label = V(g)$name, main = "Label Propagation")
plot(cle, g, vertex.label = V(g)$name, main = "Leading Eigenvector")
plot(co, g, vertex.label = V(g)$name, main = "Optimal")
par(op)
