import os
import re

def apply_hook(decompiled_dir, app_profile, verbose=False):
    """
    Hook: Optimizes AliPlayer startup speed, rebuffer recovery, and backward seek cache:
    1. In setPlayerConfig (anchored by 'Aliplayer config:'):
       - config.mStartBufferDuration = 500 (0x1f4)    # fast first frame (stock, not 2500ms!)
       - config.mHighBufferDuration = 3000 (0xbb8)    # fast recovery after rebuffer/seek
       - config.mMaxBufferDuration = 60000 (0xea60)   # 60s forward buffer
       - config.mMaxBackwardBufferDurationMs = 30000L (0x7530) # 30s backward seek cache in RAM
       - config.mNetworkTimeout = 15000 (0x3a98)
       - config.mNetworkRetryCount = 3 (0x3)
       - Logs 60000 for 'Aliplayer config:'
       - Sets this.s to 60000L
    2. In CacheConfig method g0 (anchored by 'video_cache' and CacheConfig):
       - Overwrites cacheConfig.mMaxSizeMB with 1024 (0x400) (later capped to 256MB by manage_cache)
    3. In ORPlayerPreloadManager (anchored by 'ORPlayerPreload'):
       - Keeps preload duration at balanced 4000ms (0xfa0) instead of heavy 10000ms (0x2710)
    """
    # 1. Locate AliPlayer wrapper class containing 'Aliplayer config:'
    aliplayer_file = None
    for root, dirs, files in os.walk(decompiled_dir):
        for f in files:
            if f.endswith('.smali'):
                fpath = os.path.join(root, f)
                try:
                    with open(fpath, 'r', encoding='utf-8', errors='ignore') as fp:
                        if '"Aliplayer config:"' in fp.read():
                            aliplayer_file = fpath
                            break
                except Exception:
                    pass
        if aliplayer_file:
            break

    if not aliplayer_file:
        raise RuntimeError("Anchor 'Aliplayer config:' not found in any smali file in decompiled directory!")

    with open(aliplayer_file, 'r', encoding='utf-8') as f:
        content = f.read()

    # Anchor 1: Find setPlayerConfig method
    m1 = re.search(r'(\.method\s+[^\n]*\n(?:(?!\.method).)*?\"Aliplayer config:\".*?\.end method)', content, re.DOTALL)
    if not m1:
        raise RuntimeError(f"Method containing 'Aliplayer config:' anchor not found in {aliplayer_file}!")

    m1_orig = m1.group(1)

    # Verify required fields
    required_fields = [
        'mMaxBufferDuration:I',
        'mHighBufferDuration:I',
        'mStartBufferDuration:I',
        'mNetworkRetryCount:I',
        'mNetworkTimeout:I'
    ]
    for rf in required_fields:
        if rf not in m1_orig:
            raise RuntimeError(f"Required field {rf} not found in setPlayerConfig method in {aliplayer_file}!")

    m1_patched = m1_orig

    # Check if already patched
    if '# AliPlayer Anti-Buffering Overrides' not in m1_patched:
        m_disable = re.search(r'(iput-boolean\s+\w+,\s+(\w+),\s+Lcom/aliyun/player/nativeclass/PlayerConfig;->mDisableVideo:Z)', m1_patched)
        if not m_disable:
            raise RuntimeError(f"Anchor instruction mDisableVideo not found in setPlayerConfig in {aliplayer_file}!")

        cfg_reg = m_disable.group(2)
        overrides = f'''\\g<1>

    # AliPlayer Anti-Buffering Overrides
    const/16 v1, 0x1f4

    iput v1, {cfg_reg}, Lcom/aliyun/player/nativeclass/PlayerConfig;->mStartBufferDuration:I

    const/16 v1, 0xbb8

    iput v1, {cfg_reg}, Lcom/aliyun/player/nativeclass/PlayerConfig;->mHighBufferDuration:I

    const v1, 0xea60

    iput v1, {cfg_reg}, Lcom/aliyun/player/nativeclass/PlayerConfig;->mMaxBufferDuration:I

    const-wide/16 v2, 0x7530

    iput-wide v2, {cfg_reg}, Lcom/aliyun/player/nativeclass/PlayerConfig;->mMaxBackwardBufferDurationMs:J

    const/16 v1, 0x3a98

    iput v1, {cfg_reg}, Lcom/aliyun/player/nativeclass/PlayerConfig;->mNetworkTimeout:I

    const/4 v1, 0x3

    iput v1, {cfg_reg}, Lcom/aliyun/player/nativeclass/PlayerConfig;->mNetworkRetryCount:I'''

        m1_patched = re.sub(
            r'(iput-boolean\s+\w+,\s+' + re.escape(cfg_reg) + r',\s+Lcom/aliyun/player/nativeclass/PlayerConfig;->mDisableVideo:Z)',
            overrides,
            m1_patched
        )

        # Overwrite logcat buffer value: invoke-virtual {p1}, Lbo/d;->g()I / move-result v1 -> const v1, 0xea60
        pattern_log_val = r'invoke-virtual\s+\{[^}]+\},\s+L[^;]+;->g\(\)I\s+move-result\s+(v\d+)\s+invoke-static\s+\{\1\},\s+Ljava/lang/Integer;->valueOf\(I\)Ljava/lang/Integer;'
        if not re.search(pattern_log_val, m1_patched):
            raise RuntimeError("Instruction pattern for logcat max buffer value not found in setPlayerConfig!")

        m1_patched = re.sub(
            pattern_log_val,
            r'const \1, 0xea60\n\n    invoke-static {\1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;',
            m1_patched
        )

        # Ensure logcat prints 'Aliplayer config:60000'
        pattern_append = r'(invoke-virtual\s+\{v3,\s+v2\},\s+Ljava/lang/StringBuilder;->append\(Ljava/lang/Object;\)Ljava/lang/StringBuilder;)'
        if re.search(pattern_append, m1_patched):
            m1_patched = re.sub(
                pattern_append,
                r'\g<1>\n\n    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;\n\n    move-result-object v3\n\n    const-string v4, "Aliplayer"\n\n    invoke-static {v4, v3}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I\n\n    sget-object v4, Ljava/lang/System;->out:Ljava/io/PrintStream;\n\n    invoke-virtual {v4, v3}, Ljava/io/PrintStream;->println(Ljava/lang/String;)V',
                m1_patched
            )

        # Overwrite this.s assignment: invoke-virtual {p1}, Lbo/d;->g()I / move-result p1 -> const p1, 0xea60
        pattern_this_s = r'(:cond_2\s+)invoke-virtual\s+\{[^}]+\},\s+L[^;]+;->g\(\)I\s+move-result\s+(\w+)'
        if not re.search(pattern_this_s, m1_patched):
            raise RuntimeError("Instruction pattern for this.s max buffer assignment not found in setPlayerConfig!")

        m1_patched = re.sub(
            pattern_this_s,
            r'\g<1>const \2, 0xea60',
            m1_patched
        )

        content = content.replace(m1_orig, m1_patched)
    elif 'mMaxBackwardBufferDurationMs' not in m1_patched:
        # Upgrade previously patched block (2500/8000/120000 -> 500/3000/60000 + 30s backward buffer)
        m1_patched = m1_patched.replace('const/16 v1, 0x9c4', 'const/16 v1, 0x1f4')
        m1_patched = m1_patched.replace('const/16 v1, 0x1f40', 'const/16 v1, 0xbb8')
        m1_patched = m1_patched.replace('const v1, 0x1d4c0', 'const v1, 0xea60')
        m1_patched = m1_patched.replace('const p1, 0x1d4c0', 'const p1, 0xea60')
        m1_patched = m1_patched.replace('const/4 v1, 0x5\n\n    iput v1, v0, Lcom/aliyun/player/nativeclass/PlayerConfig;->mNetworkRetryCount:I', 'const/4 v1, 0x3\n\n    iput v1, v0, Lcom/aliyun/player/nativeclass/PlayerConfig;->mNetworkRetryCount:I')
        m1_patched = re.sub(
            r'(const v1, 0xea60\s+iput v1,\s+(\w+),\s+Lcom/aliyun/player/nativeclass/PlayerConfig;->mMaxBufferDuration:I)',
            r'\g<1>\n\n    const-wide/16 v2, 0x7530\n\n    iput-wide v2, \2, Lcom/aliyun/player/nativeclass/PlayerConfig;->mMaxBackwardBufferDurationMs:J',
            m1_patched,
            count=1,
        )
        content = content.replace(m1_orig, m1_patched)

    # Anchor 2: CacheConfig method
    m2 = re.search(r'(\.method\s+[^\n]*\n(?:(?!\.method).)*?\"video_cache\"(?:(?!\.method).)*?CacheConfig.*?\.end method)', content, re.DOTALL)
    if not m2:
        raise RuntimeError(f"CacheConfig method containing 'video_cache' anchor not found in {aliplayer_file}!")

    m2_orig = m2.group(1)
    if 'Lcom/aliyun/player/nativeclass/CacheConfig;->mMaxSizeMB:I' not in m2_orig:
        raise RuntimeError(f"CacheConfig.mMaxSizeMB with type 'I' not found in {aliplayer_file}!")

    if '0x400' not in m2_orig and '0x100' not in m2_orig:
        pattern_cache = r'(iput\s+(\w+),\s+(\w+),\s+Lcom/aliyun/player/nativeclass/CacheConfig;->mMaxSizeMB:I)'
        if not re.search(pattern_cache, m2_orig):
            raise RuntimeError("Instruction pattern 'iput ..., ...->mMaxSizeMB:I' not found in CacheConfig method!")

        m2_patched = re.sub(
            pattern_cache,
            r'\g<1>\n\n    const/16 \2, 0x400\n\n    iput \2, \3, Lcom/aliyun/player/nativeclass/CacheConfig;->mMaxSizeMB:I',
            m2_orig
        )
        content = content.replace(m2_orig, m2_patched)

    with open(aliplayer_file, 'w', encoding='utf-8') as f:
        f.write(content)

    if verbose:
        print(f"  -> Patched AliPlayer buffer settings and CacheConfig in {os.path.basename(aliplayer_file)}")

    # Anchor 3: ORPlayerPreloadManager
    preload_file = None
    for root, dirs, files in os.walk(decompiled_dir):
        for f in files:
            if f == 'ORPlayerPreloadManager.smali':
                preload_file = os.path.join(root, f)
                break
        if preload_file:
            break

    if preload_file:
        with open(preload_file, 'r', encoding='utf-8') as f:
            p_content = f.read()

        if 'const-wide/16 v0, 0x2710' in p_content:
            p_content = p_content.replace('const-wide/16 v0, 0x2710', 'const-wide/16 v0, 0xfa0')
            with open(preload_file, 'w', encoding='utf-8') as f:
                f.write(p_content)
            if verbose:
                print(f"  -> Restored preload duration to balanced 4s in {os.path.basename(preload_file)}")
        elif 'const-wide/16 v0, 0xfa0' in p_content:
            if verbose:
                print(f"  -> Preload duration already 4s in {os.path.basename(preload_file)}")
        else:
            raise RuntimeError("Constant 'const-wide/16 v0, 0xfa0' not found in ORPlayerPreloadManager!")
    else:
        raise RuntimeError("ORPlayerPreloadManager.smali not found in decompiled directory!")

    # Anchor 4: LongVodPlayerView.getPlayTimeoutStream()
    # Raise premature 10s HW-decoder kill timeout to 25s so large 1080p MP4 headers
    # downloading cleanly at high speed aren't aborted and restarted on CPU SW decode.
    lv_file = None
    for root, dirs, files in os.walk(decompiled_dir):
        for f in files:
            if f == 'LongVodPlayerView.smali':
                lv_file = os.path.join(root, f)
                break
        if lv_file:
            break

    if lv_file:
        with open(lv_file, 'r', encoding='utf-8') as f:
            lv_content = f.read()
        m_to = re.search(r'(\.method private final getPlayTimeoutStream\(\)J\n.*?\.end method)', lv_content, re.DOTALL)
        if m_to and '0x61a8' not in m_to.group(1):
            new_method = (
                '.method private final getPlayTimeoutStream()J\n'
                '    .locals 2\n\n'
                '    const-wide/16 v0, 0x61a8\n\n'
                '    return-wide v0\n'
                '.end method'
            )
            lv_content = lv_content.replace(m_to.group(1), new_method, 1)
            with open(lv_file, 'w', encoding='utf-8') as f:
                f.write(lv_content)
            if verbose:
                print(f"  -> Raised playTimeoutStream to 25s in {os.path.basename(lv_file)}")

    print(f"  -> Successfully applied AliPlayer optimizations (start=0.5s, high=3s, max=60s, backward=30s, retry=3, preload=4s, hwTimeout=25s)")
