set -gx HOST_IP 127.0.0.1

function proxy
    set -l proxy_type $argv[1]

    # 默认 socks
    if test -z "$proxy_type"
        set proxy_type socks
    end

    set -l proxy_url

    switch $proxy_type
        case socks
            set proxy_url socks5://127.0.0.1:10808
            echo "代理已设置为 SOCKS5"
        case http
            set proxy_url http://127.0.0.1:10809
            echo "代理已设置为 HTTP"
        case inner
            set proxy_url http://192.168.0.35:11088
            echo 代理已设置为内网代理
        case '*'
            echo "用法: proxy [socks|http|inner]"
            echo "  socks - 使用 SOCKS5 代理（默认）"
            echo "  http  - 使用 HTTP 代理"
            echo "  inner - 使用内网代理"
            return 1
    end

    set -gx all_proxy $proxy_url
    set -gx http_proxy $proxy_url
    set -gx https_proxy $proxy_url

    set -gx ALL_PROXY $proxy_url
    set -gx HTTP_PROXY $proxy_url
    set -gx HTTPS_PROXY $proxy_url
end

function unproxy
    set -e all_proxy
    set -e http_proxy
    set -e https_proxy

    set -e ALL_PROXY
    set -e HTTP_PROXY
    set -e HTTPS_PROXY

    echo 代理已清除
end
