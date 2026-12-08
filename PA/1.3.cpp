#include <stdio.h>
#include <string.h>

int main() {
    char frase[200]; 
    int maiusculas = 0;
    int minusculas = 0;
    printf("Digite uma frase: ");
    fgets(frase, sizeof(frase), stdin);
    frase[strcspn(frase, "\n")] = '\0';
    int tamanho = strlen(frase);
    for (int i = 0; i < tamanho; i++) {
        if (frase[i] >= 'A' && frase[i] <= 'Z') {
            maiusculas++;
        }
        else if (frase[i] >= 'a' && frase[i] <= 'z') {
            minusculas++;
        }
    }
    printf("maiusculas: %d\n minusculas: %d", maiusculas,minusculas );
}

