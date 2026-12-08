#include <stdio.h>
int contarImpares(int vet[], int tamanho)
{
    int impares = 0;
    for (int i = 0; i < tamanho; i++)
    {
        if (vet[i] % 2 != 0)
            impares++;
    }
    return impares;
}

int main()
{
    int vet[10] = {12, 5, 8, 21, 3, 15, 7, 10, 4, 18};
    printf("Quantidade de impares = %d", contarImpares(vet, 10));
}
