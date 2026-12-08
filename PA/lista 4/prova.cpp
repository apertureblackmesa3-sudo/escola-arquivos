#include<stdio.h>
int calculo_maior_numero(int n1, int n2)
{
int a, b;
 for(a=n1;a>n2;a++){
 	b=b+a;
 }
	return b;
}
int main()
{
	int n1, n2, m;
	printf("digite os numeros");
	scanf("%d", &n1);
    scanf("%d", &n2);
    m=calculo_maior_numero(n1,n2);
    printf("o maior numero e:%d", m);
}