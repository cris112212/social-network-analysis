# Copyright (c) 2026 cris112212. MIT License — see LICENSE.
"""
Spectral Analysis of a Social Network
======================================
Computes eigenvalues and eigenvectors of the adjacency matrix for the
15-student academic social network. Uses the Perron-Frobenius theorem
to derive eigenvector centrality from the dominant eigenvalue.
"""

import numpy as np
from numpy.linalg import eig, norm

# Adjacency matrix for the 15-student social network
# Rows/columns: DA, JO, ZE, RU, CR, MA, DI, CA, AD, FA, TO, DO, IN, JU, BE
ADJACENCY_MATRIX = np.array([
    [0, 0, 1, 1, 0, 1, 0, 1, 0, 0, 0, 0, 0, 1, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0, 0, 0],
    [1, 0, 0, 1, 0, 1, 1, 0, 0, 0, 1, 0, 1, 0, 1],
    [1, 0, 1, 0, 0, 1, 0, 1, 0, 0, 1, 0, 1, 1, 0],
    [0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 1, 0, 0, 1, 0],
    [1, 0, 1, 1, 0, 0, 0, 0, 0, 0, 1, 0, 1, 0, 0],
    [0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1],
    [1, 0, 0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0],
    [0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0],
    [0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 1, 0, 0, 1, 0],
    [0, 0, 1, 1, 1, 1, 0, 1, 0, 1, 0, 0, 0, 1, 0],
    [0, 1, 0, 0, 0, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0],
    [0, 0, 1, 1, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0, 0],
    [1, 0, 0, 1, 1, 0, 0, 1, 0, 1, 1, 0, 0, 0, 0],
    [0, 0, 1, 0, 0, 0, 1, 0, 0, 0, 0, 0, 0, 0, 0],
])

VERTEX_LABELS = [
    "DA", "JO", "ZE", "RU", "CR", "MA", "DI", "CA", "AD", "FA",
    "TO", "DO", "IN", "JU", "BE"
]


def compute_eigendecomposition(A):
    """Compute eigenvalues and eigenvectors of a square matrix.

    Parameters
    ----------
    A : numpy.ndarray
        Square adjacency matrix.

    Returns
    -------
    eigenvalues : numpy.ndarray
        Array of eigenvalues.
    eigenvectors : numpy.ndarray
        Matrix whose columns are the corresponding eigenvectors.
    """
    eigenvalues, eigenvectors = eig(A)
    return eigenvalues, eigenvectors


def eigenvector_centrality(A):
    """Compute eigenvector centrality using the Perron-Frobenius theorem.

    The centrality of each node is proportional to the component of the
    eigenvector associated with the largest (dominant) eigenvalue,
    normalized to unit length.

    Parameters
    ----------
    A : numpy.ndarray
        Symmetric adjacency matrix.

    Returns
    -------
    centrality : numpy.ndarray
        Normalized eigenvector centrality for each vertex.
    spectral_radius : float
        The dominant eigenvalue (spectral radius).
    """
    eigenvalues, eigenvectors = eig(A)

    # Find the index of the dominant eigenvalue
    dominant_idx = np.argmax(np.abs(eigenvalues))
    spectral_radius = eigenvalues[dominant_idx].real

    # The corresponding eigenvector (Perron-Frobenius vector)
    pf_vector = eigenvectors[:, dominant_idx].real

    # Normalize to unit vector
    centrality = pf_vector / norm(pf_vector)

    return centrality, spectral_radius


if __name__ == "__main__":
    # Full eigendecomposition
    eigenvalues, eigenvectors = compute_eigendecomposition(ADJACENCY_MATRIX)

    print("Eigenvalues:")
    print(np.round(eigenvalues.real, 4))

    print("\nEigenvectors (columns):")
    print(np.round(eigenvectors.real, 4))

    # Eigenvector centrality
    centrality, rho = eigenvector_centrality(ADJACENCY_MATRIX)

    print(f"\nSpectral radius (dominant eigenvalue): {rho:.4f}")
    print("\nEigenvector centrality:")
    for label, c in zip(VERTEX_LABELS, centrality):
        print(f"  {label}: {c:.4f}")
