#include <stdio.h>
void sv(int v[], int a)
{
    int s = 0;
    for (int i = 0; i < a; i++)
    {
        s = s + v[i];
    }
    printf("Soma= %d\n", s);}
int main() {
    int ve[10] = {12, 5, 8, 21, 3, 15, 7, 10, 4, 18};
    sv(ve, 10);
}
