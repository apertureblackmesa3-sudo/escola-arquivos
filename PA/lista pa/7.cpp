#include <stdio.h>
void exibirVetor(int vet[], int tamanho)
{
    for (int a = 0; a < tamanho; a++)
    {
        printf("%d ", vet[a]);
    }
}
int main() {
    int vet[10] = {12, 5, 8, 21, 3, 15, 7, 10, 4, 18};
    exibirVetor(vet, 10);
}
