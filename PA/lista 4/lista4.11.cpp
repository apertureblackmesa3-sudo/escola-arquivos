#include <stdio.h>
int main()
{
int n1,s;
printf("digite o numero");
scanf("%d",&n1);
while(n1%2==0 && s>=10)
 {
	if(n1%2==0)
	{
		s=s+1;
	}
	printf("digite o numero");
    scanf("%d",n1);
 }
printf("%d",s);
}
