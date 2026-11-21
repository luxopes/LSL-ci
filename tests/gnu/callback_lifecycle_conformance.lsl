# lsl: link libwayland-server.so.0
# Zpětná volání z C (0.11.0): uvolnění záznamů (record_free), GDestroyNotify
# (callback_destroy), wl_listener proti skutečnému libwayland-server
# (wl_signal_emit_mutable) a hlídání hlavního vlákna. 10^6 cyklů
# vytvoření/uvolnění nesmí zvětšit RSS o víc než 1 MiB.
load glib

calls = []

function on_signal(data):
    calls.append(["first", data])
    return 0
end

function on_signal_second(data):
    calls.append(["second", data])
    return 0
end

function idle_once():
    calls.append(["idle", 0])
    return False
end

function never():
    return True
end

function resident_bytes():
    fields = readfile("/proc/self/statm").split(" ")
    return Int(fields[1]) * 4096
end

function cycle(count):
    index = 0
    while index < count:
        handle = glib.record_new(never, 0)
        call glib.record_free(handle)
        index += 1
    end
end

function foreign_thread():
    handle = glib.record_new(never, 0)
    call __lsl_qbe_call1(glib.callback_first(), handle)
    return 0
end

if arg(1) == "thread":
    # Podproces: zpětné volání z jiného vlákna musí proces ukončit.
    call glib.record_new(never, 0)
    worker = thread_spawn(foreign_thread)
    call thread_join(worker)
    print "foreign thread: not stopped"
    exit(0)
end

# 1. 10^6 cyklů record_new/record_free: počet záznamů i RSS stabilní.
base_count = glib.record_count()
call cycle(100000)
call gc()
before = resident_bytes()
call cycle(1000000)
call gc()
after = resident_bytes()
print "records after cycles:", glib.record_count() - base_count
print "rss stable (1 MiB):", abs(after - before) <= 1048576
handle = glib.record_new(never, 0)
print "free:", glib.record_free(handle), glib.record_free(handle)

# 2. GDestroyNotify: zdroj, který vrátí False, záznam uvolní sám.
count = glib.record_count()
idle = __lsl_qbe_call4(__lsl_symbol("g_idle_add_full"), 200, glib.callback_first(), glib.record_new(idle_once, 0), glib.callback_destroy())
call glib.pump()
print "idle destroy:", calls, glib.record_count() - count
calls = []
source = __lsl_qbe_call5(__lsl_symbol("g_timeout_add_full"), 0, 60000, glib.callback_first(), glib.record_new(never, 0), glib.callback_destroy())
print "timeout pending:", glib.record_count() - count
call __lsl_qbe_call1(__lsl_symbol("g_source_remove"), source)
print "timeout removed:", glib.record_count() - count

# 3. wl_listener: dva listenery na wl_signal, odpojení jednoho, uvolnění.
count = glib.record_count()
signal = __lsl_qbe_call1(__lsl_symbol("malloc"), 16)
call __lsl_qbe_call1(__lsl_symbol("wl_list_init"), signal)
first = glib.listener_new(on_signal)
second = glib.listener_new(on_signal_second)
# wl_signal_add: vložení na konec seznamu (za signal->listener_list.prev).
call __lsl_qbe_call2(__lsl_symbol("wl_list_insert"), __lsl_qbe_load64(signal), first)
call __lsl_qbe_call2(__lsl_symbol("wl_list_insert"), __lsl_qbe_load64(signal), second)
call __lsl_qbe_call2(__lsl_symbol("wl_signal_emit_mutable"), signal, 7)
print "emit:", calls
calls = []
call glib.listener_free(first)
call __lsl_qbe_call2(__lsl_symbol("wl_signal_emit_mutable"), signal, 9)
print "emit after free:", calls
print "listener records:", glib.record_count() - count
call glib.listener_free(second)
print "listener records after free:", glib.record_count() - count
print "signal list empty:", __lsl_qbe_load64(signal) == signal, __lsl_qbe_load64(signal + 8) == signal
call __lsl_qbe_call1(__lsl_symbol("free"), signal)

# 3b. Pohodlné obaly (0.11.2): jednorázové a odebrané zdroje uvolní záznam
# samy (timeout_add, idle_add předávají callback_destroy).
count = glib.record_count()
once_calls = [0]
function once():
    once_calls[0] += 1
    return False
end
function quit_loop():
    call glib.main_quit()
    return False
end
pending = []
for index in rang(1000):
    call glib.timeout_add(1, once)
    pending.append(glib.timeout_add(100000, once))
end
for index in rang(500):
    call glib.idle_add(once)
end
for id in pending:
    call glib.source_remove(id)
end
call glib.timeout_add(500, quit_loop)
call glib.main()
print "one-shot calls:", once_calls[0], "records left:", glib.record_count() - count

# 4. Zpětné volání z jiného vlákna ukončí proces (abort) s hláškou.
status = run(executable_path(), ["thread"])
print "foreign thread status:", status
