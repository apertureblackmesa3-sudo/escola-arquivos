#include <stdio.h>
int main()
{
int al, sa, in, ip, sl;
    printf("salario:");
    scanf("%d",&sa);
        //inss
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
     //imposto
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
     sl=sa-ip-in;
     printf("salario Bruto: %d inss: %d ir: %d e salario liquido: %d", sa, in, ip, sl);
}
