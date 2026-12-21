Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873718;
	b=1qfIqO5U22Arj1vSE1oxGzjYTqAbRKeLkx05rSRShMaDHRJt0oHtde+zl5gP5r8vUQOG
	 gzradrBsj5AyIbphOsIs1HcWtw5+7RjTxBy1BU9XSlG7tNpzh1PqNsXnQujRIXXRD2HiZ
	 F6mzgZ62tRDQXBhdwX/d8GLE+vao9mzWrjVx74jhhYgIDWkiuxhTKWnYOvubyN7tDFGoC
	 95KSWmpt4zIF1Qq4JNs2ReVCjED9sjS7UuRCaoZbFmW5fa8fBrHFoWzY/kCPo67XLwvHK
	 m++Mim+gwxfMikhSxieqeI9lZmusa5Eb5GkP1tMFizaqD9Lmbui4mfQ1aWg+SLyKOVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873718;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=56UAkGQFNLVCuZiA4Q4/5Mnl+8sI/rOv2jxDZWvcnac=;
	b=OsQIxFK65nVju+T+zYP5Hu8FCaF7F+yQ3QQCVtjP2fD1TLdnciYy//plwefCfe5ZqMkI
	 sZLixoHLlGLysPEpZ0jP5bGF6vcR4OCelSXsuCtaUcFXAbStdWNNryxc/zMIZqQiq0R1L
	 0H07Q6DHjKGjBq2OUBHWgcn7X76s4sqY9CM49EmC/t1U4/GO5dxAiUSV1/++C0ZCpgXe/
	 nUP0z1guN+m4WbOVqhS9WLHlWxmJcKp/k3tOL7OL+eY7Fi3CTYy8QbVcRa1gNXO99lev5
	 HxtRaclSiye9EJ4rVulxFkevX0vmT9BG0fDP5KSeP4CIWFb0nLrWlwjDJafX8wmDYqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZVa2EDH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B02160AC549;
	Mon, 21 Dec 2026 17:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LZVa2EDH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAB231F000E8;
	Mon, 21 Dec 2026 17:21:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873717;
	bh=56UAkGQFNLVCuZiA4Q4/5Mnl+8sI/rOv2jxDZWvcnac=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LZVa2EDH3A9z+ma8sH88lnSyVe4nrM6wXx0uqRm1Y+Ba1EPlxro/OPdRB67V8jTJU
	 X2ys5zIbsq7DKrm9iAKu4Ko7BTrFAyZpE5oepArdgrvup8rW+xM+YDOkGijzcsCQji
	 dIhLcWZ8XXoA5aRo8PqwoA4QSsXCWgg/o+pw4b/l170eRNO2fItjQBrLCDaLUavP6e
	 YYqx4237fog/cqYpILV8+r0aysEYzQHVNpH2eVEDRiNsveYyb8ndveG2679bunNFRP
	 nTpQNqJY++TuOv4jBXeBC5Js6Na0iZg/pvuXkPirZWcoSEg36zUw3g5dv2lWjnlkhq
	 2v9dQzw7Trk/Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Richard Fitzgerald <rf@opensource.cirrus.com>,
	Charles Keepax <ckeepax@opensource.cirrus.com>,
	Vinod Koul <vkoul@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	yung-chuan.liao@linux.intel.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] soundwire: bus_type: Use devres to free slave IDA
Date: Mon, 21 Dec 2026 11:53:18 -0500
Message-ID: <20261221171316.1184659-283-sashal@kernel.org>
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

From: Richard Fitzgerald <rf@opensource.cirrus.com>

[ Upstream commit bb22b81339cb97d2eb7ec666bf03f985fe64d6cb ]

Create a devres cleanup action to call ida_free(). This ensures that it
is freed after anything that is cleaned up by devres and might have been
using the allocated ID. It also avoids mixing devres and manual cleanup
during sdw_bus_probe().

Signed-off-by: Richard Fitzgerald <rf@opensource.cirrus.com>
Reviewed-by: Charles Keepax <ckeepax@opensource.cirrus.com>
Link: https://patch.msgid.link/20260831112939.126708-1-rf@opensource.cirrus.com
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The slave ID is released while the SoundWire IRQ mapping that uses it as
its hardware IRQ is still alive. On this v7.3.6 tree that ordering can
hand the same virq to another slave and then dispose it. The patch
closes that window and applies as written.

## Phase 1: Commit message forensics

