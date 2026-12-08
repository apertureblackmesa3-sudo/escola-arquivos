#include <stdio.h>
int main(){
	int n1, n2;
	printf("digite o valor1:");
	scanf("%d", &n1);
	printf("digite o valor2:");
    scanf("%d", &n2);
    if((n1+n2)/2>=5)
    {
    	printf("aprovado");
	}
	else
	{
		printf("reprovado");
	}
}
