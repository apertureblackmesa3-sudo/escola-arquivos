#include <stdio.h>
int ehPar(int n){
    if(n%2==0){
        return 1;}
    else{
        return 0;}}
void exibirClassificacao(int VET[], int tamanho){
    for(int i=0; i<tamanho; i++){
        printf("Indice: %d | Valor: %d | ", i, VET[i]);
        if(ehPar(VET[i])){
            printf("Par\n");}
        else{
            printf("Impar\n");}}}

int main(){
    int VET[10]={12,5,8,21,3,15,7,10,4,18};
    exibirClassificacao(VET,10);
}
