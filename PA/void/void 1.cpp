#include<stdio.h>
void multiplos(int nm){
	int a, s;
	for(s=1;s<11;s++)
	 	{
	 		a=nm*s;
	 		printf("%d \n", a);
	 		
		 }
}
int main(){
	int nm;
	printf("Numero dos multiplos");
	scanf("%d", &nm);
	multiplos(nm);
	printf("\nFIM");
}
	
    