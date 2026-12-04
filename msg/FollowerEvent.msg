# C++ -> supervisor, `/path_follower/internal/events`, RELIABLE/VOLATILE depth 64:
# See path_planner_unknown/docs/cpp_control_split_spec.md, appendix A.
uint8 FREEZE_REQUESTED=1
uint8 KNOWN_PATH_ACCEPTED=2
uint8 KNOWN_PATH_REJECTED=3
uint8 LAP_CROSSED=4
uint64 seq
int64 steady_ns
builtin_interfaces/Time stamp
uint8 kind
uint64 map_generation
uint64 request_id
string source
string reason
uint8 lap
