#include<stdio.h>
void tabuada(int n){
	int s, m, v;
	 	for(s=1;s<11;s++)
	 	{
	 		m=n*s;
	 		printf("%d x %d = %d", s, n, m);
	 		printf("\n");
		 }
}
int main(){
int n;
    printf("tabuada");
	printf("\n");
	printf("digite o numero:");
	scanf("%d", &n);
	tabuada(n);
}
