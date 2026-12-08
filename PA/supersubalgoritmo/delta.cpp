#include<stdio.h>
int delta(int v1, int v2, int v3)
{
	int d;
	d=(v2*v2)-4*v1*v3;
    return d;
}
int main()
{
	int n1, n2, n3, dellta;
	
	printf("Digite 3 numeros para o delta deles:");
	scanf("%d", &n1);
	scanf("%d", &n2);
	scanf("%d", &n3);
	
	dellta = delta(n1, n2, n3);
	printf("delta = %d", dellta);
}