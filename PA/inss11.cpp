#include <stdio.h>
int main()
{
	int al, sa, in;
    printf("salario:");
    scanf("%d",&sa);
    if (sa<=1247.70)
     {
     al=8;
     in = (sa * al) / 100;
     }
     else
     {
      if (sa>1247.70 && sa<2079.50)
       {
            al=9;
             in=(sa*al)/100;
       }
       else
       {
        if (sa>2079.50 && sa<4159.00)
         {
            al=11;
             in=(sa*al)/100;
         }
         else
         {
            in=468;
         }
        }
     }
     printf("o valor do desconto do inss e: %d", in);
}
