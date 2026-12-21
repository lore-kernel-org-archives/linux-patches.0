Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873916;
	b=QCoVAJ55lN+3VPd5+C+0zz3fGwNO4XqmuRodDTSt81u5GT9KUtB0+JHWvIsMjdpmDQNR
	 xrm3I9O9WlOUUpluhN9AjDKr3y7Fud3HNFjHBdu5InE0MPggRavUzg//U2ryEiQpFQ81s
	 ifCcJfusY72H016i2o/rWJm36orizlrnK1w5kRildxPaUUNsV6Qgf6wigvsnmxs3tjeJ8
	 jJGrJBo/u/YxtCO8l1p93wobxQZHa6tPA1J1JyupYHb17vuowvCvQunkxV3vpxpIvER4x
	 eRIq97puq7rdpro0yHuVUqfOfB/ywCdVTBk2y1L99fnrTzhG/kgLye9BzXldvATGYnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873916;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=MDlcpsUvZE+BYw+zTMVk6G8htinD0MmlQI9fXtWXzZQ=;
	b=hURwEMiAavawUmNiZSO1n++iESxIZA1G6Uu2zGx8nuHwT6G+Wh6dSqwrnJksvxfDmX43
	 d8ok+DQEDpuQOJF1RQISYzVrr4Q0Q+a68OZbndDUOAI8tP/o6SCQRuqKR+HKP6fqz3KQT
	 KQUEGR1si38ZvCjsXVJGeuLsXpFG9jVc0FAapdoHKb9ung6xUqerJ+vc1IV+FWkp4KPFI
	 o/fpWCwlyjDKEwmqyXbHYtHm9kwZqwIV7ZFmHaIQ76sCWLxJX8tvdjqFFKboM2aLdcMAo
	 kerUbFE6ZhoHjIUgDOvqdbp9INFGLbWN7bOKanCBvK8TnGwTwmAfgRnU/cOo4uMizTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ytf1esCI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 209286089022;
	Mon, 21 Dec 2026 17:25:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ytf1esCI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 53ED91F000DE;
	Mon, 21 Dec 2026 17:25:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873916;
	bh=MDlcpsUvZE+BYw+zTMVk6G8htinD0MmlQI9fXtWXzZQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ytf1esCInLUdPhcZLAJAUiWa2S9vEJ2GwXK2kKgbhu9+YfIGg2YgoOojI5pq5ap5Q
	 Q0iU9UHVNHuJDvotMz04TWfzgg22ASJ2w1QMfUaKkxJBUzli3rT/wqb067FARMhU4b
	 cueEOnau4vjiz9VzkdPJ7MkDRw/kTW1LE16QybTpO/yeUGKURAUG97Jd98FFmBZGAu
	 EkcPuwSzm8Ao/xmUGEOyxHGDRJMFxtJMp8mt7s3N+u+n1+Ah4yUwqmQk2HXspqCglV
	 Taj9PQNExmZiDrR4hVlA91G8o9quS3WbP9pksAup3TqP+2ueDgDJjIsB4Jd0ycLDqr
	 e5OBHnG+5aXEA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Grzegorz Nitka <grzegorz.nitka@intel.com>,
	Przemyslaw Korba <przemyslaw.korba@intel.com>,
	Alexander Nowlin <alexander.nowlin@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	jesse.brandeburg@intel.com,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ice: monitor TSPLL lock from PTP periodic worker
Date: Mon, 21 Dec 2026 11:55:02 -0500
Message-ID: <20261221171316.1184659-387-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261221171316.1184659-1-sashal@kernel.org>
References: <20261221171316.1184659-1-sashal@kernel.org>
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Grzegorz Nitka <grzegorz.nitka@intel.com>

[ Upstream commit e72d09173c1219272c70895eb5181f416f9113d7 ]

On E825 devices that own the source timer, the TSPLL can lose lock when
the TCXO or TIME_REF signal is disrupted. Recovery requires re-enabling
the TSPLL via CGU register writes; without it, the PHC keeps running on
a degraded reference indefinitely.

The DPLL periodic worker (ice_dpll_periodic_work()) would be a natural
home for this monitoring, but placing it there has two problems:

  1. ice_dpll_init_e825() sets ICE_FLAG_DPLL only after all initialization
     steps succeed. If any earlier step fails, the driver would run
     without any TSPLL recovery mechanism.

  2. When CONFIG_DPLL=n, the DPLL worker is compiled out and TSPLL
     recovery would be silently absent.

Add the monitor to ice_ptp_periodic_work() instead, which always runs on
E825 owner PFs regardless of DPLL init state or config. Introduce two
small helpers, ice_tspll_lost_lock_e825c() and ice_tspll_restart_e825c(),
which encapsulate the CGU register reads/writes required to observe and
recover the TSPLL.

