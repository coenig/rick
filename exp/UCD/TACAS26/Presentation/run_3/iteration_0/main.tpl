#include "planner.cpp_combined.k2.smv"
#include "EnvModel.smv"

MODULE Globals
VAR
"loc" : boolean;

MODULE main
VAR
  globals : Globals; 
  env : EnvModel;
  planner : "checkLCConditionsFastLane"(globals."loc");

INVARSPEC !(env.veh___609___.abs_pos - env.veh___649___.abs_pos < 50 & env.veh___609___.abs_pos > env.veh___619___.abs_pos& env.veh___619___.abs_pos > env.veh___629___.abs_pos& env.veh___629___.abs_pos > env.veh___639___.abs_pos& env.veh___639___.abs_pos > env.veh___649___.abs_pos);