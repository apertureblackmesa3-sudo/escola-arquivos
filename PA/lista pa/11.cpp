#include <stdio.h>
int somarVetor(int vet[], int tamanho){
    int soma = 0;
    for (int a = 0; a < tamanho; a++){
        soma = soma + vet[a];}
    return soma;}
int main(){
    int vet[10] = {12, 5, 8, 21, 3, 15, 7, 10, 4, 18};
    printf("Soma= %d", somarVetor(vet, 10));
}