Cache the observed lock state in pf->ptp.tspll_locked using
WRITE_ONCE()/READ_ONCE() so a follow-up change can consume it from the
DPLL periodic worker (for user-space notification via
dpll_device_change_ntf()) and drop the redundant poll+recovery from
that path. Precise synchronization is not required: both workers converge
on the same value within one poll period.

Reviewed-by: Przemyslaw Korba <przemyslaw.korba@intel.com>
Signed-off-by: Grzegorz Nitka <grzegorz.nitka@intel.com>
Tested-by: Alexander Nowlin <alexander.nowlin@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The E825 TimeSync PLL recovery in this commit belongs in 7.3.6. The
hardware support is already here, nothing in the driver re-locks the PLL
after a reference-clock glitch, and the change is a self-contained
workaround.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [ice] [monitor/add] Poll the E825 TimeSync PLL
from the PTP periodic worker and re-enable it when lock is lost.

**Step 1.2:** Record: Reviewed-by: Przemyslaw Korba
<przemyslaw.korba@intel.com>. Tested-by: Alexander Nowlin
<alexander.nowlin@intel.com>. Signed-off-by: Grzegorz Nitka, then Tony
Nguyen (Intel wired LAN maintainer). No Fixes:, no Reported-by:, no Cc:
stable, no Link:. Absence of those tags is expected for this review and
is not treated as a negative signal.

**Step 1.3:** Record: On an E825 PF that owns the source timer, a
disrupted TCXO or TIME_REF drops TSPLL lock. The PLL does not reacquire
by itself; the driver must toggle the CGU enable bit. Until that
happens, the PTP hardware clock keeps running from a degraded reference.
The author rejects the DPLL worker as the place to do this, because
`ice_dpll_init_e825()` sets `ICE_FLAG_DPLL` only after every init step
succeeds, and because `CONFIG_DPLL=n` compiles that worker out. The new
`pf->ptp.tspll_locked` cache is for a later DPLL notification patch. No
kernel version range is named.

**Step 1.4:** Record: This is a hardware-recovery fix, not a disguised
cleanup. The cached lock flag is scaffolding for the follow-up DPLL
export; the poll-and-restart path is complete without that follow-up.

## Phase 2: Diff analysis

**Step 2.1:** Record: `ice_ptp.c` +70, `ice_ptp.h` +11, `ice_tspll.c`
+86/−1, `ice_tspll.h` +4. 170 insertions, 1 deletion, four files, one
driver. Functions added: `ice_ptp_tspll_monitor()`,
`ice_tspll_lost_lock_e825c()`, `ice_tspll_restart_e825c()`,
`ice_tspll_get_clk_src()`. `ice_tspll_clk_src_str()` goes from static to
global. Call sites added in `ice_ptp_periodic_work()`,
`ice_ptp_rebuild_owner()`, and `ice_ptp_init()`. Scope: single-driver
surgical addition.

**Step 2.2:** Record:
- Before, `ice_ptp_periodic_work()` only refreshed the cached PHC time
  and poked a stuck Tx timestamp interrupt. After, an E825 owner PF also
  reads `ICE_CGU_RO_LOCK` and, if `ICE_CGU_RO_LOCK_TRUE_LOCK` is clear,
  clears `ICE_CGU_R23_R24_TSPLL_ENABLE`, sleeps 1–2 ms, and sets the
  enable bit again.
- Rebuild after a successful `ice_tspll_init()` marks the PLL locked and
  zeroes the retry counter.
- Init sets `tspll_locked = true` before hardware init.
  `tspll_lock_retries` is not cleared there.
- Normal path when the PLL is locked: one sideband CGU read every 500
  ms. Error path: rate-limited AQ errors, no restart. Recovery path: the
  enable toggle, only while the lock bit is clear.

**Step 2.3:** Record: Hardware workaround / logic fix. E825 TSPLL lock
loss is not recovered anywhere in the current driver. The restart
sequence is the same enable toggle already used inside
`ice_tspll_cfg_e825c()` (`ICE_CGU_R23`, bit 24, with
`usleep_range(USEC_PER_MSEC, 2 * USEC_PER_MSEC)`). `WRITE_ONCE` on the
bool is for a later reader; nothing in this commit reads it.

**Step 2.4:** Record: The register sequence matches existing init code,
and the monitor bails out unless `mac_type == ICE_MAC_GENERIC_3K_E825`
and `ice_pf_src_tmr_owned()`. Healthy systems only gain one CGU read per
poll. While the lock bit stays clear, every poll disables the PLL for
1–2 ms. `ice_ptp_update_cached_phctime()` returns `-EAGAIN` when
`ICE_CFG_BUSY` is set, and the worker then requeues in 10 ms, so a lost
lock overlapping ring/link reconfiguration restarts the PLL about 100
times a second. That window is already a broken clock. A reference that
flaps locked/unlocked also emits an unrate-limited `dev_warn` plus
`dev_info` per transition. No new userspace API, no lock taken, no
cross-subsystem change.

