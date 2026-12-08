#include <stdio.h>
int SV(int VET[], int t){
    int S=0;
    for(int i=0; i<t; i++){
        S = S + VET[i];
    }
    return S;
}
int ML(int VET[], int n)
{
    int M=0;
    for(int A=0; A<n; A++){
        if(VET[A]>M){
            M=VET[A];} return M;}}
int mal(int VET[], int n){
    int me=0;
    for(int B=0; B<n; B++){
        if(VET[B]<me){
            me=VET[B];}}
    return me;
}
void ER(int VET[], int n){
    int p;
    for(int C=0; C<n; C++){
        if(VET[C]%2==0)
        {
            p++;
        }
    }
    printf("Soma=%d\n", SV(VET,n));
    printf("Media=%.2f\n", (float)SV(VET,n));
    printf("Maior=%d\n", ML(VET,n));
    printf("Menor=%d\n", mal(VET,n));
    printf("Pares=%d\n", p);
}
int main()
{
    int VET[10]={12,5,8,21,3,15,7,10,4,18};
    ER(VET,10);
}
