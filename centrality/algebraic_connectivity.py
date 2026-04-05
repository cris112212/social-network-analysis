# Copyright (c) 2026 cris112212. MIT License — see LICENSE.
"""
Algebraic Connectivity and Laplacian Spectrum
==============================================
Computes the graph Laplacian matrix L = D - A and its spectrum.
The second-smallest eigenvalue of L (the Fiedler value) measures
the algebraic connectivity of the graph -- a key indicator of
how well-connected the network is.

Also computes connectivity centrality for each vertex: the change in
algebraic connectivity when a vertex is removed.
"""

import numpy as np
from numpy.linalg import eigvals


def build_adjacency_matrix(edges, n):
    """Build a symmetric adjacency matrix from an edge list.

    Parameters
    ----------
    edges : list of [str, str]
        Edge list with string vertex labels (1-indexed).
    n : int
        Number of vertices.

    Returns
    -------
    A : numpy.ndarray
        n x n symmetric adjacency matrix.
    """
    A = np.zeros((n, n))
    for u, v in edges:
        i, j = int(u) - 1, int(v) - 1
        A[i][j] = 1
        A[j][i] = 1
    return A


def degree_of(vertex, edges):
    """Compute the degree of a vertex.

    Parameters
    ----------
    vertex : str
        Vertex label.
    edges : list of [str, str]
        Edge list of the graph.

    Returns
    -------
    int
        Degree of the vertex.
    """
    return sum(1 for e in edges if vertex in e)


def degree_sequence(vertices, edges):
    """Compute the degree sequence of the graph.

    Parameters
    ----------
    vertices : list of str
        Vertex labels.
    edges : list of [str, str]
        Edge list.

    Returns
    -------
    list of int
        Degree of each vertex.
    """
    return [degree_of(v, edges) for v in vertices]


def laplacian_matrix(A, vertices, edges):
    """Compute the graph Laplacian L = D - A.

    Parameters
    ----------
    A : numpy.ndarray
        Adjacency matrix.
    vertices : list of str
        Vertex labels.
    edges : list of [str, str]
        Edge list.

    Returns
    -------
    L : numpy.ndarray
        Laplacian matrix.
    """
    D = np.diag(degree_sequence(vertices, edges))
    return D - A


def algebraic_connectivity(A, vertices, edges):
    """Compute algebraic connectivity (Fiedler value).

    The algebraic connectivity is the second-smallest eigenvalue of the
    Laplacian matrix. A larger value indicates a more connected graph.

    Parameters
    ----------
    A : numpy.ndarray
        Adjacency matrix.
    vertices : list of str
        Vertex labels.
    edges : list of [str, str]
        Edge list.

    Returns
    -------
    float
        The Fiedler value (second-smallest eigenvalue of L).
    """
    L = laplacian_matrix(A, vertices, edges)
    eigs = np.sort(np.round(eigvals(L).real, decimals=2))
    return eigs[1]  # second-smallest eigenvalue


def connectivity_centrality(vertex, vertices, edges, alpha_G):
    """Compute the connectivity centrality of a vertex.

    Measures how much the algebraic connectivity decreases when the
    vertex is removed from the graph.

    Parameters
    ----------
    vertex : str
        Vertex to remove.
    vertices : list of str
        All vertex labels.
    edges : list of [str, str]
        Edge list.
    alpha_G : float
        Algebraic connectivity of the original graph.

    Returns
    -------
    float
        Connectivity centrality: alpha(G) - alpha(G - v).
    """
    # Remove vertex and its incident edges
    reduced_vertices = [v for v in vertices if v != vertex]
    reduced_edges = [e for e in edges if vertex not in e]
    n_reduced = len(reduced_vertices)

    A_reduced = build_adjacency_matrix(reduced_edges, n_reduced)
    alpha_reduced = algebraic_connectivity(A_reduced, reduced_vertices, reduced_edges)

    return alpha_G - alpha_reduced


# --- Example graph ---
EDGES = [
    ["1", "2"], ["1", "3"], ["1", "4"], ["1", "6"], ["1", "9"],
    ["2", "4"], ["3", "4"], ["3", "5"], ["3", "6"], ["4", "5"],
    ["4", "6"], ["5", "6"], ["5", "7"], ["6", "7"], ["6", "8"],
    ["7", "8"],
]


if __name__ == "__main__":
    # Build graph
    vertex_set = set()
    for u, v in EDGES:
        vertex_set.add(u)
        vertex_set.add(v)
    vertices = sorted(vertex_set)
    n = len(vertices)

    A = build_adjacency_matrix(EDGES, n)

    # Compute Laplacian spectrum
    L = laplacian_matrix(A, vertices, EDGES)
    spectrum = np.sort(np.round(eigvals(L).real, decimals=2))[::-1]
    print("Laplacian spectrum (descending):")
    print(spectrum)

    # Algebraic connectivity
    alpha_G = algebraic_connectivity(A, vertices, EDGES)
    print(f"\nAlgebraic connectivity (Fiedler value): {alpha_G}")

    # Degree sequence
    print(f"\nDegree sequence: {degree_sequence(vertices, EDGES)}")

    # Connectivity centrality for each vertex
    print("\nConnectivity centrality (change in algebraic connectivity):")
    for v in vertices:
        cc = connectivity_centrality(v, vertices, EDGES, alpha_G)
        print(f"  c_conn({v}): {cc:.4f}")