## Phase 3: Git history

**Step 3.1:** Record: `ice_ptp_periodic_work()` dates to 77a781155a65
(Jacob Keller, 2021). E825 TSPLL programming, including the `TRUE_LOCK`
check that returns `-EBUSY` at init and the sticky-bit clear so the lock
bit shows the current state, comes from Karol Kolacinski’s May/June 2025
series (`be7f0c1f47c75` moved TSPLL into `ice_tspll.c`; `df3f3c5645be`
added the 1 ms lock wait). That code is in this tree. There has never
been a runtime re-lock.

**Step 3.2:** Record: No Fixes: tag. Not applicable. The gap has existed
since E825 TSPLL init landed.

**Step 3.3:** Record: Recent `ice_ptp.c` history in this tree is other
PTP fixes (SRCU port refs, Tx timestamp `in_use`, E822 calibration).
Recent `ice_tspll.c` history is the 2025 TSPLL split and E825 register
fixes. This commit is patch 1 of 3 on net-next (`e72d09173c12`, parent
`ab217fbb9b21`). Patches 2 and 3 (`41dfc378867f`, `97bd063c08a2`) add a
TSPLL DPLL device, a TIME_REF pin, and a per-interface clock id. Those
are new userspace DPLL behavior and are not required for the restart.

**Step 3.4:** Record: Grzegorz Nitka already has E825 PTP/DPLL commits
in this tree, including `e075d7768386` (E825 TX ref clock) and
`5db36ee62849` (TXC DPLL device). He is a regular Intel ice PTP author,
not an outside drive-by.

**Step 3.5:** Record: Standalone for the recovery. It uses
`ice_read_cgu_reg()`, `ice_write_cgu_reg()`, `ICE_CGU_RO_LOCK`,
`ICE_CGU_R23`, `ICE_CGU_R23_R24_TSPLL_ENABLE`,
`ICE_CGU_R23_R24_TIME_REF_SEL`, `enum ice_clk_src`, and
`ice_pf_src_tmr_owned()`, all present. The v2/v3 mailing-list change
that takes `pf->dplls.lock` around the monitor is for the new DPLL set
callback in patch 2. This tree has no runtime writer of CGU R23 except
`ice_tspll_cfg_e825c()` during init/rebuild, and
`ice_ptp_prepare_for_reset()` cancels the PTP work before rebuild. Patch
1 does not need that mutex.

`e72d09173c12` is not an ancestor of HEAD. `ice_tspll.c`, `ice_tspll.h`,
and `ice_common.h` are identical between HEAD and the parent.
`ice_ptp_periodic_work()`, `ice_ptp_rebuild_owner()`, and the `struct
ice_ptp` tail match. The only apply snag is the top of `ice_ptp.c`: this
tree has extra `#include <linux/rculist.h>`, `srcu.h`, and `wait_bit.h`.

## Phase 4: Mailing list

