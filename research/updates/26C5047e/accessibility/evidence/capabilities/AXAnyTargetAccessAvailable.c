
undefined1 __AXAnyTargetAccessAvailable(void)

{
  if (__AXAnyTargetAccessAvailable_onceToken != -1) {
    __AXAnyTargetAccessAvailable_cold_1();
  }
  return __AXAnyTargetAccessAvailable_available;
}

