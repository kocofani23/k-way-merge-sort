#include <stdio.h>
#include <stdlib.h>
#include <time.h>
#include <limits.h>

/**
@brief: function to create an array with different values from 1 to N
@param1: size of array
@return: pointer to integer to first address of array
*/
int *createArrays(int N)
{
    int i = 0, number;
    int *arr = (int *)malloc(N * sizeof(int));
    if(arr == NULL){
        printf("Memory allocation ERROR: Array creation!\n");
        return NULL;
    }

    // Boolean array to track if a number has been added
    int *is_present = (int *)calloc(N + 1, sizeof(int));
    if(is_present == NULL){
        printf("Memory allocation ERROR: is_present creation!\n");
        free(arr);
        return NULL;
    }

    srand(time(NULL));
    while(i < N){
        number = (rand() % N) + 1;

        // Check for uniqueness in constant time using hash table
        if(!is_present[number]){
            arr[i] = number;
            is_present[number] = 1;  // Mark the number as added
            i++;
        }
    }

    free(is_present);  // Free hash table after use
    return arr;
}

/**
@brief: function to merge k sorted arrays with each other
@param1: pointer to 2D array that has k arrays
@param2: pointer to each array's sizes array
@param3: number that the original array is divided into
@param4: the output array that holds the sorted array
@return: nothing. void function
*/
void mergeKSortedArrays(int **subarrays, int *sizes, int k, int *output)
{
    int i, j;
    int minIndex, minValue;
    int *indices = (int *)calloc(k, sizeof(int)); // Indices to track current elements in subarrays

    for(i=0; i<sizes[k - 1]; i++){
        minIndex = -1;
        minValue = __INT_MAX__;
        // Find the smallest element among the current heads of each subarray
        for(j=0; j<k; j++){
            if(indices[j] < sizes[j] && subarrays[j][indices[j]] < minValue){
                minValue = subarrays[j][indices[j]];
                minIndex = j;
            }
        }
        // Place the smallest element in the output array
        output[i] = minValue;
        indices[minIndex]++;
    }
    free(indices);
}

/**
@brief: function to merge the sorted subarrays
@param1: pointer to initial array that is going to be sorted
@param2: size of array
@param3: number that the original array is divided into
@return: nothing. void function
*/
void KWayMergeSort(int *arr, int N, int k)
{
    if(N <= 1)
        return;

    // Divide the array into k parts
    int part_size = (N + k - 1) / k; // Round up division for each part size
    int **subarrays = (int **)malloc(k * sizeof(int *));
    int *sizes = (int *)malloc(k * sizeof(int));
    int i, j, start, end;

    for(i=0; i<k; i++){
        start = i * part_size;
        end = (i + 1) * part_size;
        if(end > N)
            end = N;
        sizes[i] = end - start;
        subarrays[i] = (int *)malloc(sizes[i] * sizeof(int));

        // Copy each part into subarrays
        for(j=0; j<sizes[i]; j++){
            subarrays[i][j] = arr[start + j];
        }

        KWayMergeSort(subarrays[i], sizes[i], k); // Recursively sort each part
    }

    // Merge the sorted subarrays back into the original array
    mergeKSortedArrays(subarrays, sizes, k, arr);

    // Free dynamically allocated memory
    for(i=0; i<k; i++)
        free(subarrays[i]);
    free(subarrays);
    free(sizes);
}

int main()
{
    int N = 100; // Array size (can be adjusted)
    int *copyArray, *originalArray;
    int k, i, j;
    double time_taken;

    copyArray = (int*)malloc(N * sizeof(int));
    if(copyArray == NULL){
        printf("Memory allocation ERROR: copyArray initialization!\n");
        return -1;
    }
    originalArray = createArrays(N);
        if(originalArray == NULL){
            return -1; // Exit if memory allocation fails
        }

    for(i=0; i<20; i++){
        printf("Iteration: %d\n", i+1);
        for(k=2; k<=10; k++){
            for(j=0; j<N; j++){
            copyArray[j] = originalArray[j];
        }

        clock_t start = clock(); // Measure start time
        KWayMergeSort(copyArray, N, k); // Perform k-way merge sort

        clock_t end = clock(); // Measure end time

        time_taken = (double)(end - start) / CLOCKS_PER_SEC; // Calculate elapsed time in seconds

        // Print the results
        printf("k = %d: Time taken = %f seconds\n", k, time_taken);

        // Free the array
        }
        printf("\n");

    }
    free(originalArray);

    return 0;
}
