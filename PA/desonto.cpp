#include <stdio.H>
int main()
{
int c,vc;
printf("digite o valor:");
	scanf("%d",&c);
	if (c>1000)
    {
        vc=c-(c*8/100);
	}
	else
	{
        vc=c-(c*4/100);
	}
	printf("O valor original e: %d e com desconto: %d",c,vc);
	,-----------------------                                                     
}
