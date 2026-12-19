#include <stdio.h>

int count_key(const int a[], int n, int key) {
    int count = 0;
    for (int i = 0; i < n; i++)
        if (a[i] == key) count++;
    return count;
}

int first_key(const int a[], int n, int key) {
    for (int i = 0; i < n; i++)
        if (a[i] == key) return i;
    return -1;
}

int main(void) {
    int a[] = {2, 7, 2, -1, 2};
    int n = 5;
    int keys[] = {2, 7, 9, -1};

    for (int i = 0; i < 4; i++)
        printf("key=%d: count=%d first=%d\n",
               keys[i], count_key(a, n, keys[i]), first_key(a, n, keys[i]));

    printf("n=0: count=%d first=%d\n", count_key(a, 0, 2), first_key(a, 0, 2));
    return 0;
}
