#include <stdio.h>

int somarIntervalo(int v[], int inicio, int fim) {
    int soma = 0;
    for (int i = inicio; i <= fim; i++) {
        soma += v[i];
    }
    return soma;
}

void compararMetades(int v[], int tamanho) {
    int meio = tamanho / 2;

    int soma1 = somarIntervalo(v, 0, meio - 1);

    int soma2 = somarIntervalo(v, meio, tamanho - 1);

    printf("Soma da primeira metade = %d\n", soma1);
    printf("Soma da segunda metade = %d\n", soma2);

    if (soma1 > soma2) {
        printf("A primeira metade possui a maior soma.\n");
    } else if (soma2 > soma1) {
        printf("A segunda metade possui a maior soma.\n");
    } else {
        printf("As duas somas sao iguais.\n");
    }
}

// Programa principal que executa os subalgoritmos
int main() {

    int vetor[] = {5, 10, 15, 20, 25, 2, 4, 6, 8, 10};
    int tamanho = 10;

    compararMetades(vetor, tamanho);

}













