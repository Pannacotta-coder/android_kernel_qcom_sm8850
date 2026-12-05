# Port de los drivers Moto 6.1 → 6.12 (rama `moto-drivers`)

Base: `comb4-uni` (unified `lineage-24.0` + ACK `android16-6.12` 6.12.52).
Nada de esto se probó en hardware. La validación es de compilación/enlace
estático con `ddkcheck.py`/`symcheck.py` y `-Werror`.

## Resumen

| Driver | ¿Compila? | Fuentes | Warnings | Símbolos sin resolver | APIs adaptadas | Riesgo |
|---|---|---|---|---|---|---|
| `moto_sched` | **Sí** | 8/8 (MDPF on) · WALT 25/25 | 0 | 0 reales¹ | `android_task_vendor_data()`, `strscpy`, helpers uclamp de 6.12, `msched_ops` en WALT, `sched_moto_reinc_uclamp` reimplementado | **Alto**: toca el scheduler; sin prueba en HW; WALT parcheado |
| `moto_swap5` | **No** | 0/3 hybridswap · 1/2 zram-6.6 | — | — | `blk_alloc_disk`, `blk_queue_*`→`queue_limits`, `try_to_free_mem_cgroup_pages(+1)`, `mem_cgroup_id_tryget()` eliminado, hooks `alloc_pages_slowpath_start/end`, layout de `zram_table_entry` | **Inviable tal cual**: fork de zram + 9.6k líneas de mm; el propio Kconfig de Moto marca `HYBRIDSWAP_CORE` como `BROKEN` |
| `moto_binder` | **No** | 0 (no hay fuente) | — | — | — | **No es un port**: el `.ko` es un driver auxiliar de vendor hooks + netfilter; su fuente no está en `moto61` |

¹ `symcheck` deja `bpf_trace_run5/11`, que sí están exportados en el ACK:
`common/kernel/trace/bpf_trace.c:2368` usa `EXPORT_SYMBOL_GPL(bpf_trace_run##x)`
(generado por macro; `/tmp/exports.txt` no expande macros).

## 1. `moto_sched` — portado

Fuente: `moto61/drivers/moto_sched` (3453 líneas con headers).
El módulo depende de `sched-walt` (igual que el stock: `modinfo` dice
`depends: sched-walt`).

### Qué se hizo

1. **Fuentes** en `drivers/moto_sched/` (sin `Android.mk`/`BUILD.bazel` de 6.1;
   el build 6.12 va por `modules.bzl`).
2. **Adaptaciones 6.12**
   - El bloque WALT ya no vive en `p->android_vendor_data1[]` (48 bytes en el
     ACK) sino en la extensión dinámica de `task_struct`
     (`CONFIG_GKI_DYNAMIC_TASK_STRUCT_SIZE=y`). Se añadió `moto_walt_wts()` en
     `msched_common.h` y se usó `android_task_vendor_data()`.
   - `strlcpy()` → `strscpy()` en `msched_sysfs.c` y `mdpf/mdpf_sysfs.c`.
   - `uclamp_none()`, `uclamp_se_set()` y `for_each_clamp_id` ya existen en
     `kernel/sched/sched.h` de 6.12: se quitaron las copias de
     `msched_uclamp.h`.
   - `CONFIG_SCHED_MOTO_UNFAIR` y `CONFIG_MOTO_ENABLE_MDPF` se declaran en
     Kconfig (WALT y `drivers/moto_sched` respectivamente).
