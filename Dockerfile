FROM tailscale/tailscale:latest

CMD tailscaled & \ 
    sleep 5 && \ 
    tailscale up \ 
      --authkey=${TAILSCALE_AUTHKEY} \ 
      --advertise-routes=${TAILSCALE_ROUTES} \ 
      --hostname=${TAILSCALE_HOSTNAME} \ 
      ${TAILSCALE_EXTRA_ARGS} && \ 
    tail -f /dev/null