#!/bin/bash
# 时间计算辅助脚本
# 用于计算各种时间格式

# 显示帮助信息
show_help() {
    echo "时间计算辅助脚本"
    echo "用法: $0 [选项]"
    echo ""
    echo "选项:"
    echo "  --now              显示当前时间（ISO格式）"
    echo "  --tomorrow HH:MM   计算明天指定时间（ISO格式）"
    echo "  --add-minutes N    计算N分钟后的时间（ISO格式）"
    echo "  --parse TIME       解析时间字符串（支持13:45、13点45分等格式）"
    echo "  --help             显示此帮助信息"
    echo ""
    echo "示例:"
    echo "  $0 --now"
    echo "  $0 --tomorrow 09:00"
    echo "  $0 --add-minutes 30"
    echo "  $0 --parse '13点45分'"
}

# 获取当前时间的ISO格式（GMT+8）
get_now_iso() {
    date '+%Y-%m-%dT%H:%M:%S+08:00'
}

# 计算明天指定时间的ISO格式
get_tomorrow_iso() {
    local time_str="$1"
    local hour=$(echo "$time_str" | cut -d: -f1)
    local minute=$(echo "$time_str" | cut -d: -f2)
    
    # 使用macOS的date命令计算明天
    local tomorrow=$(date -v+1d '+%Y-%m-%d')
    echo "${tomorrow}T${hour}:${minute}:00+08:00"
}

# 计算N分钟后的ISO格式
get_minutes_later_iso() {
    local minutes="$1"
    date -v+"${minutes}M" '+%Y-%m-%dT%H:%M:%S+08:00'
}

# 解析时间字符串
parse_time_string() {
    local time_str="$1"
    
    # 移除空格和"点"、"分"等中文字符
    local clean_str=$(echo "$time_str" | sed 's/[点分]//g' | sed 's/ //g')
    
    # 提取小时和分钟
    if [[ "$clean_str" =~ ^([0-9]{1,2}):([0-9]{2})$ ]]; then
        # 格式: 13:45
        local hour="${BASH_REMATCH[1]}"
        local minute="${BASH_REMATCH[2]}"
    elif [[ "$clean_str" =~ ^([0-9]{1,2})([0-9]{2})$ ]]; then
        # 格式: 1345
        local hour="${BASH_REMATCH[1]}"
        local minute="${BASH_REMATCH[2]}"
    else
        echo "错误: 无法解析时间格式 '$time_str'" >&2
        return 1
    fi
    
    # 验证时间有效性
    if (( hour < 0 || hour > 23 )); then
        echo "错误: 小时 '$hour' 无效" >&2
        return 1
    fi
    
    if (( minute < 0 || minute > 59 )); then
        echo "错误: 分钟 '$minute' 无效" >&2
        return 1
    fi
    
    # 格式化为两位数
    printf "%02d:%02d" "$hour" "$minute"
}

# 主逻辑
main() {
    if [[ $# -eq 0 ]]; then
        show_help
        exit 0
    fi
    
    case "$1" in
        --now)
            get_now_iso
            ;;
        --tomorrow)
            if [[ -z "$2" ]]; then
                echo "错误: 需要提供时间参数" >&2
                exit 1
            fi
            get_tomorrow_iso "$2"
            ;;
        --add-minutes)
            if [[ -z "$2" ]]; then
                echo "错误: 需要提供分钟数" >&2
                exit 1
            fi
            get_minutes_later_iso "$2"
            ;;
        --parse)
            if [[ -z "$2" ]]; then
                echo "错误: 需要提供时间字符串" >&2
                exit 1
            fi
            parse_time_string "$2"
            ;;
        --help)
            show_help
            ;;
        *)
            echo "错误: 未知选项 '$1'" >&2
            show_help
            exit 1
            ;;
    esac
}

# 执行主函数
main "$@"