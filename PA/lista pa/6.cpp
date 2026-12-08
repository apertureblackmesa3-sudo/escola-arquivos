#include <stdio.h>

void exibir_inverso(int v[], int tamanho) {

    for (int i = tamanho - 1; i >= 0; i--) {
        printf("%d ", v[i]);
    }
    printf("\n");
}

// Programa que chama a função
int main() {
    int vetor[] = {15, 8, 42, 23, 4, 19};
    int tamanho = 6;

    printf("Vetor em ordem inversa: ");
    exibir_inverso(vetor, tamanho);

}




