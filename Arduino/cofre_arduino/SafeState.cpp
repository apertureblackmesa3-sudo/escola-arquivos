
// SafeState · CPP
#include "SafeState.h"
#include <EEPROM.h>
 
#define ADDR_MAGIC  0
#define ADDR_LOCKED 1
#define ADDR_CODE   2
#define MAGIC_VALUE 0xA5
#define CODE_LEN    4
 
SafeState::SafeState() {
  _locked = hasCode() && EEPROM.read(ADDR_LOCKED) == 1;
}
 
void SafeState::lock() {
  _locked = true;
  EEPROM.update(ADDR_LOCKED, 1);
}
 
bool SafeState::locked() {
  return _locked;
}
 
bool SafeState::hasCode() {
  return EEPROM.read(ADDR_MAGIC) == MAGIC_VALUE;
}
 
void SafeState::setCode(String newCode) {
  for (byte i = 0; i < CODE_LEN; i++) {
    EEPROM.update(ADDR_CODE + i, newCode[i]);
  }
  EEPROM.update(ADDR_MAGIC, MAGIC_VALUE);
}
 
bool SafeState::unlock(String code) {
  if (!hasCode() || code.length() != CODE_LEN) return false;
  for (byte i = 0; i < CODE_LEN; i++) {
    if (EEPROM.read(ADDR_CODE + i) != (byte)code[i]) return false;
  }
  _locked = false;
  EEPROM.update(ADDR_LOCKED, 0);
  return true;
}
 