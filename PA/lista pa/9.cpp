#include <stdio.h>


void exibirVetor(int v[], int tamanho) {
    for (int i = 0; i < tamanho; i++) {
        printf("%d ", v[i]);
    }
    printf("\n");
}


void multiplicarVetor(int v[], int tamanho) {
    for (int i = 0; i < tamanho; i++) {
        v[i] = v[i] * 2;
    }
}


int main() {
    int vetor[] = {15, 8, 42, 23, 4, 19};
    int tamanho = 6;

    printf("Vetor original: ");
    exibirVetor(vetor, tamanho);

    multiplicarVetor(vetor, tamanho);

    printf("Vetor atualizado: ");
    exibirVetor(vetor, tamanho);

}


