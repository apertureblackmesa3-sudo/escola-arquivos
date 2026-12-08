#include<stdio.h>
int calculo_maior_numero(int n1, int n2)
{
	int maior;
	if (n1>n2)
	{
		maior=n1;
	}
    else
    {
    	maior=n2;
	}
	return maior;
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