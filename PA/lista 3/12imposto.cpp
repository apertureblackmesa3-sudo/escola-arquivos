#include <stdio.h>
int main()
{
    int sa, ip;
    printf("salario:");
    scanf("%d",&sa);
    if (sa<=1710.70)
     {
     ip=0;
     }
     else
     {
      if (sa>=1710.70 && sa<=2563.91)
       {
       ip=(sa*0.075)-128.31;
       }
       else
       {
        if (sa>=2563.91 && sa<=3418.59)
         {
         ip=(sa*0,15)-320.60;
         }
         else
         {
          if (sa>=3418.60 && sa< 4271.59)
           {
           ip=(sa*0.225)-577.00;
           }
           else
           {
           ip=(sa*0.275)-790.58;
           }
         }
        }
     }
     printf("o valor do imposto e: %d", ip);
}