**Step 4.1:** Record: `b4 dig -c e72d09173c12` matched https://patch.msg
id.link/20260803113507.1858083-2-grzegorz.nitka@intel.com (`[PATCH v3
iwl-next 1/3]`). Cover letter: https://patchew.org/linux/20260803113507.
1858083-1-grzegorz.nitka@intel.com/ (“ice: expose TSPLL state on E825
through dpll subsystem”). Revisions: v1 around 2026-07-28, v2 around
2026-07-31, v3 on 2026-08-03, then a net-next resend applied 2026-09-15
as `e72d09173c12`. v2/v3 fixed a TOCTOU between the new DPLL set
callback and the monitor by serializing them; that serialization lives
with the feature patches, not in this diff. No human NAK. A netdev bot
review (https://lists.openwall.net/netdev/2026/09/11/200) scored 0
critical / 0 high / 2 medium / 3 low: the “redundant DPLL recovery”
wording is wrong (there is no such path today), the 120-retry log
interval collapses when the worker requeues at 10 ms, and a flapping
reference can log every poll. Tony Nguyen still applied it.

**Step 4.2:** Record: Recipients included Tony Nguyen, netdev, Arkadiusz
Kubalewski, Przemyslaw Korba, Richard Cochran (PTP maintainer), and
Alexander Nowlin. Korba reviewed; Nowlin tested; Nguyen merged.

**Step 4.3:** Record: No bugzilla, syzbot, or user stack trace. The
failure mode is described by the author and was tested by Intel. How
many deployments have hit it is unverified.

**Step 4.4:** Record: Series of three. Patch 2 registers a TSPLL DPLL
device and a `time_ref` pin and consumes
`READ_ONCE(pf->ptp.tspll_locked)`. Patch 3 changes E825 generic DPLL
`clock_id` generation. Neither is needed for the CGU restart.
Backporting them would add a userspace DPLL interface.

**Step 4.5:** Record: No stable-list discussion found. The series went
to iwl-next and then net-next, which is consistent with the DPLL export
being a feature. That submission path is not, by itself, a reason to
drop the recovery hunk.

## Phase 5: Code semantic analysis

**Step 5.1:** Record: `ice_ptp_tspll_monitor`, `ice_ptp_periodic_work`,
`ice_ptp_rebuild_owner`, `ice_ptp_init`, `ice_tspll_lost_lock_e825c`,
`ice_tspll_restart_e825c`, `ice_tspll_get_clk_src`,
`ice_tspll_clk_src_str`.

**Step 5.2:** Record: `ice_ptp_periodic_work` is the kthread delayed
work registered from PTP init (`kthread_init_delayed_work` at
`ice_ptp.c:3306`) and queued by `ice_ptp_queue_work()` once
`ICE_FLAG_PTP_SUPPORTED` and `ICE_PTP_READY` are set. It is process
context, so `usleep_range` and sideband AQ are allowed. Not an interrupt
handler.

**Step 5.3:** Record: The monitor calls `ice_tspll_lost_lock_e825c` →
`ice_read_cgu_reg(ICE_CGU_RO_LOCK)`, and on loss
`ice_tspll_restart_e825c` → read/modify/write `ICE_CGU_R23` plus a 1–2
ms sleep. On reacquire it may call `ice_tspll_get_clk_src` and
`ice_tspll_clk_src_str`. CGU access goes through `ice_sbq_rw_reg`.

**Step 5.4:** Record: Reachable on every E825 owner PF with PTP up,
twice a second. Not reachable on E810, on non-owner PFs, or when PTP
never reaches `ICE_PTP_READY`. An unprivileged user cannot aim this at
an arbitrary machine; it runs whenever that NIC’s reference is
disrupted.

**Step 5.5:** Record: `ice_dpll_periodic_work()` only polls EEC/PPS over
admin queue. In this tree `ice_dpll_init_e825()` never starts that
worker at all (it returns after setting `ICE_FLAG_DPLL`). Grep shows
`ICE_CGU_RO_LOCK_TRUE_LOCK` checked only inside `ice_tspll_cfg_e825c()`
during programming. No sibling recovery exists.

## Phase 6: This tree

**Step 6.1:** Record: Tree is v7.3.6 (`VERSION=7`, `PATCHLEVEL=3`,
`SUBLEVEL=6`, `git describe` → `v7.3.6`). `ice_ptp_periodic_work()`,
`ice_tspll_cfg_e825c()`, the CGU register macros, and
`ICE_MAC_GENERIC_3K_E825` are present. `ice_ptp_tspll_monitor`,
`tspll_locked`, and the new helpers are absent. `git merge-base --is-
ancestor e72d09173c12 HEAD` is false. The bug is in this tree.

**Step 6.2:** Record: Minor context conflict. The functional hunks
match. The first hunk of `ice_ptp.c` does not, because this tree added
three includes above `#include "ice.h"`. `ice_ptp.h`’s `struct ice_ptp`
tail matches; the HEAD-only differences are `struct ice_ptp_port`
refcounting and a `disabled` vs `calibrating` bit in the Tx tracker,
which this patch does not touch.

**Step 6.3:** Record: No earlier TSPLL runtime monitor in this tree.
`git log --grep` was not needed beyond the file histories already
inspected; symbol grep found no `tspll_locked` / `lost_lock` /
`restart_e825c`.

## Phase 7: Subsystem

**Step 7.1:** Record: `drivers/net/ethernet/intel/ice/` — Intel E800
Ethernet. Criticality: IMPORTANT for users of that NIC’s PTP clock,
peripheral for everyone else.

**Step 7.2:** Record: Active. E825 TSPLL and TX-clock work landed in
2025 and is already in 7.3.y; further PTP fixes are in this stable tree.

## Phase 8: Impact and risk

**Step 8.1:** Record: Driver-specific and config-specific. E825 PFs that
own the source timer and have PTP initialized. Other MAC types return
immediately.

**Step 8.2:** Record: The failure needs a real TCXO or TIME_REF
disruption. After the signal returns, the PLL stays unlocked until
reprogram or the new restart. Not a userspace-triggerable security bug.
The healthy poll is unconditional on those PFs.

**Step 8.3:** Record: Wrong PTP time for as long as the reference stays
unrestored. Severity HIGH for timing users (timestamps and PHC stay
wrong with no kernel oops). Not a panic, deadlock, memory-safety bug, or
filesystem corruption.

**Step 8.4:** Record: Benefit is high for E825 PTP: this is the only
recovery, and it is the same register toggle the init path already
trusts. Risk is low on the locked path (one extra sideband read per 500
ms) and medium only while already unlocked (1–2 ms disable per poll,
faster if `ICE_CFG_BUSY` forces the 10 ms requeue; log spam if the
reference flaps). No API or structure layout exposed to userspace.
Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1:** For: real hardware failure with a permanent PHC
degradation; workaround uses registers and a sequence already in this
tree; tested and reviewed inside Intel and applied by the driver
maintainer; limited to E825 owner PFs; does not depend on the DPLL
feature patches; applies here with a one-hunk include fix.

Against: 170 lines, over the written 100-line stable guideline; part of
a net-next feature series; no external bug report; bot review noted log
flooding and a faster restart cadence while `ICE_CFG_BUSY` is held;
`tspll_lock_retries` is not cleared in `ice_ptp_init()`, so a devlink
reload can print a stale “lock acquired after N retries”.

Unresolved: how often production E825 boards actually lose TSPLL lock.
That does not change the mechanism, which is visible in
`ice_tspll_cfg_e825c()`: if the lock bit is clear, init already treats
the PLL as failed, and nothing later retries.

**Step 9.2:**
1. Obviously correct and tested? PASS. Same CGU enable toggle as init;
   Tested-by Intel. The 10 ms restart storm and log spam are quality
   issues on an already-unlocked PLL, not a mis-aimed register write.
2. Fixes a real bug that affects users? PASS. After a reference glitch
   the PHC never re-locks.
3. Important? PASS as a hardware workaround. Severity HIGH (silently
   wrong time), not a crash or security bug.
4. Small and contained? FAIL against `Documentation/process/stable-
   kernel-rules.rst` (“cannot be bigger than 100 lines, with context”):
   170 insertions. PASS as one driver and one purpose, with no refactor.
5. No new features or APIs? PASS for this commit. The DPLL device,
   TIME_REF pin, and clock_id change are the other two patches and
   should stay out.
6. Applies to this tree? PASS with a trivial include-context fix.
   Prerequisites are present.

**Step 9.3:** Record: Hardware workaround for the E825 TSPLL, which does
not reacquire lock after TCXO/TIME_REF loss unless software toggles
`ICE_CGU_R23_R24_TSPLL_ENABLE`. Not a device-id, DT, build, or
documentation patch.

**Step 9.4:** Backport this commit to 7.3.6. Do not pull the two follow-
ups; they add a DPLL userspace interface. The strict line-count rule is
the main objection, and it loses to a permanent PTP clock failure that
this tree cannot recover from any other way.

Verification:
- [Phase 1] `git show -s e72d09173c12`: subject and body match the
  candidate; tags are Reviewed-by Korba, Tested-by Nowlin, SOB Nitka and
  Tony Nguyen; no Fixes or Cc: stable.
- [Phase 2] `git show --stat e72d09173c12`: 4 files, +170/−1. Diff adds
  `ice_ptp_tspll_monitor` and the three CGU helpers; restart is read
  R23, clear bit 24, `usleep_range(1000, 2000)`, set bit 24.
- [Phase 2] Local `ice_tspll_cfg_e825c()` (around lines 364–462) already
  does that enable toggle and checks `ICE_CGU_RO_LOCK_TRUE_LOCK`.
- [Phase 2] `ice_ptp_update_cached_phctime()` returns `-EAGAIN` on
  `ICE_CFG_BUSY` (line 974); the worker requeues in 10 ms vs 500 ms
  (lines 2932–2934). The bot’s cadence note applies to this tree.
- [Phase 3] `git blame` on `ice_ptp_periodic_work` → 77a781155a65
  (2021); on `ice_tspll_clk_src_str` and the E825 lock check →
  Kolacinski 2025 commits present in HEAD. `git log --oneline --
  drivers/net/ethernet/intel/ice/ice_tspll.c` shows no runtime monitor.
- [Phase 3] `git merge-base --is-ancestor e72d09173c12 HEAD` → exit 1
  (not in this tree). Parent `ab217fbb9b21` also not an ancestor.
- [Phase 3] `git diff --stat HEAD ab217fbb9b21 -- ice_tspll.c
  ice_tspll.h ice_common.h` is empty. `ice_ptp.c` differs by unrelated
  SRCU/refcount context; periodic work, rebuild owner, and `struct
  ice_ptp` tail are not in that diff.
- [Phase 3] `git log --author='Grzegorz Nitka' --
  drivers/net/ethernet/intel/ice/` shows prior E825 PTP/DPLL commits in
  this tree.
- [Phase 4] `b4 dig -c e72d09173c12` → https://patch.msgid.link/20260803
  113507.1858083-2-grzegorz.nitka@intel.com
- [Phase 4] Cover and net-next apply notice: series is 1/3 monitor, 2/3
  DPLL device (`41dfc378867f`), 3/3 clock_id (`97bd063c08a2`), applied
  to net-next 2026-09-15.
- [Phase 4] Bot review fetched from
  https://lists.openwall.net/netdev/2026/09/11/200 (medium: log rate and
  10 ms restart; low: changelog wording). No stable nomination found.
