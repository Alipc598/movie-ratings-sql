## Quick sanity
```bash
psql -U postgres -h localhost -d postgres -c "SELECT COUNT(*) AS movies FROM movie; SELECT COUNT(*) AS ratings FROM rating;"
# expect: movies=1682, ratings=100000
