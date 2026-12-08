#include<stdio.h>
int main(){
  int n, s, m;
  s=0;
  m=0;
  for(s=1;s<11;s++)
  {
  	scanf("%d", &n);
  	m=m+n;
  }
  printf("%d", m);
}