- [Phase 5] Grep: `ice_write_cgu_reg` of R23 only in
  `ice_tspll_cfg_e825c`. `ice_dpll_init_e825()` does not call
  `ice_dpll_init_worker()`.
- [Phase 5] `ice_pf_src_tmr_owned()` is `src_tmr_owned &&
  ice_is_primary()` (`ice.h`).
- [Phase 6] `git describe HEAD` → `v7.3.6`. Makefile
  `VERSION/PATCHLEVEL/SUBLEVEL` = 7.3.6. Symbols
  `ice_tspll_lost_lock_e825c` and `tspll_locked` are absent;
  `ICE_CGU_RO_LOCK` and `ice_ptp_periodic_work` are present.
- [Phase 8] Failure mode is a PHC left on a degraded reference, from the
  commit message and from the init path returning `-EBUSY` when the lock
  bit is clear with no later retry. No syzbot report exists.
- UNVERIFIED: No field report counting how many E825 systems have hit a
  stuck TSPLL. Not required to establish the missing recovery path.

**YES**

 drivers/net/ethernet/intel/ice/ice_ptp.c   | 70 ++++++++++++++++++
 drivers/net/ethernet/intel/ice/ice_ptp.h   | 11 +++
 drivers/net/ethernet/intel/ice/ice_tspll.c | 86 +++++++++++++++++++++-
 drivers/net/ethernet/intel/ice/ice_tspll.h |  4 +
 4 files changed, 170 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 2d2d358a66335..28b2b83723411 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -7,8 +7,11 @@
 #include "ice.h"
 #include "ice_lib.h"
 #include "ice_trace.h"