3. **Enganche con WALT** (10 archivos, +337/−10):
   - `include/linux/sched/walt.h`: `struct msched_ops` y prototipos
     (`set_moto_sched_ops`, `set_moto_sched_enabled`, `get_moto_sched_enabled`,
     `walt_moto_uclamp_ready`, `sched_moto_reinc_uclamp`).
   - `kernel/sched/walt/walt.c`: registro de ops, máscara de enable y
     `EXPORT_SYMBOL_GPL`; registro de los hooks restringidos
     `rtmutex_prepare_setprio`, `uclamp_eff_get` y `sched_fork_init`
     (equivalente a `moto61/kernel/sched/walt/walt.c:28-165`).
   - `kernel/sched/walt/walt_cfs.c`: prioridad/límite MVP de Moto (incluye
     `MOTO_BINDER_MVP=101`, `MOTO_TASK_BOOST_MVP=70`, `MOTO_LL_PIPE_MVP=103`),
     `queue_ux_task` en enqueue/dequeue y herencia/restauración de UX en los
     hooks de binder.
   - `kernel/sched/walt/moto_uclamp.c` (nuevo): implementa
     `sched_moto_reinc_uclamp()`. El original vivía en
     `moto61/kernel/sched/core.c:1732`; como `core.c` está en el ACK y no en
     `unified`, se replicó la contabilidad de buckets uclamp
     (`uclamp_rq_{inc,dec}_id`) en el módulo WALT. **Hay que mantenerla
     sincronizada con el ACK.**
   - `kernel/sched/walt/{Kconfig,Makefile,modules.bzl}` y
     `{Kconfig.msm,drivers/Makefile,drivers/modules.bzl}`: registro del módulo
     `CONFIG_MOTO_SCHED` y de `CONFIG_SCHED_MOTO_UNFAIR`.
4. **Build 6.12**: `Kbuild`/`Makefile`/`modules.bzl`/`Kconfig` con las mismas
   condiciones que 6.1 (`MOTO_MUTEX_INHERIT=y`, `MOTO_RWSEM_INHERIT=y`,
   `MOTO_FUTEX_INHERIT=n` como el stock; `MOTO_ENABLE_MDPF` opcional).

### Evidencia de compilación

`ddkcheck.py` fija `unified/include`; para validar la rama se usó una copia con
`DDK_UNI=<worktree>` (solo cambia esa línea). Comandos y resultado:

```
DDK_UNI=$PWD/work/moto XDEF=-DCONFIG_SCHED_WALT_NR_CPUS=8 \
  python3 /tmp/ddkcheck_wt.py moto_sched_final <worktree>/drivers/moto_sched \
  /tmp/moto_final.config ".,locking,mdpf,<harness>/common" \
  msched_main.c msched_sysfs.c msched_common.c locking/locking_main.c \
  locking/mutex.c locking/rwsem.c msched_uclamp.c mdpf/mdpf_sysfs.c
# [moto_sched_final] fuentes: 8  compilan: 8  errores: 0

# WALT completo (25 fuentes, incluido moto_uclamp.c)
# [walt_full_wt] fuentes: 25  compilan: 25  errores: 0

python3 herramientas/symcheck.py kc/harness/ddk_moto_sched_final kc/harness/ddk_walt_full_wt
# indefinidos=84 sin_resolver=2  -> bpf_trace_run11, bpf_trace_run5 (exportados)
```

Regresiones: WALT sin `CONFIG_SCHED_MOTO_UNFAIR` compila 2/2; `moto_sched` con
la config del stock ctwo (sin MDPF) compila 7/7.

`locking/futex.c` no compila (20 errores: `UX_TYPE_INHERIT_FUTEX`,
`moto_task_struct::lkinfo`, `sched_entity::statistics`). Es coherente con el
stock: `CONFIG_MOTO_FUTEX_INHERIT` no está activo y el Kconfig de 6.1 lo marca
`depends on ... && BROKEN`. Queda fuera del port, documentado.

### Riesgo

- Es scheduler: **no se probará en hardware**. Cualquier error de integración
  se manifiesta como hangs/regresiones de latencia.
- `sched_moto_reinc_uclamp` duplica lógica estática del ACK; si el ACK cambia,
  hay que actualizarla.
- El hook `android_vh_binder_wakeup_ilocked` que usaba 6.1 ya no existe en
  6.12. El `binder_ux_type_set` se cubre con
  `android_vh_binder_proc_transaction_finish` (que el driver ya registra para
  >= 6.6).
