docker run -d --name gitlab-runner --restart always -v ./config/config.toml:/etc/gitlab-runner/config.toml -v /var/run/docker.sock:/var/run/docker.sock  gitlab/gitlab-runner:latest


gitlab-runner register  --url https://gitlab.com  --token glrt-s_zfegL3tGJzpt5B2pqS