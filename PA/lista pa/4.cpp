#include <stdio.h>

int conta_pares(int v[], int tamanho) {
    int contador = 0;
    for (int i = 0; i < tamanho; i++) {

        if (v[i] % 2 == 0) {
            contador++;
        }
    }
    return contador;
}

// Programa que chama a função
int main() {
    int vetor[] = {15, 8, 42, 23, 4, 19};
    int tamanho = 6;

    printf("Quantidade de numeros pares = %d\n", conta_pares(vetor, tamanho));

}