**Step 1.1.** Record: [soundwire] [use] Move the per-slave IDA free onto
a devres action so the ID outlives other devres cleanups that still need
it.

**Step 1.2.** Record: The message as given has `Signed-off-by: Richard
Fitzgerald`, `Reviewed-by: Charles Keepax`, `Link: https://patch.msgid.l
ink/20260831112939.126708-1-rf@opensource.cirrus.com`, and `Signed-off-
by: Vinod Koul`. No `Reported-by`, `Tested-by`, `Cc: stable`, or
`Fixes:` line in that text. The original linux-sound submission (same
Message-ID) does include `Fixes: aab12022b076f ("soundwire: bus: Add
internal slave ID and use for IRQs")`. Charles Keepax replied with
`Reviewed-by` the same day. Vinod Koul applied it as `bb22b81339cb`
("Applied, thanks!"). No NAK.

**Step 1.3.** Record: The ID is freed too early relative to devres.
Anything registered with devres that still uses the allocated ID can run
after `ida_free()`. The stated failure mode is use of a freed ID during
probe-error and driver-remove cleanup, not a new feature. No stack
trace, reproducer, or version range is in the message. The author
attributes it to mixing a manual `ida_free()` with devres in
`sdw_bus_probe()` and `sdw_bus_remove()`.

**Step 1.4.** Record: This is a hidden lifetime bug, not cosmetic
cleanup. "Ensures that it is freed after…" and the original `Fixes:` tag
both describe a resource released while still in use.

## Phase 2: Diff analysis

**Step 2.1.** Record: One file, `drivers/soundwire/bus_type.c`, about
+11/−5. New helper `sdw_slave_ida_free()`. `sdw_bus_probe()` and
`sdw_bus_remove()` change. Single-file, surgical.

**Step 2.2.** Record:
- Probe, after `ida_alloc_max()` stores `slave->index`: a
  `devm_add_action_or_reset()` action is registered before
  `sdw_irq_create_mapping()`. On failure to register, the helper frees
  the ID immediately and probe returns.
- Probe failure after `drv->probe()`: the explicit `ida_free()` is
  removed. The ID stays allocated until devres runs.
- `sdw_bus_remove()`: the `ida_free()` after `drv->remove()` is removed.
  Release moves to devres, which the driver core runs after
  `bus->remove()`.

**Step 2.3.** Record: Resource-lifetime / ID-reuse bug. `slave->index`
is the hardware IRQ passed to `irq_create_mapping()`. Devres releases in
LIFO order. Registering the IDA action before `sdw_irq_create_mapping()`
means `irq_dispose_mapping()` runs first and `ida_free()` runs after.
Today `ida_free()` runs inside probe-error and inside
`sdw_bus_remove()`, both of which return before `devres_release_all()`.

**Step 2.4.** Record: The change matches the existing devres pattern
already used for the IRQ mapping. `devm_add_action_or_reset()` calls the
action immediately if registration fails, so a failed registration does
not leak the ID and does not create the mapping yet. Both manual frees
are deleted, so there is no double-free. No API or behavior change for a
successful bind beyond freeing the ID a few calls later, still inside
the same unbind or failed-probe path. Regression risk is low.

## Phase 3: Git history

**Step 3.1.** Record: `git blame` on the current `ida_free()` sites
points at `aab12022b076f` (Charles Keepax, 2025-04-29, merged
2025-05-14), "soundwire: bus: Add internal slave ID and use for IRQs".
That commit added `slave->index`, the IDA allocation, and the manual
frees, and switched IRQ mapping from `dev_num` to this ID because
`dev_num` is not valid early enough. The probe-failure window got worse
in `ee1811eacdbba` (Richard Fitzgerald, 2026-08-10, merged 2026-08-14),
which calls `sdw_irq_create_mapping()` before `drv->probe()`. Before
that, a failed probe freed the ID with no mapping created yet.

**Step 3.2.** Record: No `Fixes:` tag in the commit text under review.
The original submission names `aab12022b076f`, which is an ancestor of
HEAD. The IRQ dispose was moved into devres earlier by `a5fef9baa87f8`
(2024-12-23) for the same reason: remove-time cleanup ran before devres
and could clear a mapping still in use. No intermediate commit in this
file replaces the manual `ida_free()`.

