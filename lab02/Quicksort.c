#include<stdio.h>

void QS(int arr[], int left, int right) {
    if (left < right) {
        int pivotIndex = partition(arr, left, right);

        quickSort(arr, left, pivotIndex - 1);
        quickSort(arr, pivotIndex + 1, right);
    }
}

int Partiton(int arr[], int left, int right) {
    int pivot = arr[left];

    int i = left, j = right;

    while (i < j) {
        while (arr[i] <= pivot && i <= right - 1) {
            i++;
        }

        while (arr[j] > pivot && j >= left + 1) {
            j--;
        }

        if (i < j) {
            swap(&arr[i], &arr[j]);
        }
    }
    swap(&arr[left], &arr[j]);
    return j;
}

void Swap(int *l, int *r) {
    int temp = *l;
    *l = *r;
    *r = temp;
}

int main() {
    int arr[] = {17, 14, 65, 4, 22, 63, 11};
    int n = sizeof(arr) / sizeof(arr[0]);

    quickSort(arr, 0, n - 1);

     for (int i = 0; i < n; i++)
        printf("%d ", arr[i]);

    return 0;
}
