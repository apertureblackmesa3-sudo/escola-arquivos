#include <stdio.h>

void exibirVetor(int v[], int tamanho) {
    for (int i = 0; i < tamanho; i++) {
        printf("%d ", v[i]);
    }
    printf("\n");
}

int calcularSoma(int v[], int tamanho) {
    int soma = 0;
    for (int i = 0; i < tamanho; i++) {
        soma += v[i];
    }
    return soma;
}

float calcularMedia(int v[], int tamanho) {
    int soma = calcularSoma(v, tamanho);
    return (float)soma / tamanho;
}

void encontrarMaiorMenor(int v[], int tamanho) {
    int maior = v[0];
    int menor = v[0];
    for (int i = 1; i < tamanho; i++) {
        if (v[i] > maior) {
            maior = v[i];
        }
        if (v[i] < menor) {
            menor = v[i];
        }
    }
    printf("Maior elemento = %d\n", maior);
    printf("Menor elemento = %d\n", menor);
}

void contarParesImpares(int v[], int tamanho) {
    int pares = 0, impares = 0;
    for (int i = 0; i < tamanho; i++) {
        if (v[i] % 2 == 0) {
            pares++;
        } else {
            impares++;
        }
    }
    printf("Quantidade de numeros pares = %d\n", pares);
    printf("Quantidade de numeros impares = %d\n", impares);
}

int procurarValor(int v[], int tamanho, int valorProcurado) {
    for (int i = 0; i < tamanho; i++) {
        if (v[i] == valorProcurado) {
            return i;
        }
    }
    return -1;
}

void exibirInverso(int v[], int tamanho) {
    for (int i = tamanho - 1; i >= 0; i--) {
        printf("%d ", v[i]);
    }
    printf("\n");
}

// Programa que declara o vetor
int main() {
    int vetor[] = {15, 8, 42, 23, 4, 19};
    int tamanho = 6;

    printf("=== 1. Elementos do vetor ===\n");
    printf("Vetor: ");
    exibirVetor(vetor, tamanho);

    printf("\n=== 2. Soma dos elementos ===\n");
    printf("Soma = %d\n", calcularSoma(vetor, tamanho));

    printf("\n=== 3. Media dos elementos ===\n");
    printf("Media = %.2f\n", calcularMedia(vetor, tamanho));

    printf("\n=== 4. Maior e menor elemento ===\n");
    encontrarMaiorMenor(vetor, tamanho);

    printf("\n=== 5. Contagem de pares e impares ===\n");
    contarParesImpares(vetor, tamanho);

    printf("\n=== 6. Procurar um valor especifico ===\n");
    int busca = 23;
    int posicao = procurarValor(vetor, tamanho, busca);
    if (posicao != -1) {
        printf("O valor %d foi encontrado na posicao %d.\n", busca, posicao);
    } else {
        printf("O valor %d nao foi encontrado.\n", busca);
    }

    printf("\n=== 7. Elementos em ordem inversa ===\n");
    printf("Vetor invertido: ");
    exibirInverso(vetor, tamanho);

}
