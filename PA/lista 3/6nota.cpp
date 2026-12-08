#include <stdio.h>
int main(){
	int n1;
	printf("digite o valor1:");
	scanf("%d", &n1);
    if(n1>=0&&n1<=10)
    {
    	printf("nota valida");
	}
	else
	{
		printf("nota invalida");
	}
}
