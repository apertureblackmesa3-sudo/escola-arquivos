#include <stdio.h>
int main()
{
	int n1, n2, n3;
	printf("digite o valor1:");
	scanf("%d", &n1);
	printf("digite o valor2:");
    scanf("%d", &n2);
    if(n1>=0&&n1<=10)
    {
    	n3=(n1+n2)/2;
		printf("notas validas %d" ,n3);
	}
	else
	{
		printf("nota invalida");
	}
}
