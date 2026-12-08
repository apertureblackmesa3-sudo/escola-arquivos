#include <stdio.h>
int main()
{	
	int v[5], ind;
	
	for(ind=0; ind < 5; ind ++)
	{
		printf("v[%d] = ", ind);
		scanf("%d", &v[ind]);	
	}
	
	
	
		for( ind=0; ind < 5; ind++)
		{
			if(v[ind] % 2 == 0)
			{
				printf("\n v[%d] = %d\n", ind, v[ind]);
			}
			
		}	
	

}