**Step 3.3.** Record: Recent history of `drivers/soundwire/bus_type.c`
includes `ee1811eacdbba` (IRQ map before probe), `12d4fd9a65717` (off-
by-one in ID allocation), and `866160a51f558` (bus probe/remove method
types). This patch is a single standalone patch, not "patch X/Y". It
depends on `slave->index`, `slave_ida`, and
`devm_add_action_or_reset()`, all present here. It does not depend on a
later refactor.

**Step 3.4.** Record: Richard Fitzgerald is a regular SoundWire / Cirrus
contributor (IRQ mapping, stream locking, pm_runtime). Charles Keepax,
who added the ID and the IRQ devres conversion, reviewed it. Vinod Koul,
the SoundWire maintainer, applied it.

**Step 3.5.** Record: No prerequisite series.
`devm_add_action_or_reset()` is in `include/linux/device/devres.h` in
this tree. The patch context blob `d61a97c5b41ef` is exactly
`HEAD:drivers/soundwire/bus_type.c`. It can be applied by itself.

## Phase 4: Mailing list

**Step 4.1.** Record: https://lore.kernel.org/linux-
sound/20260831112939.126708-1-rf@opensource.cirrus.com/ — one revision
only. Review was a straight `Reviewed-by` from Charles Keepax
(2026-08-31). Vinod Koul applied it on 2026-09-01 as `bb22b81339cb`. No
NAK, no requested changes, no stable nomination in the thread.

**Step 4.2.** Record: To: Vinod Koul. Cc: linux-sound, linux-kernel,
patches@opensource.cirrus.com. The subsystem maintainer applied it; the
author of the ID/IRQ code reviewed it.

**Step 4.3.** Record: No separate bug report, syzbot, or Bugzilla link.
The bug is described by the author and tied to `aab12022b076f`.

**Step 4.4.** Record: Not a multi-patch series. The Message-ID suffix
`-1` is the usual single-patch numbering.

**Step 4.5.** Record:
`https://lore.kernel.org/stable/?q=sdw_slave_ida_free` returned 404. No
stable-list discussion was retrieved.

## Phase 5: Code paths

**Step 5.1.** Record: `sdw_slave_ida_free()` (new), `sdw_bus_probe()`,
`sdw_bus_remove()`.

**Step 5.2.** Record: Both bus callbacks are static and installed on
`sdw_bus_type`. The driver core calls them from `call_driver_probe()` /
`really_probe()` and from `device_remove()` inside
`__device_release_driver()`. Slaves are registered in
`drivers/soundwire/slave.c` (`slave->dev.bus = &sdw_bus_type`). Bind
happens at enumeration and from driver attach; unbind happens on remove,
module unload, and the probe-failure path. The device lock is per slave,
not per bus, so two slaves on one bus can probe and unbind at the same
time.

**Step 5.3.** Record: Probe allocates with
`ida_alloc_max(&slave->bus->slave_ida, SDW_FW_MAX_DEVICES - 1)`
(`SDW_FW_MAX_DEVICES` is 16), then `sdw_irq_create_mapping()`, which
does `irq_create_mapping(slave->bus->domain, slave->index)` and
registers `sdw_irq_dispose_mapping()` via devres. That callback only
calls `irq_dispose_mapping(slave->irq)`. The only reader of
`slave->index` in the tree is that mapping call.

**Step 5.4.** Record: Reachable from normal SoundWire slave probe and
from unbind. `irq_create_mapping_affinity()` (`kernel/irq/irqdomain.c`)
returns an existing virq when the hwirq is already mapped.
`irq_dispose_mapping()` then disassociates that virq and frees the
descriptor. If slave A frees index N while its mapping still exists,
slave B can be given N, receive A's virq, and then lose it when A's
devres disposes the mapping. That is a live IRQ descriptor freed while
another slave still stores it in `slave->irq`.

**Step 5.5.** Record: The same ordering bug was already fixed for the
mapping itself in `a5fef9baa87f8`. This patch is the matching fix for
the ID that mapping is keyed by. No other `ida_free()` of `slave_ida`
exists.

## Phase 6: This tree

**Step 6.1.** Record: HEAD is `v7.3.6`
(`VERSION`/`PATCHLEVEL`/`SUBLEVEL` = 7.3.6, commit `1a0388846138e`). The
buggy manual `ida_free()` calls are in `sdw_bus_probe()` and
`sdw_bus_remove()`. Introducing commit `aab12022b076f` and the earlier-
mapping commit `ee1811eacdbba` are both ancestors. The fix
`bb22b81339cb` is not.

