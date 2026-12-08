// Icons · H
#pragma once
#include <LiquidCrystal.h>
 
const byte ICON_LOCKED_CHAR   = 0;
const byte ICON_UNLOCKED_CHAR = 1;
const byte ICON_RIGHT_ARROW   = 2;
 
static byte ICON_LOCKED[8] = {
  0b01110, 0b10001, 0b10001, 0b11111, 0b11011, 0b11011, 0b11111, 0b00000
};
static byte ICON_UNLOCKED[8] = {
  0b01110, 0b10000, 0b10000, 0b11111, 0b11011, 0b11011, 0b11111, 0b00000
};
static byte ICON_ARROW[8] = {
  0b00000, 0b00100, 0b00010, 0b11111, 0b00010, 0b00100, 0b00000, 0b00000
};
 
void init_icons(LiquidCrystal &lcd) {
  lcd.createChar(ICON_LOCKED_CHAR, ICON_LOCKED);
  lcd.createChar(ICON_UNLOCKED_CHAR, ICON_UNLOCKED);
  lcd.createChar(ICON_RIGHT_ARROW, ICON_ARROW);
  lcd.clear();
}