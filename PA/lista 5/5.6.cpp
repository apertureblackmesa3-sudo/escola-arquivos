#include<stdio.h>
int main(){
	int n, s, m, v;
	 s=0;
	 v=0;
	 printf("tabuada");
	 printf("\n");
	 printf("digite o numero:");
	 scanf("%d", &n);
	 	for(s=1;s<11;s++)
	 	{
	 		m=n*s;
	 		v=v+1;
	 		printf("%d x %d = %d", v, n, m);
	 		printf("\n");
		 }
}