 #include <stdio.h>

void exibirAcimaMedia(int v[], int tamanho) {
    int soma = 0;

    for (int i = 0; i < tamanho; i++) {
        soma += v[i];
    }

    float media = (float) soma / tamanho;

    printf("Media dos valores = %.2f\n", media);
    printf("Valores acima da media: ");

    int encontrou = 0;
    for (int i = 0; i < tamanho; i++) {
        if (v[i] > media) {
            printf("%d ", v[i]);
            encontrou = 1;
        }
    }

    if (!encontrou) {
        printf("Nenhum valor esta acima da media.");
    }
    printf("\n");
}

int main() {
    int vetor[] = {15, 8, 42, 23, 4, 19};
    int tamanho = 6;

    printf("Executando o procedimento para exibir valores acima da media:\n");

    // Chamando o procedimento
    exibirAcimaMedia(vetor, tamanho);

}


