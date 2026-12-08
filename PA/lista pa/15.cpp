 #include <stdio.h>

float calcularMedia(int vet[], int tamanho) {
    int soma = 0;

    for (int i = 0; i < tamanho; i++) {
        soma += vet[i];
    }

    return (float) soma / tamanho;
}

// Programa principal que chama a função
int main() {
    int vetor[] = {15, 8, 42, 23, 4, 19};
    int tamanho = 6;

    float media = calcularMedia(vetor, tamanho);

    printf("A media dos elementos = %.2f\n", media);

}
