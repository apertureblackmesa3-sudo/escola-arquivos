#include<stdio.h>
void tabuada(int n, int o){

	int s, m;
	 	for(s=1;s<o;s++)
	 	{
	 		m=n*s;
	 		printf("%d x %d = %d", s, n, m);
	 		printf("\n");
		 }
}
int main(){
int n, o;
    printf("tabuada");
	printf("\n");
	printf("digite o numero:");
	scanf("%d", &n);
	scanf("%d", &o);
	
	tabuada(n, o);
}