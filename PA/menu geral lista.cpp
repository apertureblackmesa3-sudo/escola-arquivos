#include <stdio.h>

int main() {
    int opcao;

    do {
        printf("\n==================== MENU DE EXERCICIOS ====================\n");
        printf("--- LISTA 1 ---\n");
        printf("1. Exibir vetor na ordem inversa (ultimos ao primeiro)\n");
        printf("2. Somar elementos do vetor\n");
        printf("3. Exibir elementos pares do vetor\n");
        printf("\n--- LISTA 2 ---\n");
        printf("4. Calcular media de 5 numeros reais (L2 - Ex 1)\n");
        printf("5. Encontrar o maior elemento e indice de 8 numeros (L2 - Ex 2)\n");
        printf("6. Contar positivos, negativos e zeros em 10 numeros (L2 - Ex 6)\n");
        printf("\n7. Sair\n");
        printf("============================================================\n");
        printf("Escolha uma opcao: ");
        scanf("%d", &opcao);

        switch (opcao) {
            case 1: {
                // Lista 1 - Exercicio 1: Vetor de 5 elementos predefinido
                int vetor1[5] = {23, 46, 67, 87, 12};
                int i;

                printf("\n[Lista 1 - Ex 1] Conteudo do vetor em ordem inversa:\n");
                for (i = 4; i >= 0; i--) {
                    printf("%d ", vetor1[i]);
                }
                printf("\n");
                break;
            }

            case 2: {
                // Lista 1 - Exercicio 2
                int vetor1[5] = {23, 46, 67, 87, 12};
                int soma = 0;
                int i;

                for (i = 0; i < 5; i++) {
                    soma += vetor1[i];
                }
                printf("\n[Lista 1 - Ex 2] Soma = %d\n", soma);
                break;
            }

            case 3: {
                // Lista 1 - Exercicio 3
                int vetor1[5] = {23, 46, 67, 87, 12};
                int i;

                printf("\n[Lista 1 - Ex 3] Elementos com conteudo par:\n");
                for (i = 0; i < 5; i++) {
                    if (vetor1[i] % 2 == 0) {
                        printf("%d ", vetor1[i]);
                    }
                }
                printf("\n");
                break;
            }

            case 4: {
                // Lista 2 - Exercicio 1: Lendo 5 numeros reais
                float vetorReal[5];
                float soma = 0.0;
                float media;
                int i;

                printf("\n[Lista 2 - Ex 1] Digite 5 numeros reais:\n");
                for (i = 0; i < 5; i++) {
                    printf("Numero %d: ", i + 1);
                    scanf("%f", &vetorReal[i]);
                    soma += vetorReal[i];
                }

                media = soma / 5.0;
                printf("Media: %.2f\n", media);
                break;
            }

            case 5: {
                // Lista 2 - Exercicio 2: Lendo 8 numeros inteiros
                int vetor8[8];
                int i;
                int maior;
                int pos_maior;

                printf("\n[Lista 2 - Ex 2] Digite 8 numeros inteiros:\n");
                for (i = 0; i < 8; i++) {
                    printf("Numero %d: ", i + 1);
                    scanf("%d", &vetor8[i]);
                }

                maior = vetor8[0];
                pos_maior = 0;

                for (i = 1; i < 8; i++) {
                    if (vetor8[i] > maior) {
                        maior = vetor8[i];
                        pos_maior = i;
                    }
                }

                printf("Maior valor: %d\n", maior);
                printf("Posicao (indice): %d\n", pos_maior);
                break;
            }

            case 6: {
                // Lista 2 - Exercicio 6: Lendo 10 numeros inteiros
                int vetor10[10];
                int i;
                int pos = 0, neg = 0, zero = 0;

                printf("\n[Lista 2 - Ex 6] Digite 10 numeros inteiros:\n");
                for (i = 0; i < 10; i++) {
                    printf("Numero %d: ", i + 1);
                    scanf("%d", &vetor10[i]);
                }

                for (i = 0; i < 10; i++) {
                    if (vetor10[i] > 0) {
                        pos++;
                    } else if (vetor10[i] < 0) {
                        neg++;
                    } else {
                        zero++;
                    }
                }

                printf("Positivos: %d\n", pos);
                printf("Negativos: %d\n", neg);
                printf("Zeros: %d\n", zero);
                break;
            }

            case 7:
                printf("\nSaindo do programa...\n");
                break;

            default:
                printf("\nOpcao invalida! Digite um numero de 1 a 7.\n");
        }

    } while (opcao != 7);

    return 0;
}
