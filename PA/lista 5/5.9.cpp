	#include<stdio.h>
int main()
{
    int n1, n2, na, s;
	scanf("%d", &n1);
	na=n1;
	scanf("%d", &n2);
	if(n1<n2)
	{
		for (int s = n1; s <= n2; s++)
		{		
		printf("%d", na);	
		na=na+1;
	    }
	}
	else
	{
	printf("inverta a ordem");
    }
}