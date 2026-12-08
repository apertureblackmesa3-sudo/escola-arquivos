#include <stdio.h>
int main()
{
	int n1, n2, n3, mn;
    printf("primeiro numero");
    scanf("%d",&n1);
    printf("segunda numero");
    scanf("%d",&n2);
    printf("terceira numero");
    scanf("%d",&n3);
	  if (n1>n2)
      {
          if (n1>n3)
            {
                mn=n1;
            }
            else
            {
                mn=n3;
            }
      }
      else
      {
         if (n2>n3)
            {
                mn=n2;
            }
            else
            {
                mn=n3;
            }
      }
      printf("o maior numero e %d", mn);
}