- `validate_mask()` devuelve `-ENODEV` hasta que el work de init de WALT
  registró los hooks (`walt_moto_uclamp_ready()`), así que MDPF debe habilitarse
  después de que cargue `sched-walt`.
- El target debe definir `CONFIG_SCHED_WALT_NR_CPUS` (8 en cliffs); sin él no
  compila el header de WALT. También requiere
  `CONFIG_GKI_DYNAMIC_TASK_STRUCT_SIZE=y` (de ahí sale
  `android_task_vendor_data()`) y `CONFIG_ANDROID_VENDOR_OEM_DATA=y` (para
  `android_oem_data1[]`); ambos están en la config de cliffs.

## 2. `moto_swap5` — análisis (no portado)

Tamaño real: hybridswap 9598 líneas (4 `.c` + 2 `.h`) + zram fork 2605 + 233 +
`zram_slot.h`; ~12.5k líneas. El `.ko` stock (164 KB) es un **fork de zram**,
no un módulo encima del zram del kernel: `moto61/drivers/block/zram/Makefile`
construye `moto_swap.o` con `hybridswap_*.o` cuando `CONFIG_ZRAM_MOTO_SWAP=y`.

### Pruebas de compilación contra 6.12

| Fuente | Resultado | Errores |
|---|---|---|
| `zram-6.6/zram_drv.c` + `zcomp.c` | 1/2 compilan | 12 |
| `hybridswap/{main,eswap,swapd}.c` | 0/3 compilan | ≥20 (corta el límite de errores) |

### APIs que cambiaron (evidencia)

- **Block layer (zram)**: `zram_drv.c:2263` `blk_alloc_disk()` ahora recibe
  `struct queue_limits *`; `blk_queue_physical_block_size`,
  `blk_queue_logical_block_size`, `blk_queue_io_min/io_opt`,
  `blk_queue_max_discard_sectors`, `blk_queue_max_write_zeroes_sectors` ya no
  existen (se configuran en `queue_limits`); `QUEUE_FLAG_NONROT`,
  `QUEUE_FLAG_SYNCHRONOUS` y `QUEUE_FLAG_STABLE_WRITES` desaparecieron
  (`zram_drv.c:2282-2308`). Son 12 errores mecánicos: **el zram sí es
  adaptable**.
- **Layout de zram incompatible**: `zram-6.6/zram_drv.h` usa
  `unsigned long flags` + bit spinlock y añade `hyb_extent`, `ZRAM_BATCHING_OUT`,
  `ZRAM_FROM_HYBRIDSWAP`, `ZRAM_MCGID_CLEAR`, `ZRAM_IN_BD`; 6.12 usa
  `unsigned int flags` + `spinlock_t lock` y no tiene `zram_slot.h`
  (`common/drivers/block/zram/` no lo incluye). Hybridswap no puede ser un
  módulo aparte: **hay que rebasar el fork de zram**.
- **MM**:
  - `try_to_free_mem_cgroup_pages()` pasó de 4 a 5 argumentos
    (`+ int *swappiness`): `common/mm/vmscan.c:6833` vs
    `moto61/mm/vmscan.c:7358`; rompe `hybridswap_main.c:73,553` y
    `hybridswap_swapd.c:104,1486`.
  - `mem_cgroup_id_tryget()`/`mem_cgroup_id_put_ref()` existían en
    `moto61/include/linux/memcontrol.h:838-839` y **desaparecieron en 6.12**
    (solo quedan `mem_cgroup_id_get_many/put_many`); rompe
    `hybridswap_eswap.c:158,204`.
- **Vendor hooks**: `android_vh_alloc_pages_slowpath(gfp,order,delta)` de 6.1
  (`moto61/include/trace/hooks/mm.h:83`) fue reemplazado por
  `android_vh_alloc_pages_slowpath_start/end` en 6.12
  (`common/include/trace/hooks/mm.h:316-319`); rompe
  `hybridswap_main.c:390,416,445`.
