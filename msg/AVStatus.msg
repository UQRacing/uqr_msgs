std_msgs/Header header
uint8 status
uint8 mission
uint8 transition

# Tyre set committed on the dash (0x119 byte 1 bits 4-6). The M150 sends the
# set plus one, so firmware without the field reports TYRE_SET_UNKNOWN.
uint8 TYRE_SET_UNKNOWN=0
uint8 TYRE_SET_DRY=1
uint8 TYRE_SET_DRY_BANKER=2
uint8 TYRE_SET_WET=3
uint8 TYRE_SET_SUPERWET=4
uint8 tyre_set
