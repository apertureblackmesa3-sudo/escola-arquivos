#include <stdio.h>
void ex(int ve[], int a) {
    for (int i = 0; i < a; i++) {
        printf("%d ", ve[i]);
}}

int main() {
    int vet[10] = {12, 5, 8, 21, 3, 15, 7, 10, 4, 18};
    ex(vet, 10);}
