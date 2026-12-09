#include <stdio.h>
#include <stdlib.h>
#include <string.h>

struct Node {
    char name[50];
    struct Node *left, *right;
};

struct Node* createNode(char *name) {
    struct Node *n = (struct Node*)malloc(sizeof(struct Node));
    strcpy(n->name, name);
    n->left = n->right = NULL;
    return n;
}

struct Node* insert(struct Node *root, char *name) {
    if (root == NULL)
        return createNode(name);
    if (strcmp(name, root->name) < 0)
        root->left = insert(root->left, name);
    else if (strcmp(name, root->name) > 0)
        root->right = insert(root->right, name);
    return root;
}

void preorder(struct Node *root) {
    if (root) {
        printf("%s ", root->name);
        preorder(root->left);
        preorder(root->right);
    }
}
void inorder(struct Node *root) {
    if (root) {
        inorder(root->left);
        printf("%s ", root->name);
        inorder(root->right);
    }
}

void postorder(struct Node *root) {
    if (root) {
        postorder(root->left);
        postorder(root->right);
        printf("%s ", root->name);
    }
}

int search(struct Node *root, char *name) {
    if (root == NULL)
        return 0;
    int c = strcmp(name, root->name);
    if (c == 0)
        return 1;
    if (c < 0)
        return search(root->left, name);
    return search(root->right, name);
}

int main() {
    struct Node *root = NULL;
    int i, n;
    char name[50], key[50];

    printf("Enter number of names: ");
    scanf("%d", &n);

    for (i = 0; i < n; i++) {
        printf("Enter name %d: ", i + 1);
        scanf("%49s", name);
        root = insert(root, name);
    }

    printf("\nInorder: ");
    inorder(root);
    printf("\nPreorder: ");
    preorder(root);
    printf("\nPostorder: ");
    postorder(root);

    printf("\n\nEnter name to search: ");
    scanf("%49s", key);
    printf(search(root, key) ? "Found\n" : "Not found\n");

    return 0;
}
