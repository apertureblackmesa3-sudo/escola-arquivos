#include <stdio.h>
int main()
{
    int vet[10] = {12, 5, 8, 21, 3, 15, 7, 10, 4, 18};
    int i;
    int maior = vet[0];
    int menor = vet[0];

    for (i = 1; i < 10; i++)
    {
        if (vet[i] > maior){
            maior = vet[i];}

        if (vet[i] < menor){
            menor = vet[i];}
    }
    printf("Maior valor = %d\nmenor valor= %d", maior, menor);
}
