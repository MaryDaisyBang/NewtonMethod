#include <stdio.h>
#include <math.h>
#include "lagrange.h"

extern double solution(double *a,int size, double x);


double lagrangeBound(double*p,int size) {

    double maxCoef = 0;
    int firstInd = 0;

    for (int i = size - 1; i > 0; i--) {
        if (p[i] != 0) {
            firstInd = i;
            break;
        }
    }

    for (int i = 0; i < firstInd; i++) {
        if (fabs(p[i]) > maxCoef) {
            maxCoef = fabs(p[i]);
        }
    }

    double an = fabs(p[firstInd]);

    if (an == 0) return 0;

    return 1 + maxCoef / an;
}

int findRoots(double *p, int size, double *roots) {

    double R = lagrangeBound(p, size);

    double step = R / (100 * (size-1));
    double eps = step*step;

    int rootCount = 0;

    for (double x = -R; x < R - step; x += step) {

        double f1 = function(p, size, x);
        double f2 = function(p, size, x + step);
        double d1 = derivative(p, size, x);

        int hasRoot = 0;

        if (f1 * f2 <= 0) hasRoot = 1;
        if (fabs(f1) < eps) hasRoot = 1;
        if (fabs(d1) < eps) hasRoot = 1;

        if (hasRoot) {

            double start = x + step / 2.0;
            double result = solution(p, size, start);

            int unique = 1;

            for (int i = 0; i < rootCount; i++) {
                if (fabs(roots[i] - result) < eps) {
                    unique = 0;
                    break;
                }
            }

            if (unique) {
                roots[rootCount] = result;
                rootCount++;
            }
        }
    }

    return rootCount;
}