- **Kconfig**: `moto61/drivers/block/zram/Kconfig:80` declara
  `config HYBRIDSWAP_CORE` con **`depends on BROKEN`**. Moto mismo no lo
  consideraba listo en este árbol.

### Esfuerzo estimado

- Rebasear el delta zram (25 bloques `#ifdef CONFIG_HYBRIDSWAP` + flags/tabla)
  sobre `common/drivers/block/zram` (2905 líneas): **3–5 días** y revisión de
  writeback/compresión.
- Hybridswap (9.6k líneas, mm/memcg/UFS/SCSI, swapd, eswap): **2–4 semanas**
  con hardware; los cambios de `try_to_free_mem_cgroup_pages` y la
  desaparición de `mem_cgroup_id_tryget` obligan a rediseñar el tracking por
  memcg, no solo renombrar.
- Alternativa de bajo riesgo: usar el `zram.ko` de 6.12
  (`CONFIG_ZRAM=m`, ya en `out/.config`) y no portar hybridswap. El stock
  pierde el swap a UFS y el reclaim por memcg.

## 3. `moto_binder` — análisis (no portado)

La premisa "el binder de Moto es `drivers/android/binder.c`" **no se sostiene**
con las fuentes dadas:

- `moto61/drivers/android/binder.c` (7384 líneas) **no contiene ninguna marca
  Moto** (`grep -ci 'moto|motorola'` = 0). Su diff contra
  `common/drivers/android/binder.c` es la evolución 6.1→6.12 (487 líneas
  cambiadas), no un delta de Moto.
- El `moto_binder.ko` stock (texto 17 160 B) es un **driver auxiliar
  independiente**: `modinfo` da `depends:` vacío y sus 56 símbolos indefinidos
  incluyen `nf_register_net_hooks`/`nf_unregister_net_hooks`,
  `__tracepoint_android_vh_binder_{alloc_new_buf_locked,preset,reply,trans}`,
  `find_task_by_vpid`, `proc_create`, `kobject_uevent`. No enlaza contra
  `binder_linux` ni contra `binder.c`.
- **No hay fuente**: `find moto61 -iname '*moto_binder*'` y
  `grep -rl 'binder_status_enabled|binder_check_uid|binder_alloc_handler'`
  no devuelven nada. `moto61/drivers/android/` solo tiene el binder upstream.
- En 6.12 `CONFIG_ANDROID_BINDER_IPC` es **bool**
  (`common/drivers/android/Kconfig:4`), así que tampoco existe un
  `binder_linux.ko`: el binder es built-in.

### Viabilidad

Los 4 hooks que usa el `.ko` **sí existen** en 6.12
(`common/include/trace/hooks/binder.h:31,97,100,104`), así que una
reimplementación es posible en teoría. Pero sería **ingeniería inversa** del
comportamiento (ABI de `/proc/moto_binder/*`, filtro netfilter por UID,
uevent, política de estado), no un port: ~17 KB de texto y semántica no
documentada. Esfuerzo estimado: **1–2 semanas** + riesgo de ABI incorrecta.

Recomendación: pedir la fuente de `moto_binder` al proveedor. Si no aparece,
no portarlo; el binder 6.12 ya trae las optimizaciones de low-latency y los
hooks que el driver necesita.

## Reproducir

```bash
cd <harness>
sed 's|^UNI = W + "/unified"|UNI = os.environ.get("DDK_UNI", W + "/unified")|' \
    herramientas/ddkcheck.py > /tmp/ddkcheck_wt.py
export DDK_UNI=$PWD/work/moto
XDEF=-DCONFIG_SCHED_WALT_NR_CPUS=8 python3 /tmp/ddkcheck_wt.py ...
```

`XDEF` es necesario porque `ddkcheck.py` solo convierte `CONFIG_*=y|m` a `-D`;
`CONFIG_SCHED_WALT_NR_CPUS` es entero.
