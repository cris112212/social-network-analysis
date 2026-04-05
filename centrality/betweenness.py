# Copyright (c) 2026 cris112212. MIT License — see LICENSE.
"""
Betweenness Centrality - Custom Implementation
===============================================
Computes betweenness centrality for each vertex in an undirected graph
by counting geodesics (shortest paths) that pass through each node.

Betweenness centrality of vertex v:
    C_B(v) = sum_{s < t} [ g_{st}(v) / g_{st} ]

where g_{st} is the number of shortest paths from s to t,
and g_{st}(v) is the number of those paths passing through v.
"""


def build_graph(edges):
    """Extract sorted unique vertices and adjacency info from an edge list.

    Parameters
    ----------
    edges : list of [str, str]
        Edge list where each element is a pair of vertex labels.

    Returns
    -------
    vertices : list of str
        Sorted list of unique vertex labels.
    edges : list of [str, str]
        The original edge list (unchanged).
    """
    vertex_set = set()
    for u, v in edges:
        vertex_set.add(u)
        vertex_set.add(v)
    return sorted(vertex_set), edges


def neighborhood(vertex, edges):
    """Return the neighbors of a vertex.

    Parameters
    ----------
    vertex : str
        The vertex whose neighbors to find.
    edges : list of [str, str]
        Edge list of the graph.

    Returns
    -------
    neighbors : list of [str, str]
        List of [vertex, neighbor] pairs.
    """
    neighbors = []
    for u, v in edges:
        if vertex == u:
            neighbors.append([u, v])
        elif vertex == v:
            neighbors.append([vertex, u])
    return neighbors


def shortest_paths(i, j, edges, vertices):
    """Find all shortest paths between vertices i and j.

    Uses BFS-like expansion up to path length 3 to enumerate geodesics.

    Parameters
    ----------
    i, j : str
        Source and target vertex labels (requires i < j lexicographically).
    edges : list of [str, str]
        Edge list of the graph.
    vertices : list of str
        All vertex labels.

    Returns
    -------
    count : int
        Number of shortest paths (geodesics) between i and j.
    paths : list of list
        The actual shortest paths as sequences of vertex labels.
    """
    if i == j:
        return 0, []

    if i not in vertices or j not in vertices:
        raise ValueError(f"Invalid vertices: {i}, {j}")

    if int(i) >= int(j):
        raise ValueError(f"Require i < j, got i={i}, j={j}")

    # Check for direct edge (distance 1)
    if [i, j] in edges:
        return 1, [[i, j]]

    # Check for paths of length 2 (through one intermediate vertex)
    count = 0
    paths = []
    for neighbor in neighborhood(i, edges):
        for u, v in edges:
            if neighbor[1] in [u, v] and j in [u, v]:
                count += 1
                paths.append([i, neighbor[1], j])

    # If no paths of length 2, check length 3
    if count == 0:
        for ni in neighborhood(i, edges):
            for nj in neighborhood(j, edges):
                for nx in neighborhood(nj[1], edges):
                    if ni[1] == nx[1] and nx[0] == nj[1]:
                        count += 1
                        paths.append([i, ni[1], nx[0], j])

    return count, paths


def geodesics_through(i, j, v, edges, vertices):
    """Count shortest paths between i and j that pass through vertex v.

    Parameters
    ----------
    i, j : str
        Source and target vertices.
    v : str
        The intermediate vertex to check.
    edges : list of [str, str]
        Edge list of the graph.
    vertices : list of str
        All vertex labels.

    Returns
    -------
    count : int
        Number of geodesics from i to j passing through v.
    """
    if v not in vertices:
        raise ValueError(f"Invalid vertex: {v}")

    # Endpoints do not count as intermediate
    if v == i or v == j:
        return 0

    _, paths = shortest_paths(i, j, edges, vertices)
    return sum(1 for path in paths if v in path)


def betweenness_partial(i, j, v, edges, vertices):
    """Compute the partial betweenness contribution of the (i, j) pair to v.

    Returns g_{ij}(v) / g_{ij}.

    Parameters
    ----------
    i, j : str
        Source and target vertices.
    v : str
        The vertex whose betweenness contribution to compute.
    edges : list of [str, str]
        Edge list of the graph.
    vertices : list of str
        All vertex labels.

    Returns
    -------
    float
        Fraction of (i, j) geodesics passing through v.
    """
    total_geodesics, _ = shortest_paths(i, j, edges, vertices)
    if total_geodesics == 0:
        return 0.0
    through_v = geodesics_through(i, j, v, edges, vertices)
    return through_v / total_geodesics


def betweenness_centrality(v, edges, vertices):
    """Compute the betweenness centrality of vertex v.

    C_B(v) = sum_{s < t} g_{st}(v) / g_{st}

    Parameters
    ----------
    v : str
        The vertex to compute centrality for.
    edges : list of [str, str]
        Edge list of the graph.
    vertices : list of str
        All vertex labels.

    Returns
    -------
    float
        Betweenness centrality of v.
    """
    cb = 0.0
    for s in vertices:
        for t in vertices:
            if s < t:
                cb += betweenness_partial(s, t, v, edges, vertices)
    return cb


# --- Example graph ---
EDGES = [
    ["1", "2"], ["1", "3"], ["1", "4"], ["1", "6"], ["1", "9"],
    ["2", "4"], ["3", "4"], ["3", "5"], ["3", "6"], ["4", "5"],
    ["4", "6"], ["5", "6"], ["5", "7"], ["6", "7"], ["6", "8"],
    ["7", "8"],
]


if __name__ == "__main__":
    vertices, edges = build_graph(EDGES)
    n = len(vertices)
    m = len(edges)

    print(f"Graph: {n} vertices, {m} edges")
    print(f"Vertices: {vertices}\n")

    print("Betweenness centrality:")
    for v in vertices:
        cb = betweenness_centrality(v, edges, vertices)
        print(f"  C_B({v}): {cb:.4f}")