+#include "ice_tspll.h"
 #include "ice_txclk.h"
 
+#define ICE_TSPLL_LOG_INTERVAL		120
+
 static const char ice_pin_names[][64] = {
 	"SDP0",
 	"SDP1",
@@ -2916,6 +2919,67 @@ static void ice_ptp_maybe_trigger_tx_interrupt(struct ice_pf *pf)
 	}
 }
 
+/**
+ * ice_ptp_tspll_monitor - poll and recover TSPLL lock on E825 owner PFs
+ * @pf: Board private structure
+ *
+ * Called from the PTP periodic worker. On E825 devices that own the source
+ * timer, poll the TSPLL lock status via CGU registers and trigger a restart
+ * if the lock has been lost. The result is cached in @pf->ptp.tspll_locked
+ * so it can be consumed by the DPLL periodic worker via READ_ONCE().
+ *
+ * TSPLL lock is critical for PHC operation and must be monitored regardless
+ * of whether DPLL init succeeded or CONFIG_DPLL is enabled. Placing the
+ * monitor here makes recovery independent of the dpll subsystem.
+ *
+ * AQ read errors are rate-limited and do not stop monitoring. Lock-lost
+ * events are logged every 120 retries (~60 s at normal poll rate) to
+ * surface persistent failures without flooding the log.
+ */
+static void ice_ptp_tspll_monitor(struct ice_pf *pf)
+{
+	bool lock_lost;
+	int err;
+
+	if (pf->hw.mac_type != ICE_MAC_GENERIC_3K_E825 ||
+	    !ice_pf_src_tmr_owned(pf))
+		return;
+
+	err = ice_tspll_lost_lock_e825c(&pf->hw, &lock_lost);
+	if (err) {
+		dev_err_ratelimited(ice_pf_to_dev(pf),
+				    "Failed reading TimeSync PLL lock status (err: %d). Retrying.\n",
+				    err);
+		return;
+	}
+
+	if (lock_lost) {
+		WRITE_ONCE(pf->ptp.tspll_locked, false);
+		if (!(pf->ptp.tspll_lock_retries % ICE_TSPLL_LOG_INTERVAL))
+			dev_warn(ice_pf_to_dev(pf),
+				 "TimeSync PLL lock lost. Retrying to acquire lock.\n");
+		err = ice_tspll_restart_e825c(&pf->hw);
+		if (err)
+			dev_err_ratelimited(ice_pf_to_dev(pf),
+					    "Failed to restart TimeSync PLL (err: %d).\n",
+					    err);
+		pf->ptp.tspll_lock_retries++;
+	} else {
+		if (pf->ptp.tspll_lock_retries) {
+			const char *src_str = "unknown";
+			enum ice_clk_src clk_src;
+
+			if (!ice_tspll_get_clk_src(&pf->hw, &clk_src))
+				src_str = ice_tspll_clk_src_str(clk_src);
+			dev_info(ice_pf_to_dev(pf),
+				 "TimeSync PLL lock acquired with %s clock source after %u retries.\n",
+				 src_str, pf->ptp.tspll_lock_retries);
+		}
+		WRITE_ONCE(pf->ptp.tspll_locked, true);
+		pf->ptp.tspll_lock_retries = 0;
+	}
+}
+
 static void ice_ptp_periodic_work(struct kthread_work *work)
 {
 	struct ice_ptp *ptp = container_of(work, struct ice_ptp, work.work);
@@ -2925,6 +2989,8 @@ static void ice_ptp_periodic_work(struct kthread_work *work)
 	if (pf->ptp.state != ICE_PTP_READY)
 		return;
 
+	ice_ptp_tspll_monitor(pf);
+
 	err = ice_ptp_update_cached_phctime(pf);
 
 	ice_ptp_maybe_trigger_tx_interrupt(pf);
@@ -3049,6 +3115,9 @@ static int ice_ptp_rebuild_owner(struct ice_pf *pf)
 	err = ice_tspll_init(hw);
 	if (err)
 		return err;
+	/* Rebuild reinitialized TSPLL, so reset monitor retry state. */
+	WRITE_ONCE(ptp->tspll_locked, true);
+	ptp->tspll_lock_retries = 0;
 
 	/* Acquire the global hardware lock */
 	if (!ice_ptp_lock(hw)) {
@@ -3403,6 +3472,7 @@ void ice_ptp_init(struct ice_pf *pf)
 	}
 	ptp->port.port_num = hw->lane_num;
 
+	ptp->tspll_locked = true;
 	ice_ptp_init_hw(hw);
 
 	ice_ptp_init_tx_interrupt_mode(pf);
diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.h b/drivers/net/ethernet/intel/ice/ice_ptp.h
index 8d46e57368ca7..f0839d90e9d2b 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.h
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.h
@@ -253,6 +253,15 @@ struct ice_ptp_pin_desc {
  * @tx_hwtstamp_discarded: number of Tx skbs discarded due to cached PHC time
  *                         being too old to correctly extend timestamp
  * @late_cached_phc_updates: number of times cached PHC update is late
+ * @tspll_locked: last observed TSPLL lock state on E825 owner PFs.
+ *	Written by the PTP periodic worker after polling the TSPLL and
+ *	intended to be read (without pf->dplls.lock) by the DPLL periodic
+ *	worker in a follow-up change. Access via READ_ONCE()/WRITE_ONCE();
+ *	precise synchronization is not required because both workers
+ *	converge on the same value within one poll period.
+ * @tspll_lock_retries: counts consecutive poll cycles in which the TSPLL
+ *	was found unlocked. Reset to zero when lock is re-acquired. Used to
+ *	rate-limit the lock-lost log message (~every 120 retries / ~60 s).
  */
 struct ice_ptp {
 	enum ice_ptp_state state;
@@ -278,6 +287,8 @@ struct ice_ptp {
 	u32 tx_hwtstamp_flushed;
 	u32 tx_hwtstamp_discarded;
 	u32 late_cached_phc_updates;
+	bool tspll_locked;
+	u32 tspll_lock_retries;
 };
 
 #define __ptp_port_to_ptp(p) \
diff --git a/drivers/net/ethernet/intel/ice/ice_tspll.c b/drivers/net/ethernet/intel/ice/ice_tspll.c
index b4773e9b64dd3..a0c4cf8de6417 100644
--- a/drivers/net/ethernet/intel/ice/ice_tspll.c
+++ b/drivers/net/ethernet/intel/ice/ice_tspll.c
@@ -129,7 +129,7 @@ static bool ice_tspll_check_params(struct ice_hw *hw,
  *
  * Return: specified clock source converted to its string name
  */
-static const char *ice_tspll_clk_src_str(enum ice_clk_src clk_src)
+const char *ice_tspll_clk_src_str(enum ice_clk_src clk_src)
 {
 	switch (clk_src) {
 	case ICE_CLK_SRC_TCXO:
@@ -531,6 +531,62 @@ int ice_tspll_cfg_pps_out_e825c(struct ice_hw *hw, bool enable)
 	return ice_write_cgu_reg(hw, ICE_CGU_R9, val);
 }
 
+/**
+ * ice_tspll_lost_lock_e825c - check if TSPLL lost lock
+ * @hw: Pointer to the HW struct
+ * @lost_lock: Output flag for reporting lost lock
+ *
+ * Get E825 device TSPLL DPLL lock status.
+ *
+ * Return:
+ * * 0 - OK
+ * * negative - error
+ */
+int ice_tspll_lost_lock_e825c(struct ice_hw *hw, bool *lost_lock)
+{
+	u32 val;
+	int err;
+
+	err = ice_read_cgu_reg(hw, ICE_CGU_RO_LOCK, &val);
+	if (err)
+		return err;
+
+	*lost_lock = !FIELD_GET(ICE_CGU_RO_LOCK_TRUE_LOCK, val);
+
+	return 0;
+}
+
+/**
+ * ice_tspll_restart_e825c - trigger TSPLL restart
+ * @hw: Pointer to the HW struct
+ *
+ * Re-enable TSPLL for E825 device.
+ *
+ * Return:
+ * * 0 - OK
+ * * negative - error
+ */
+int ice_tspll_restart_e825c(struct ice_hw *hw)
+{
+	u32 val;
+	int err;
+
+	/* Read the initial values of r23 and disable the PLL */
+	err = ice_read_cgu_reg(hw, ICE_CGU_R23, &val);
+	if (err)
+		return err;
+
+	val &= ~ICE_CGU_R23_R24_TSPLL_ENABLE;
+	err = ice_write_cgu_reg(hw, ICE_CGU_R23, val);
+	if (err)
+		return err;
+
+	/* Wait at least 1 ms before reenabling PLL */
+	usleep_range(USEC_PER_MSEC, 2 * USEC_PER_MSEC);
+	val |= ICE_CGU_R23_R24_TSPLL_ENABLE;
+	return ice_write_cgu_reg(hw, ICE_CGU_R23, val);
+}
+
 /**
  * ice_tspll_cfg - Configure the Clock Generation Unit TSPLL
  * @hw: Pointer to the HW struct
@@ -577,6 +633,34 @@ static int ice_tspll_dis_sticky_bits(struct ice_hw *hw)
 	}
 }
 
+/**
+ * ice_tspll_get_clk_src - get current TSPLL clock source
+ * @hw: board private hw structure
+ * @clk_src: pointer to store clk_src value
+ *
+ * Get current TSPLL clock source settings.
+ *
+ * Return:
+ * * 0 - OK
+ * * negative - error
+ */
+int ice_tspll_get_clk_src(struct ice_hw *hw, enum ice_clk_src *clk_src)
+{
+	u32 val;
+	int err;
+
+	err = (hw->mac_type == ICE_MAC_GENERIC_3K_E825) ?
+		ice_read_cgu_reg(hw, ICE_CGU_R23, &val) :
+		ice_read_cgu_reg(hw, ICE_CGU_R24, &val);
+	if (err)
+		return err;
+
+	*clk_src = (enum ice_clk_src)FIELD_GET(ICE_CGU_R23_R24_TIME_REF_SEL,
+					       val);
+
+	return 0;
+}
+
 /**
  * ice_tspll_init - Initialize TSPLL with settings from firmware
  * @hw: Pointer to the HW structure
diff --git a/drivers/net/ethernet/intel/ice/ice_tspll.h b/drivers/net/ethernet/intel/ice/ice_tspll.h
index d650867004d1f..05917ae51deda 100644
--- a/drivers/net/ethernet/intel/ice/ice_tspll.h
+++ b/drivers/net/ethernet/intel/ice/ice_tspll.h
@@ -32,6 +32,9 @@ struct ice_tspll_params_e82x {
 #define ICE_TSPLL_FBDIV_INTGR_E825		256
 
 int ice_tspll_cfg_pps_out_e825c(struct ice_hw *hw, bool enable);
+int ice_tspll_lost_lock_e825c(struct ice_hw *hw, bool *lost_lock);
+int ice_tspll_restart_e825c(struct ice_hw *hw);
+int ice_tspll_get_clk_src(struct ice_hw *hw, enum ice_clk_src *clk_src);
 int ice_tspll_init(struct ice_hw *hw);
 int ice_tspll_bypass_mux_active_e825c(struct ice_hw *hw, u8 port, bool *active,
 				      enum ice_synce_clk output);
@@ -39,4 +42,5 @@ int ice_tspll_cfg_bypass_mux_e825c(struct ice_hw *hw, bool ena, u32 port_num,
 				   enum ice_synce_clk output);
 int ice_tspll_cfg_synce_ethdiv_e825c(struct ice_hw *hw,
 				     enum ice_synce_clk output);
+const char *ice_tspll_clk_src_str(enum ice_clk_src clk_src);
 #endif /* _ICE_TSPLL_H_ */
-- 
2.53.0

