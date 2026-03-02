#!/bin/bash
# 创建一次性提醒脚本

# 默认值
DEFAULT_USER_ID="telegram:6220038572"
DEFAULT_EMOJI="🐱"

# 显示帮助信息
show_help() {
    echo "创建一次性提醒脚本"
    echo "用法: $0 [选项]"
    echo ""
    echo "选项:"
    echo "  --name NAME         提醒名称（必需）"
    echo "  --time TIME         提醒时间，支持格式："
    echo "                      - ISO格式: 2026-03-02T13:45:00+08:00"
    echo "                      - 相对时间: +20m (20分钟后)"
    echo "                      - 具体时间: 13:45 (今天该时间)"
    echo "  --message MSG       提醒消息内容（必需）"
    echo "  --to USER_ID        目标用户ID (默认: $DEFAULT_USER_ID)"
    echo "  --emoji EMOJI       表情符号 (默认: $DEFAULT_EMOJI)"
    echo "  --dry-run           只显示命令，不执行"
    echo "  --help              显示此帮助信息"
    echo ""
    echo "示例:"
    echo "  $0 --name '喝水提醒' --time '13:45' --message '该喝水啦'"
    echo "  $0 --name '开会提醒' --time '+20m' --message '该开会啦'"
    echo "  $0 --name '起床提醒' --time '09:00' --message '该起床啦' --emoji '⏰'"
}

# 解析时间字符串
parse_time() {
    local time_str="$1"
    
    # 如果是ISO格式，直接返回
    if [[ "$time_str" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}T ]]; then
        echo "$time_str"
        return 0
    fi
    
    # 如果是相对时间格式（如+20m）
    if [[ "$time_str" =~ ^\+[0-9]+[mh]$ ]]; then
        echo "$time_str"
        return 0
    fi
    
    # 尝试解析具体时间（如13:45）
    if [[ "$time_str" =~ ^([0-9]{1,2}):([0-9]{2})$ ]]; then
        local hour="${BASH_REMATCH[1]}"
        local minute="${BASH_REMATCH[2]}"
        
        # 验证时间有效性
        if (( hour < 0 || hour > 23 )); then
            echo "错误: 小时 '$hour' 无效" >&2
            return 1
        fi
        
        if (( minute < 0 || minute > 59 )); then
            echo "错误: 分钟 '$minute' 无效" >&2
            return 1
        fi
        
        # 格式化为ISO格式（今天）
        local today=$(date '+%Y-%m-%d')
        printf "%sT%02d:%02d:00+08:00" "$today" "$hour" "$minute"
        return 0
    fi
    
    # 尝试解析中文时间格式（如13点45分）
    if [[ "$time_str" =~ ([0-9]{1,2})点([0-9]{2})分 ]]; then
        local hour="${BASH_REMATCH[1]}"
        local minute="${BASH_REMATCH[2]}"
        
        # 验证时间有效性
        if (( hour < 0 || hour > 23 )); then
            echo "错误: 小时 '$hour' 无效" >&2
            return 1
        fi
        
        if (( minute < 0 || minute > 59 )); then
            echo "错误: 分钟 '$minute' 无效" >&2
            return 1
        fi
        
        # 格式化为ISO格式（今天）
        local today=$(date '+%Y-%m-%d')
        printf "%sT%02d:%02d:00+08:00" "$today" "$hour" "$minute"
        return 0
    fi
    
    echo "错误: 无法解析时间格式 '$time_str'" >&2
    return 1
}

# 创建提醒任务
create_reminder() {
    local name="$1"
    local time="$2"
    local message="$3"
    local to="$4"
    local emoji="$5"
    local dry_run="$6"
    
    # 构建完整消息
    local full_message="${message} ${emoji}"
    
    # 构建命令
    local cmd="openclaw cron add --name \"$name\" --at \"$time\" --message \"$full_message\" --to \"$to\" --delete-after-run"
    
    if [[ "$dry_run" == "true" ]]; then
        echo "干运行模式，命令如下:"
        echo "$cmd"
        return 0
    fi
    
    echo "正在创建提醒任务..."
    echo "名称: $name"
    echo "时间: $time"
    echo "消息: $full_message"
    echo "目标: $to"
    echo ""
    
    # 执行命令
    eval "$cmd"
    
    if [[ $? -eq 0 ]]; then
        echo ""
        echo "✅ 提醒任务创建成功！"
        echo "任务将在指定时间执行，执行后自动删除。"
    else
        echo ""
        echo "❌ 创建提醒任务失败！"
        return 1
    fi
}

# 主逻辑
main() {
    # 默认值
    local name=""
    local time=""
    local message=""
    local to="$DEFAULT_USER_ID"
    local emoji="$DEFAULT_EMOJI"
    local dry_run="false"
    
    # 解析参数
    while [[ $# -gt 0 ]]; do
        case "$1" in
            --name)
                name="$2"
                shift 2
                ;;
            --time)
                time="$2"
                shift 2
                ;;
            --message)
                message="$2"
                shift 2
                ;;
            --to)
                to="$2"
                shift 2
                ;;
            --emoji)
                emoji="$2"
                shift 2
                ;;
            --dry-run)
                dry_run="true"
                shift
                ;;
            --help)
                show_help
                exit 0
                ;;
            *)
                echo "错误: 未知选项 '$1'" >&2
                show_help
                exit 1
                ;;
        esac
    done
    
    # 验证必需参数
    if [[ -z "$name" ]]; then
        echo "错误: 必须提供提醒名称 (--name)" >&2
        show_help
        exit 1
    fi
    
    if [[ -z "$time" ]]; then
        echo "错误: 必须提供提醒时间 (--time)" >&2
        show_help
        exit 1
    fi
    
    if [[ -z "$message" ]]; then
        echo "错误: 必须提供提醒消息 (--message)" >&2
        show_help
        exit 1
    fi
    
    # 解析时间
    local parsed_time
    parsed_time=$(parse_time "$time")
    if [[ $? -ne 0 ]]; then
        echo "$parsed_time" >&2
        exit 1
    fi
    
    # 创建提醒
    create_reminder "$name" "$parsed_time" "$message" "$to" "$emoji" "$dry_run"
}

# 执行主函数
main "$@"