**Step 6.2.** Record: Clean apply. The patch's preimage index
`d61a97c5b41ef` is the blob of `drivers/soundwire/bus_type.c` at HEAD.
No context drift.

**Step 6.3.** Record: `git log` on this file shows no other fix that
moves this `ida_free()` to devres. The off-by-one ID fix `12d4fd9a65717`
is a different bug and is already present.

## Phase 7: Subsystem

**Step 7.1.** Record: SoundWire bus core
(`drivers/soundwire/bus_type.c`). Criticality: IMPORTANT. It is the
bind/unbind path for every SoundWire peripheral (laptop audio codecs and
amps such as CS42L43, CS35L56, SDCA), not a core kernel path and not a
staging driver.

**Step 7.2.** Record: Actively maintained. IRQ and ID handling changed
through 2025 and again in August 2026, all of which are in this tree.
The bug is in that current code, not in code that was added after 7.3.

## Phase 8: Impact and risk

**Step 8.1.** Record: Users of SoundWire with `CONFIG_IRQ_DOMAIN` (the
configuration that actually creates the domain; the stubs in `irq.h` are
empty otherwise). A bus can have several slaves. Affected population is
platform-specific but this is standard audio silicon on current laptops,
not a one-off board file.

**Step 8.2.** Record: Trigger is probe failure (including probe
deferral, which is normal for these codecs) or driver remove/unbind,
overlapping another slave's probe on the same bus. An unprivileged user
can hit unbind only if they can write driver sysfs; boot-time probe and
module unload are the common paths. The window is the gap between
`ida_free()` and `devres_release_all()` in `really_probe()` /
`__device_release_driver()`. It is short, but it does not hold the other
slave's device lock, and `ida_alloc_max()` plus `irq_create_mapping()`
do not need the departing device's lock.

**Step 8.3.** Record: Failure mode is an IRQ mapping aliased across
slaves and then disposed. `irq_dispose_mapping()` frees that descriptor.
Severity: HIGH (IRQ use-after-free or a disposed irq used by the
surviving slave). Not a speculative leak; the domain lookup behavior is
in this tree.

**Step 8.4.** Record: Benefit is high for SoundWire systems: it prevents
disposing another device's IRQ. Risk is low: one file, the usual devres
action, release order matches the registration order, and the ID is
still freed before unbind returns. Benefit outweighs risk.

## Phase 9: Synthesis

**Step 9.1.** Record:
- For: real lifetime bug; ID is the hwirq; `irq_create_mapping()` reuses
  a live mapping; dispose frees the descriptor; same class of bug as
  `a5fef9baa87f8`; author marked `Fixes:`; reviewer wrote the ID and IRQ
  code; maintainer applied it; tiny; preimage matches this tree exactly;
  prerequisites are already here; the fix itself is not.
- Against: no public crash report or syzbot; the dangerous window is a
  race, not a single-threaded always-on failure; without
  `CONFIG_IRQ_DOMAIN` the mapping is a no-op and the patch only changes
  when the ID is freed. That configuration still behaves correctly.
- Unresolved: the applied commit `bb22b81339cb` is not in this checkout,
  so its final message body was not shown with `git show`. The
  submission text and Vinod's apply reply were.

**Step 9.2.** Stable rules:
1. Obviously correct and tested? PASS. Standard
   `devm_add_action_or_reset()` use, reviewed and applied. No runtime
   test report beyond maintainer apply.
2. Fixes a real bug that affects users? PASS. ID freed while the IRQ
   domain entry keyed by that ID is still registered.
3. Important issue? PASS. Wrong-IRQ / freed irq descriptor, severity
   HIGH.
4. Small and contained? PASS. One file, about 16 lines.
5. No new features or APIs? PASS.
6. Can apply to this tree? PASS. Blob hash matches the patch index.

**Step 9.3.** Record: Not a device-ID, quirk, DT, build, or
documentation exception. It qualifies as a normal bugfix.

**Step 9.4.** This should be backported to 7.3.6. The manual free runs
before devres, the IRQ mapping is still installed, and another slave can
legally be given that same hwirq. The fix frees the ID only after that
mapping is gone, and the patch drops onto the file that is checked out
here.

Verification:
- [Phase 1] Parsed the given tags: Reviewed-by Charles Keepax, Link
  msgid, SOB Fitzgerald and Vinod Koul. No syzbot, no Cc stable in that
  text.
