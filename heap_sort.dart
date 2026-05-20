final ques = [44, 6, 89, 21, 99, 7, 65, 34, 56, 33, 20, 78];
// final ques = [44, 6, 89, 21, 99, 7];

class Tree {
  List<TreeNode> nodes = [];
  List<int> sortedArray = [];

  Tree();

  TreeNode get LeftMost {
    TreeNode node = this.nodes[0];
    while (node.leftChild != null) node = node.leftChild!;
    return node;
  }

  TreeNode get root {
    return this.nodes.first;
  }

  TreeNode parent(TreeNode child) {
    return this.nodes.firstWhere(
        (node) => node.leftChild == child || node.rightChild == child);
  }

  void buildTree(List<int> unsortedArray) {
    final length = unsortedArray.length;
    for (int i = 0; i < length; i++) {
      this.nodes.add(TreeNode(unsortedArray[i]));
    }
    printTree();
    for (int i = 0; i < (length - 1) / 2; i++) {
      if (2 * i + 1 >= length) break;
      this.nodes[i].leftChild = this.nodes[2 * i + 1];
      if (2 * i + 2 >= length) break;
      this.nodes[i].rightChild = this.nodes[2 * i + 2];
    }
  }

  void swap(TreeNode node1, TreeNode node2) {
    final temp = node1.value;
    node1.value = node2.value;
    node2.value = temp;
  }

  void sortTreeWithMinHeap() {
    void heapify(TreeNode rootNode) {
      if (rootNode.leftChild != null &&
          rootNode.leftChild!.value < rootNode.value) {
        swap(rootNode, rootNode.leftChild!);
        heapify(rootNode.leftChild!);
      }
      if (rootNode.rightChild != null &&
          rootNode.rightChild!.value < rootNode.value) {
        swap(rootNode, rootNode.rightChild!);
        heapify(rootNode.rightChild!);
      }
    }

    buildMinHeap(TreeNode parentNode) {
      // Here, the parent node is the parent of all subtrees that are heapified.
      heapify(parentNode);
      if (parentNode != this.root && parent(parentNode).rightChild != null) {
        heapify(parent(parentNode).rightChild!);
        buildMinHeap(parent(parentNode));
      }
    }

    void removeFromTree() {
      final lastNode = this.nodes.last;
      swap(this.root, lastNode);
      sortedArray.insert(0, lastNode.value);
      final parentNode = parent(lastNode);
      parentNode.leftChild == lastNode
          ? parentNode.leftChild = null
          : parentNode.rightChild = null;
      this.nodes.removeLast();
    }

    while (this.nodes.length > 1) {
      buildMinHeap(parent(this.LeftMost));
      printTree();
      removeFromTree();
    }
    sortedArray.insert(0, this.nodes[0].value);
    print(sortedArray);
  }

  void printTree() {
    List<int> arrayRep = [];
    for (int i = 0; i < this.nodes.length; i++) {
      arrayRep.add(this.nodes[i].value);
    }
    print(arrayRep);
  }
}

class TreeNode {
  int value;
  TreeNode? leftChild;
  TreeNode? rightChild;
  TreeNode(this.value);

  @override
  String toString() {
    return 'Node - ${this.value}, leftChild: ${this.leftChild?.value}, rightChild: ${this.rightChild?.value}';
  }
}

void main() {
  final tree = Tree();
  tree.buildTree(ques);
  tree.sortTreeWithMinHeap();
}
