To run:

```
zig build -Doptimize=Debug

# launch webserver on port 8085
./zig-out/bin/server --url wss://relay.damus.io --npub npub1zxu639qym0esxnn7rzrt48wycmfhdu3e5yvzwx7ja3t84zyc2r8qz8cx2y --limit 5 --timeout 20000

# cli-generated timeline
./zig-out/bin/cli --url wss://relay.damus.io --npub npub1zxu639qym0esxnn7rzrt48wycmfhdu3e5yvzwx7ja3t84zyc2r8qz8cx2y --limit 5 --timeout 20000
```

