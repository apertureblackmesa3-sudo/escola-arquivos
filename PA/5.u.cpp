#include <stdio.h>
#include <string.h>
#include <ctype.h>

int main() {
    char frase[256];
    int opcao;
    int tem_frase = 0;

    do {
        // Se ainda não houver uma frase guardada, solicita a leitura inicial
        if (!tem_frase) {
            printf("Digite uma frase: ");
            fgets(frase, sizeof(frase), stdin);
            // Remove o caractere de quebra de linha gerado pelo fgets
            frase[strcspn(frase, "\n")] = '\0';
            tem_frase = 1;
        }

        // Exibição do menu de opções
        printf("\n=== MENU DE OPCOES ===\n");
        printf("1. Contador de vogais\n");
        printf("2. Contador de espacos e palavras\n");
        printf("3. Letras maiusculas e minusculas\n");
        printf("4. Frase invertida\n");
        printf("5. Identificador de caracteres\n");
        printf("6. Digitar uma nova frase\n");
        printf("0. Sair\n");
        printf("Escolha uma opcao: ");

        if (scanf("%d", &opcao) != 1) {
            printf("Entrada invalida.\n");
            break;
        }
        getchar(); // Limpa o buffer do teclado após a leitura do número

        switch (opcao) {
            case 1: { // Contador de vogais
                int vogais = 0;
                for (int i = 0; frase[i] != '\0'; i++) {
                    char c = tolower(frase[i]);
                    if (c == 'a' || c == 'e' || c == 'i' || c == 'o' || c == 'u') {
                        vogais++;
                    }
                }
                printf("\nQuantidade de vogais: %d\n", vogais);
                break;
            }
            case 2: { // Contador de espaços e palavras
                int espacos = 0;
                for (int i = 0; frase[i] != '\0'; i++) {
                    if (frase[i] == ' ') {
                        espacos++;
                    }
                }
                printf("\nQuantidade de espacos: %d\n", espacos);
                if (strlen(frase) > 0) {
                    printf("Quantidade de palavras: %d\n", espacos + 1);
                } else {
                    printf("Quantidade de palavras: 0\n");
                }
                break;
            }
            case 3: { // Letras maiúsculas e minúsculas
                int maiusculas = 0, minusculas = 0;
                for (int i = 0; frase[i] != '\0'; i++) {
                    if (frase[i] >= 'A' && frase[i] <= 'Z') {
                        maiusculas++;
                    } else if (frase[i] >= 'a' && frase[i] <= 'z') {
                        minusculas++;
                    }
                }
                printf("\nLetras maiusculas: %d\n", maiusculas);
                printf("Letras minusculas: %d\n", minusculas);
                break;
            }
            case 4: { // Frase invertida
                printf("\nFrase invertida: ");
                int len = strlen(frase);
                for (int i = len - 1; i >= 0; i--) {
                    putchar(frase[i]);
                }
                printf("\n");
                break;
            }
            case 5: { // Identificador de caracteres
                int vogais = 0, consoantes = 0, numeros = 0, espacos = 0, especiais = 0;
                for (int i = 0; frase[i] != '\0'; i++) {
                    char c = frase[i];
                    char cl = tolower(c);
                    if (cl == 'a' || cl == 'e' || cl == 'i' || cl == 'o' || cl == 'u') {
                        vogais++;
                    } else if ((cl >= 'b' && cl <= 'z')) {
                        consoantes++;
                    } else if (c >= '0' && c <= '9') {
                        numeros++;
                    } else if (c == ' ') {
                        espacos++;
                    } else {
                        especiais++;
                    }
                }
                printf("\nRESUMO\n");
                printf("Vogais: %d | Consoantes: %d | Numeros: %d\n", vogais, consoantes, numeros);
                printf("Espacos: %d | Caracteres especiais: %d\n", espacos, especiais);
                break;
            }
            case 6: // Alterar a frase atual
                tem_frase = 0;
                break;
            case 0:
                printf("\nA sair do programa...\n");
                break;
            default:
                printf("\nOpcao invalida! Escolha um valor entre 0 e 6.\n");
        }
    } while (opcao != 0);

    return 0;
}