- [Phase 1] Fetched `https://lore.kernel.org/linux-
  sound/20260831112939.126708-1-rf@opensource.cirrus.com/t.mbox.gz`:
  original mail has `Fixes: aab12022b076f`; Keepax Reviewed-by; Vinod
  applied as `bb22b81339cb`.
- [Phase 2] Diff compared to `drivers/soundwire/bus_type.c`: current
  code still has both `ida_free()` calls (lines 113 and 174) and no
  `sdw_slave_ida_free()`.
- [Phase 2] `include/linux/device/devres.h`:
  `__devm_add_action_or_reset()` invokes the action immediately when
  registration fails.
- [Phase 3] `git blame` on the free sites: `aab12022b076f`. IRQ-before-
  probe move: `ee1811eacdbba`. Prior devres IRQ fix: `a5fef9baa87f8`.
- [Phase 3] `git merge-base --is-ancestor`: `aab12022b076f`,
  `ee1811eacdbba`, and `a5fef9baa87f8` are in HEAD; `bb22b81339cb` is
  not.
- [Phase 4] Thread has a single revision. No NAK. Stable-list URL
  returned 404; no stable discussion read.
- [Phase 5] `irq.c`: `irq_create_mapping(domain, slave->index)`; dispose
  callback uses `slave->irq` only. `kernel/irq/irqdomain.c` lines
  838–842 return an existing mapping; `irq_dispose_mapping()` frees the
  descriptor.
- [Phase 5] `drivers/base/dd.c`: `device_remove()` then
  `device_unbind_cleanup()` → `devres_release_all()`. Probe failure
  takes the same cleanup via `really_probe()`. Device lock is per
  device.
- [Phase 5] Tree-wide search: `slave->index` is only assigned in
  `bus_type.c` and read in `irq.c`.
- [Phase 6] `git describe HEAD` = `v7.3.6`. `git rev-parse
  HEAD:drivers/soundwire/bus_type.c` =
  `d61a97c5b41ef713a0f40b9c4ae9fdbf656d5d82`, matching the patch index.
- [Phase 8] `SDW_FW_MAX_DEVICES` is 16
  (`include/linux/soundwire/sdw.h`). IRQ domain is created in
  `sdw_bus_master_add()` only when `CONFIG_IRQ_DOMAIN` is built in.
- UNVERIFIED: Could not `git show bb22b81339cb` in this checkout, so the
  exact applied commit body (whether `Fixes:` survived) was not read
  from git. The submission and the apply reply were.

**YES**

 drivers/soundwire/bus_type.c | 16 +++++++++++-----
 1 file changed, 11 insertions(+), 5 deletions(-)

diff --git a/drivers/soundwire/bus_type.c b/drivers/soundwire/bus_type.c
index d61a97c5b41ef..fea15107cd9b9 100644
--- a/drivers/soundwire/bus_type.c
+++ b/drivers/soundwire/bus_type.c
@@ -71,6 +71,13 @@ int sdw_slave_uevent(const struct device *dev, struct kobj_uevent_env *env)
 	return 0;
 }
 
+static void sdw_slave_ida_free(void *data)
+{
+	struct sdw_slave *slave = data;
+
+	ida_free(&slave->bus->slave_ida, slave->index);
+}
+
 static int sdw_bus_probe(struct device *dev)
 {
 	struct sdw_slave *slave = dev_to_sdw_dev(dev);
@@ -104,15 +111,16 @@ static int sdw_bus_probe(struct device *dev)
 		return ret;
 	}
 	slave->index = ret;
+	ret = devm_add_action_or_reset(dev, sdw_slave_ida_free, slave);
+	if (ret)
+		return ret;
 
 	/* Create IRQ mapping now so the driver can get it in probe() */
 	sdw_irq_create_mapping(slave);
 
 	ret = drv->probe(slave, id);
-	if (ret) {
-		ida_free(&slave->bus->slave_ida, slave->index);
+	if (ret)
 		return ret;
-	}
 
 	mutex_lock(&slave->sdw_dev_lock);
 
@@ -170,8 +178,6 @@ static void sdw_bus_remove(struct device *dev)
 
 	if (drv->remove)
 		drv->remove(slave);
-
-	ida_free(&slave->bus->slave_ida, slave->index);
 }
 
 static void sdw_bus_shutdown(struct device *dev)
-- 
2.53.0

