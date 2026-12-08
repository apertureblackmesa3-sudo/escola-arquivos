#include<stdio.h>
int main()
{
 int n;
 printf("qual e o seu numero:");
 scanf("&d", &n);
 if (n>0)
 {
 	printf(" seu numero e: positivo");
 }
 else
{
 	if (n<0)
 	{
 printf(" seu numero e: negativo");
		}
		 else
		 {
printf(" seu numero e: nulo");
        }
 }
}

