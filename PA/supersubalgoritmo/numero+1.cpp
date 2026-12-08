#include<stdio.h>
int n1(int v1)
{
	int nm1;
	nm1=v1+1;
    return nm1;
}
int main()
{
	int n, nf;
	
	printf("Digite o numero:");
	scanf("%d", &n);
	nf = n1(n);
	printf("numero +1= %d", nf);
}