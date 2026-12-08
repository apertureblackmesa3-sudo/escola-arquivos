#include <stdio.h>

int main() {
    int vetor[5]; // Cria o vetor com 5 posições
    int i;

    // Leitura dos elementos
    printf("Digite 5 numeros inteiros:\n");
    for (i = 0; i < 5; i++) {
        printf("Posicao [%d]: ", i);
        scanf("%d", &vetor[i]);
    }

    // Exibição em ordem inversa
    printf("\nConteudo do vetor em ordem inversa:\n");
    for (i = 5 - 1; i >= 0; i--) { // 5 - 1 é igual a 4 (a última posição)
        printf("Posicao [%d]: %d\n", i, vetor[i]);
    }

    return 0;
}
