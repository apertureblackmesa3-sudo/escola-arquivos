#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int main() {
    // Inicializa a semente com o tempo atual
    srand(time(NULL));

    // Gera 0 ou 1 aleatoriamente
    int estado = rand() % 2;

    if (estado == 0) {
        printf("Desligado\n");
    } else {
        printf("Ligado\n");
    }

    return 0;
}
