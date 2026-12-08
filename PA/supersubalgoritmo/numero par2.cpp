#include<stdio.h>
int npa(int v1)
{
    int v;
 if (v1 % 2 == 0)
 {
 v=v1+2;
 }
 else
    {
    v=v1+1;
    }
        return v;
}
int main()
{
	int n, nf;

	printf("Digite o numero:");
	scanf("%d", &n);
	nf = npa(n);
	printf("proximo numero par e: %d", nf);
}
