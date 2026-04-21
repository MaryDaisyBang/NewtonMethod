#include <stdio.h>
#include "lagrange.h"
#include "tests.h"

extern double solution(double *a,int size, double x);

void runAllTests() {

    double roots[100];

    // ================= TEST 1 =================
    double p1[] = {-6, 11, -6, 1};
    double true1[] = {1, 2, 3};

    printf("\n===== TEST 1: (x-1)(x-2)(x-3) =====\n");

    int k1 = findRoots(p1, 4, roots);

    printf("Newton roots:\n");
    for (int i = 0; i < k1; i++)
        printf("  %.10f\n", roots[i]);

    printf("True roots:\n");
    for (int i = 0; i < 3; i++)
        printf("  %.10f\n", true1[i]);

    // ================= TEST 2 =================
    double p2[] = {1, -2, 1};
    double true2[] = {1};

    printf("\n===== TEST 2: (x-1)^2 =====\n");

    int k2 = findRoots(p2, 3, roots);

    printf("Newton roots:\n");
    for (int i = 0; i < k2; i++)
        printf("  %.10f\n", roots[i]);

    printf("True roots:\n");
    for (int i = 0; i < 1; i++)
        printf("  %.10f\n", true2[i]);

    // ================= TEST 3 =================
    double p3[] = {-1e18, -1, 1};
    double true3[] = {1e9, -1e9};

    printf("\n===== TEST 3: x^2 - x - 1e18 =====\n");

    int k3 = findRoots(p3, 3, roots);

    printf("Newton roots:\n");
    for (int i = 0; i < k3; i++)
        printf("  %.10f\n", roots[i]);

    printf("True roots:\n");
    for (int i = 0; i < 2; i++)
        printf("  %.10f\n", true3[i]);

    // ================= TEST 4 =================
    double p4[] = {1, 0, 1};

    printf("\n===== TEST 4: x^2 + 1 (no real roots) =====\n");

    int k4 = findRoots(p4, 3, roots);

    printf("Newton roots:\n");
    for (int i = 0; i < k4; i++)
        printf("  %.10f\n", roots[i]);

    printf("True roots: none\n");

    // ================= TEST 5 =================
    double p5[] = {0, -1, 0, 0, 0, 1};
    double true5[] = {-1, 0, 1};

    printf("\n===== TEST 5: x^5 - x =====\n");

    int k5 = findRoots(p5, 6, roots);

    printf("Newton roots:\n");
    for (int i = 0; i < k5; i++)
        printf("  %.10f\n", roots[i]);

    printf("True roots:\n");
    for (int i = 0; i < 3; i++)
        printf("  %.10f\n", true5[i]);


}