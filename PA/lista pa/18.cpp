#include <stdio.h>

void multiplicarVetor(int v[], int tamanho) {
    for (int i = 0; i < tamanho; i++) {
        v[i] = v[i] * 3;
    }
}

void exibirVetor(int v[], int tamanho) {
    for (int i = 0; i < tamanho; i++) {
        printf("%d ", v[i]);
    }
    printf("\n");
}

int somarVetor(int v[], int tamanho) {
    int soma = 0;
    for (int i = 0; i < tamanho; i++) {
        soma += v[i];
    }
    return soma;
}

int maiorElemento(int v[], int tamanho) {
    int maior = v[0];
    for (int i = 1; i < tamanho; i++) {
        if (v[i] > maior) {
            maior = v[i];
        }
    }
    return maior;
}

// Programa principal que executa os subalgoritmos
int main() {
    int vetor[] = {15, 8, 42, 23, 4, 19};
    int tamanho = 6;

    printf("Vetor original: ");
    exibirVetor(vetor, tamanho);

    multiplicarVetor(vetor, tamanho);

    printf("Vetor atualizado (x3): ");
    exibirVetor(vetor, tamanho);

    printf("Soma dos novos elementos = %d\n", somarVetor(vetor, tamanho));
    printf("Maior valor apos a transformacao = %d\n", maiorElemento(vetor, tamanho));

}



