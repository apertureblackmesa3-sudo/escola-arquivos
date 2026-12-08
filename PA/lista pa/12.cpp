#include <stdio.h>
int maiorElemento(int vet[], int t){
    int a =0;
    for (int i = 0; i < t; i++){
        if (vet[i] > a){
            a = vet[i];}}
    return a;
}
int main()
{
    int vet[10] = {12, 5, 8, 21, 3, 15, 7, 10, 4, 18};
    printf("Maior elemento = %d", maiorElemento(vet, 10));
}
