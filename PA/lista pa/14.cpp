#include <stdio.h>

int buscarElemento(int v[], int tamanho, int valorProcurado) {
    for (int i = 0; i < tamanho; i++) {
        if (v[i] == valorProcurado) {
            return i;
        }
    }
    return -1;
}

// Programa principal que chama a função
int main() {
    int vetor[] = {15, 8, 42, 7, 4, 19};
    int tamanho = 6;
    int valorBusca = 7;

    int resultado = buscarElemento(vetor, tamanho, valorBusca);

    if (resultado != -1) {
        printf("O valor %d foi encontrado na posicao %d.\n", valorBusca, resultado);
    } else {
        printf("O valor %d nao foi encontrado no vetor.\n", valorBusca);
    }

}
