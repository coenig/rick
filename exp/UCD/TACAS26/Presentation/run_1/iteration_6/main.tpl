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

INVAR env.veh___609___.v >= 0;
INVAR env.veh___619___.v >= 0;
INVAR env.veh___629___.v >= 0;
INVAR env.veh___639___.v >= 0;
INVAR env.veh___649___.v >= 0;
INVARSPEC !(env.veh___609___.abs_pos - env.veh___649___.abs_pos < 50 & env.veh___609___.abs_pos > env.veh___619___.abs_pos& env.veh___619___.abs_pos > env.veh___629___.abs_pos& env.veh___629___.abs_pos > env.veh___639___.abs_pos& env.veh___639___.abs_pos > env.veh___649___.abs_pos);