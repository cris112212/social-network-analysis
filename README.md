# Social Network Analysis

A computational tool for analyzing the structure of a social network derived from academic relationships. The network models 15 university students connected through shared professors, using graph theory metrics, centrality measures, community detection, and spectral analysis.

## Network Description

The social network consists of 15 students enrolled in a master's program. Two students are connected if they share at least one professor. The underlying bipartite structure (10 professors, 15 students) is projected into a one-mode student-student network for analysis.

## Methods

### Graph Metrics (`network_analysis.R`)
- **Degree distribution** and vertex-level statistics
- **Triangle counting** and local/global clustering coefficients
- **Transitivity** (global clustering coefficient)
- **K-core decomposition** with layered visualization
- **Clique detection** -- maximal cliques and clique number

### Community Detection (`network_analysis.R`)
Six algorithms compared by modularity score:
- Walktrap (random walks)
- Edge Betweenness
- Fast Greedy (modularity optimization)
- Label Propagation
- Leading Eigenvector
- Optimal (exact modularity maximization)

### Bipartite Network (`bipartite_network.R`)
- Construction of the two-mode professor-student network from an incidence matrix
- Bipartite projection into student-student and professor-professor one-mode networks
- Weighted adjacency matrices where edge weights represent the number of shared affiliations

### Centrality Measures (`centrality/`)
- **Eigenvector centrality** via the Perron-Frobenius theorem (`spectral_analysis.py`)
- **Betweenness centrality** with custom geodesic counting (`betweenness.py`)
- **Algebraic connectivity** from the Laplacian spectrum / Fiedler value (`algebraic_connectivity.py`)

## Key Findings

| Metric | Value |
|---|---|
| Average clustering coefficient | 0.803 |
| Global transitivity | 0.803 |
| Maximal cliques | 8 |
| Clique number (largest clique size) | 4 |
| Maximum k-core | 5 |
| Best modularity (Optimal) | Highest among 6 algorithms |

The network exhibits a high clustering coefficient, reflecting tight-knit groups of students who share multiple professors. Community detection consistently identifies 3--4 communities aligned with the underlying course enrollment structure.

## Tech Stack

- **R** with [igraph](https://igraph.org/r/) -- graph construction, metrics, community detection, visualization
- **Python** with [NumPy](https://numpy.org/) -- spectral analysis, custom centrality implementations

## How to Run

### R Analysis

```bash
# Install dependencies
Rscript requirements.R

# Run main network analysis
Rscript network_analysis.R

# Run bipartite network analysis
Rscript bipartite_network.R
```

### Python Centrality Measures

```bash
# Install dependencies
pip install -r requirements.txt

# Spectral analysis and eigenvector centrality
python centrality/spectral_analysis.py

# Betweenness centrality
python centrality/betweenness.py

# Algebraic connectivity
python centrality/algebraic_connectivity.py
```

## Project Structure

```
social-network-analysis/
  network_analysis.R           # Graph metrics, k-cores, cliques, community detection
  bipartite_network.R          # Bipartite professor-student network and projections
  centrality/
    spectral_analysis.py       # Eigenvalue decomposition and eigenvector centrality
    betweenness.py             # Custom betweenness centrality implementation
    algebraic_connectivity.py  # Laplacian spectrum and Fiedler value
  requirements.R               # R package dependencies
  requirements.txt             # Python package dependencies
```
