#include<stdio.h>
void multiplos(int nm, int n){
	int a, s;
	for(s=1;s<n;s++)
	 	{
	 		a=nm*s;
	 		printf("%d \n", a);	
		 }
}
int main(){
	int nm, n;
	printf("Numero dos multiplos");
	scanf("%d", &nm);
	scanf("%d", &n);
	multiplos(nm, n);
	printf("\nFIM");
}
	
    