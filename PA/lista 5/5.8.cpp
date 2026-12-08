#include<stdio.h>
int main(){
	int s, n, nt, b;
	nt=0;
	b=0;
	for(s=1;s<9;s++)
	{
		scanf("%d", &n);
		nt=nt+n;
	}
	b=nt/8;
	printf("%d", b);
}
