
bool _AXShouldReportRefusalForDestination(int param_1,int param_2,int param_3)

{
  return ((param_1 != 0 && param_2 != param_3) && param_2 != 0) &&
         ((param_1 == 0 || param_2 == param_3) || -1 < param_2);
}

