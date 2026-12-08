#include <stdio.h>
int main()
{
	int av1, av2, av3, m, me;
    printf("primeira nota");
    scanf("%d",&av1);
    printf("segunda nota");
    scanf("%d",&av2);
    printf("terceira nota");
    scanf("%d",&av3);
	  if (av1<av2)
      {
          if (av1<av3)
            {
                m=av1;
            }
            else
            {
                m=av3;
            }
      }
      else
      {
         if (av2<av3)
            {
                m=av2;
            }
            else
            {
                m=av3;
            }
      }
      me=(av1+av2+av3-m)/2;
      if (me<6)
      {
          printf("reprovado");
      }
      else
      {
          printf("aprovado");
      }
}
