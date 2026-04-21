#ifndef LAGRANGE_H
#define LAGRANGE_H

double lagrangeBound(double *p, int size);
int findRoots(double *p, int size, double *roots);
double function(double *p, int size, double x);
double derivative(double *p, int size, double x);

#endif