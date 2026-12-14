# supervisor -> C++, `/path_follower/internal/prepared_path`, RELIABLE/VOLATILE depth 4:
# See path_planner_unknown/docs/cpp_control_split_spec.md, appendix A.
std_msgs/Header header            # source path stamp, frame map
uint64 job_id
int64 receipt_steady_ns           # supervisor CLOCK_MONOTONIC at receipt
string prediction_epoch           # from latest FollowerStatus ("" = none)
float64[16] map_odom              # row-major 4x4
bool map_odom_valid
string handover_phase
uint64 handover_seq
string event_mode
float64 path_resolution
float64 extension_distance
float64 extension_min_radius
int32 extension_point_count
float64[] raw_xy                  # deduplicated input, interleaved x,y
bool prepared_ok
string error
float64[] points_xy               # interleaved x,y
float64[] arc_lengths
float64[] curvature
bool closed
float64 supported_end_s
