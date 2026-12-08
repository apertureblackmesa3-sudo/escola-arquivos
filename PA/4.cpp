#include <stdio.h>
#include <string.h>

int main() {
    char frase[50];
    
    printf("Digite uma frase: ");
    fgets(frase, sizeof(frase), stdin);
    
    // Remove o 'Enter' (\n) que o fgets captura no final
    frase[strcspn(frase, "\n")] = '\0';

    // Começa no último caractere real (tamanho - 1) e vai até o índice 0
    for (int a = strlen(frase) - 1; a >= 0; a--) {
        printf("%c", frase[a]); // Usa %c para imprimir caractere por caractere
    }
    
    printf("\n");
    return 0;
}
