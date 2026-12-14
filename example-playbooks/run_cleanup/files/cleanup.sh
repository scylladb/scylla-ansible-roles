#!/bin/bash

set -o errexit
set -o pipefail
set -o nounset
# set -o xtrace

echo "running on $HOSTNAME"

# No keyspace argument on purpose: only this form (REST cleanup_all) also clears the node's
# cleanup_status flag in raft topology. A per-keyspace/table cleanup removes the data but
# leaves the flag set, so Scylla reruns the cleanup on the next topology change.
# It cleans every non-local vnode keyspace and skips dropped tables and tablet keyspaces.
nodetool cleanup
