#include <stdio.h>
void exibirPares(int vet[], int t){
    for (int a = 0; a < t; a++){
        if (vet[a] % 2 == 0){
            printf("%d ", vet[a]);}}}
int main()
{
    int vet[10] = {12, 5, 8, 21, 3, 15, 7, 10, 4, 18};
    exibirPares(vet, 10);
}
