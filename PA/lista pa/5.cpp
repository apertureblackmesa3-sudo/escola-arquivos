 #include <stdio.h>

int buscar_valor(int v[], int tamanho, int valor_procurado) {
    for (int i = 0; i < tamanho; i++) {
        if (v[i] == valor_procurado) {
            return i;
        }
    }
    return -1;
}

// Programa que chama a função
int main() {
    int vetor[] = {10, 8, 42, 15, 4, 19};
    int tamanho = 6;
    int valor = 15;

    int posicao = buscar_valor(vetor, tamanho, valor);

    if (posicao != -1) {
        printf("O valor %d foi encontrado na posicao %d.\n", valor, posicao);
    } else {
        printf("O valor %d nao existe no vetor.\n", valor);
    }
}
