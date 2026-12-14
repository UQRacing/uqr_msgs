# supervisor -> C++, `/path_follower/internal/handover_state`, RELIABLE/TRANSIENT_LOCAL depth 1:
# See path_planner_unknown/docs/cpp_control_split_spec.md, appendix A.
uint64 seq
string phase
uint64 generation                 # 0 = None
uint64 request_id
string result_source
int64 deadline_steady_ns          # -1 = None
int64 started_steady_ns           # -1 = None
bool freeze_succeeded
bool fixed_service_succeeded
bool optimizer_dispatched
bool centerline_dispatched
string fixed_state
string last_error
uint32 poll_count
bool last_poll_action_none
uint32 clear_pending_count
uint32 rejection_retry_count
uint32 abort_count
string abort_reason
string summary                    # text the monolith published on /path_follower/fixed_map_handover_state
