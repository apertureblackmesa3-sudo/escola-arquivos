#include <stdio.h>
int main()
{
int a, b, c, n1, n2, n3;
    printf("primeiro numero:");
    scanf("%d",&a);
    printf("segundo numero:");
    scanf("%d",&b);
    printf("terceiro numero:");
    scanf("%d",&c);
    if (a<b)
    {
        if (a<c)
        {
            if (b<c)
            {
            n1=a; n2=b; n3=c;
            }
            else
                {
                n1=a; n3=b; n2=c;
                }
        }
        else
            {
            n2=a; n3=b; n1=c;
            }
    }
    else
        {
        if (b<c)
        {
            if (a<c)
            {
            n2=a; n1=b; n3=c;
            }
            else
                {
                n3=a; n1=b; n2=c;
                }
        }
        else
            {
            n3=a; n2=b; n1=c;
            }
        }
    printf("%d %d %d", n1, n2, n3);
}

