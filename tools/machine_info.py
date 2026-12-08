"""Collect hardware and software details of the benchmark machine (Windows or Linux)."""
import json
import os
import platform
import subprocess


def _ps(cmd):
    try:
        r = subprocess.run(["powershell", "-NoProfile", "-Command", cmd],
                           capture_output=True, text=True, timeout=60)
        return r.stdout.strip()
    except Exception:
        return ""


def collect(build_dir=None):
    info = {
        "hostname": platform.node(),
        "os": f"{platform.system()} {platform.release()} ({platform.version()})",
        "python": platform.python_version(),
        "logical_cpus": os.cpu_count(),
    }
    if platform.system() == "Windows":
        raw = _ps("Get-CimInstance Win32_Processor | Select-Object Name,NumberOfCores,"
                  "NumberOfLogicalProcessors,MaxClockSpeed,L2CacheSize,L3CacheSize | ConvertTo-Json")
        try:
            p = json.loads(raw)
            if isinstance(p, list):
                p = p[0]
            info.update({
                "cpu": p.get("Name", "").strip(),
                "physical_cores": p.get("NumberOfCores"),
                "logical_cpus": p.get("NumberOfLogicalProcessors"),
                "base_clock_mhz": p.get("MaxClockSpeed"),
                "l2_kb": p.get("L2CacheSize"),
                "l3_kb": p.get("L3CacheSize"),
            })
        except Exception:
            info["cpu"] = platform.processor()
        mem = _ps("(Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory")
        try:
            info["ram_gb"] = round(int(mem) / 2**30, 1)
        except Exception:
            pass
        info["power_plan"] = _ps("powercfg /getactivescheme")
        info["on_ac_power"] = _ps("(Get-CimInstance -Namespace root/wmi -ClassName BatteryStatus "
                                  "-ErrorAction SilentlyContinue).PowerOnline")
    else:
        try:
            txt = open("/proc/cpuinfo").read()
            for line in txt.splitlines():
                if line.lower().startswith(("model name", "hardware", "cpu model")):
                    info["cpu"] = line.split(":", 1)[1].strip()
                    break
        except Exception:
            info["cpu"] = platform.processor()
    if build_dir:
        try:
            info["compiler"] = open(os.path.join(build_dir, "compiler.txt")).read().splitlines()[0]
        except Exception:
            pass
    return info


if __name__ == "__main__":
    print(json.dumps(collect(), indent=2))
