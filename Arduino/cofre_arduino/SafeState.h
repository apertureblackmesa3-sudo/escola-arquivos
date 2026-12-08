


// SafeState · H
#pragma once
#include <Arduino.h>
 
class SafeState {
public:
  SafeState();
  void lock();
  bool locked();
  bool unlock(String code);
  bool hasCode();
  void setCode(String newCode);
 
private:
  bool _locked;
};
