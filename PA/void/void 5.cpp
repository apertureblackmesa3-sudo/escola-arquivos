#include<stdio.h>
void tabuada(int n, int o, int p){
	int s, m;
	 	for(s=p;s<o;s++)
	 	{
	 		m=n*s;
	 		printf("%d x %d = %d", s, n, m);
	 		printf("\n");
		 }
}
int main(){
int n, o, p;
    printf("tabuada");
	printf("\n");
	printf("digite o numero:");
	scanf("%d", &n);
	scanf("%d", &o);
	scanf("%d", &p);
	
	tabuada(n, o, p);
}