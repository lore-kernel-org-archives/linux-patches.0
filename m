Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874086;
	b=E9o9pTCasn5V4aTVEe5JsrwKWbvmcmi+qM6R88UukDtVmh9aiZOsIBkcVripLoLJnMJj
	 oMrKQTYNKj/7O/NuV/I7vS4BT+r5Aov1E3ZzwYk2EUfF4JP5Qm5xS5PR/IayFH1zq4nqy
	 grvI5FWw27iG0j5WjDm9wXBK7Le9XC0absAx7tdt0cl3gagC4zd2/KoEjztf3kbzy/3YS
	 FGp2p7l+nGK6MMYzqaPMPsCk76xCNm6OP2DiQXVApeLMgG7ByQX8J8G2vOwGccJM9d+s2
	 ZnRP0dj54VFiwLhlOXefh3l3mi2NLZ4hKMFU22NXXT+uzOwdMh7XG69OdiL/EAfLmPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874086;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gGw+5AzvVXv9UeMmsg12HtQCxM0i9nHo1sB8AaPrQp4=;
	b=sWh8FBLhDewJFR3vOi0a4zDwKZ5AnG5uRqUe4UORVt0ZAZiQnb3r0L5/rKKZUmBZ7JEy
	 TR6TBqvlMrstu9psEtGrTNWd+UID9fxAo8g6iA4ob44yNh1WfTb5QgaDgzxGi5ry65/rE
	 GI3uyAgv75T5mkUDIobCYPVuGg5iEeLvuhfJCvG4tsua0ABoRhQqryTe+p8EkPv+Wypbm
	 OUMNc5s2IUIsNOcjJ/7v4JGK258d5/UcKCB4g6jMe3v/YgmrSWkyiG9FIs+kLsyl8Nqwf
	 Mikw0MQqDooKo2lfsMt6evhIg5isJt2VnOVp1VB3VUAGowT1oyWHBGAZ+wEu1x4500Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SluTPHQo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9D0660E0E59;
	Mon, 21 Dec 2026 17:28:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SluTPHQo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 225221F000DD;
	Mon, 21 Dec 2026 17:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874086;
	bh=gGw+5AzvVXv9UeMmsg12HtQCxM0i9nHo1sB8AaPrQp4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SluTPHQoNdU7EQ6D1kTQBHS3l0LNYYMdJNqm6zLFlDNV0mNjubNc2OyubZsmG0o70
	 V7WBjSvtCQirszqUTfSti0VMiHcsO2OkkgzEZmmAiGgYIU8F5Toku6gQnc5+Tfmu7T
	 kysHOXjIHpxD7gf/qvzCGzCQ46tA+qTATv3kyxGv81w7N4wbv+usHnVRnXOCD7a1lx
	 8CAgrKkrqKsWDCRYaFiWdm8jYG/hesp7CVXUXhcHH4vDonOtYIGNAmh0yEP6qxiVZC
	 yKRc5YEle/x3GFVRzDv3fGhCbs/IGVmeDVN3eHVIBHmJHg6MnlSRL3IHCJ26VQsd5y
	 4Mpqz5Tk4FVfQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mika Westerberg <mika.westerberg@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	andreas.noever@gmail.com,
	michael.jamet@intel.com,
	YehezkelShB@gmail.com,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] thunderbolt: Do not WARN about already disabled interrupt on polled rings
Date: Mon, 21 Dec 2026 11:56:27 -0500
Message-ID: <20261221171316.1184659-472-sashal@kernel.org>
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

From: Mika Westerberg <mika.westerberg@linux.intel.com>

[ Upstream commit ea958a19076769ed2bc82efccc0168819e437d57 ]

With ->start_poll it is possible that the ring is actually already
disabled before tb_ring_stop() is called. This is expected behaviour so
there is no point warning about that.

Assisted-by: LLM
Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `ea958a190767` to the checked-out v7.3.6 tree.** Its
Thunderbolt networking driver already uses a polled RX ring. During
normal teardown, that ring can still be running with its interrupt
legitimately masked. The current code issues a false `dev_WARN()` in
that state. The patch applies cleanly and suppresses exactly that
warning. This matters particularly on systems configured with
`panic_on_warn=1`, where the warning can turn a network-interface
shutdown into a kernel panic. [Local interrupt
handler](/home/sasha/linux-cve/drivers/thunderbolt/nhi.c:404) · [Local
teardown path](/home/sasha/linux-cve/drivers/net/thunderbolt/main.c:996)
· [Kernel warning policy](/home/sasha/linux-cve/Documentation/admin-
guide/sysctl/kernel.rst:893)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `thunderbolt`. Action “Do not WARN.” The
  stated intent is to suppress the already-disabled interrupt warning
  when stopping a polled ring.
- **1.2 Record:** The complete trailer list is `Assisted-by: LLM` and
  `Signed-off-by: Mika Westerberg <mika.westerberg@linux.intel.com>`.
  The commit carries no other trailers.
- **1.3 Record:** The author explains that `start_poll` can leave the
  interrupt disabled before `tb_ring_stop()` runs. The symptom
  identified in the message is the warning. The message gives no
  affected version, crash trace, reproducer, or independent test result.
  [Original submission and thread](https://lore-
  kernel.gnuweeb.org/linux-
  usb/20260903123455.2048076-1-mika.westerberg@linux.intel.com/T/)
- **1.4 Record:** This is an explicit diagnostic correctness fix. The
  distinction is between the **ring running** and its **interrupt being
  enabled**. The former can hold while polling has cleared the latter.
  [Polling path](/home/sasha/linux-cve/drivers/thunderbolt/nhi.c:404) ·
  [Ring stop](/home/sasha/linux-cve/drivers/thunderbolt/nhi.c:769)

### Phase 2 — Diff

- **2.1 Record:** One file, `drivers/thunderbolt/nhi.c`, with 13
  insertions and 4 deletions. The single hunk changes
  `ring_interrupt_active()`.
- **2.2 Record:** Previously, `new == old` always warned. The hunk adds
  the guard `active || !ring->start_poll`. An already-enabled interrupt
  still warns on enable. An already-disabled interrupt still warns on
  disable for a ring without a polling callback. A disable on an
  already-masked callback-polled ring is the sole case whose warning
  changes.
- **2.3 Record:** The bug is an incorrect state check on the normal stop
  path. The interrupt handler deliberately clears the same enable bit
  that stop later reads. Applying the disable mask again therefore
  produces `new == old`. [Mask operation](/home/sasha/linux-
  cve/drivers/thunderbolt/nhi.c:388) · [Register
  comparison](/home/sasha/linux-cve/drivers/thunderbolt/nhi.c:132)
- **2.4 Record:** The change is narrow and the predicate is correct for
  the documented polling contract. The residual diagnostic risk is that
  an interrupt disabled for some *other* reason on a callback-polled
  ring also becomes quiet at stop. The separate warning for stopping an
  already-stopped ring still fires. [RX allocation
  contract](/home/sasha/linux-cve/drivers/thunderbolt/nhi.c:636) ·
  [Double-stop check](/home/sasha/linux-
  cve/drivers/thunderbolt/nhi.c:775)

### Phase 3 — Git history

- **3.1 Record:** Blame traces the equality check to `16603153666d`,
  first released in v3.17. `4ffe722eefcb` introduced callback polling.
  Its original handler mistakenly unmasked the interrupt, and
  `74657181e7c4` corrected that operation to mask it. Both polling
  commits first appeared in the v4.15 release, which also had the
  networking RX callback and teardown path. This dates the relevant
  interaction to v4.15. All three commits are ancestors of local `HEAD`.
- **3.2 Record:** The candidate has no `Fixes:` target. Inspecting the
  historical masking correction directly established when the expected
  already-disabled state became possible.
- **3.3 Record:** Recent local NHI history includes `f5cb175ed728`,
  which made interrupts optional, and `96ff396e6e0e`, which changed ring
  lock classes. Neither corrects this warning. Upstream submitted the
  candidate as patch 1 of 4. [Series thread](https://lore-
  kernel.gnuweeb.org/linux-
  usb/20260903123455.2048076-1-mika.westerberg@linux.intel.com/T/)
- **3.4 Record:** Mika Westerberg is a listed maintainer of both the
  Thunderbolt and Thunderbolt networking drivers. He authored the
  polling implementation, its masking correction, and the recent
  optional-interrupt change. [MAINTAINERS](/home/sasha/linux-
  cve/MAINTAINERS:27224)
- **3.5 Record:** The patch references no prerequisite commit. The
  polling callback, interrupt mask helper, and stop path all exist
  locally. The later series patches are unnecessary for this fix.

### Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` returned archive errors for the normal,
  revision, and recipient lookups. I recovered the September 3
  submission through `lei` and the public archive mirror. Its Git patch
  ID exactly matches the commit. I found one posted revision, no direct
  replies to patch 1, and a September 10 series reply from Westerberg
  confirming upstream application. The thread contains no NAK, request
  for changes, or stable nomination. [Archived discussion](https://lore-
  kernel.gnuweeb.org/linux-
  usb/20260903123455.2048076-1-mika.westerberg@linux.intel.com/T/)
- **4.2 Record:** The patch went to `linux-usb`, with Yehezkel Bernat,
  Lukas Wunner, Andreas Noever, and Mika Westerberg copied. Bernat and
  Noever are listed Thunderbolt maintainers. The thread records no
  independent review or test endorsement for patch 1. [Mail
  headers](https://lore-kernel.gnuweeb.org/linux-
  usb/20260903123455.2048076-1-mika.westerberg@linux.intel.com/T/) ·
  [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:27224)
- **4.3 Record:** There is no linked bug report. A separate report about
  an already-disabled interrupt describes an AMD host-interface
  **reset**. It does not establish an occurrence of this polling case. I
  could not verify a field incident or affected-user count for the
  candidate. [Reset-related report](https://lists.openwall.net/linux-
  kernel/2026/09/02/1474)
- **4.4 Record:** Patches 2–4 clean up register indexing, introduce a
  shadow interrupt mask, and enable RX callback polling in USB4STREAM.
  The cover letter identifies Thunderbolt networking as an existing
  consumer. Local source confirms that distinction. [Cover
  letter](https://lore-kernel.gnuweeb.org/linux-
  usb/20260903123455.2048076-1-mika.westerberg@linux.intel.com/T/) ·
  [Local networking RX allocation](/home/sasha/linux-
  cve/drivers/net/thunderbolt/main.c:975) · [Local USB4STREAM RX
  allocation](/home/sasha/linux-cve/drivers/thunderbolt/stream.c:604)
- **4.5 Record:** The stable-archive subject search for `thunderbolt`,
  `polled`, and `rings` returned zero matches. I found no stable-
  specific nomination or objection. Discussions under unrelated subjects
  remain unverified.

### Phase 5 — Code semantics

- **5.1 Record:** The sole modified function is
  `ring_interrupt_active()`. No function is added.
- **5.2 Record:** It has two direct callers. `tb_ring_start()` passes
  `true` and `tb_ring_stop()` passes `false`. Both hold the NHI and ring
  locks and skip the helper for `RING_FLAG_NO_INTERRUPT`.
  [Start](/home/sasha/linux-cve/drivers/thunderbolt/nhi.c:659) ·
  [Stop](/home/sasha/linux-cve/drivers/thunderbolt/nhi.c:769)
- **5.3 Record:** The helper obtains the bit from
  `ring_interrupt_index()`, reads the register with `ioread32()`, checks
  the warning condition, then uses `iowrite32()` to enable or
  `nhi_mask_interrupt()` to disable. The patch changes only the decision
  to call `dev_WARN()`. [Helper implementation](/home/sasha/linux-
  cve/drivers/thunderbolt/nhi.c:77)
- **5.4 Record:** Both the MSI-X handler and the MSI work path reach
  `__ring_interrupt()`. For networking RX, it masks the interrupt before
  `tbnet_start_poll()` schedules NAPI. `tbnet_poll()` can return on
  budget exhaustion before reaching `tb_ring_poll_complete()`, which
  unmasks the interrupt. On interface shutdown, `tbnet_stop()` disables
  NAPI and calls `tbnet_tear_down()`, which stops the connected RX ring.
  That establishes a local path to the warning without assuming
  concurrent unsynchronized register writes. [IRQ
  path](/home/sasha/linux-cve/drivers/thunderbolt/nhi.c:452) · [MSI
  work](/home/sasha/linux-cve/drivers/thunderbolt/nhi.c:938) · [NAPI
  completion](/home/sasha/linux-cve/drivers/net/thunderbolt/main.c:919)
  · [Connected teardown](/home/sasha/linux-
  cve/drivers/net/thunderbolt/main.c:378)
- **5.5 Record:** The local control, DMA-test, and USB4STREAM RX
  allocations pass a null polling callback. TX allocation also supplies
  a null callback. Their duplicate-disable diagnostics are preserved.
  [Control](/home/sasha/linux-cve/drivers/thunderbolt/ctl.c:677) · [DMA
  test](/home/sasha/linux-cve/drivers/thunderbolt/dma_test.c:176) ·
  [USB4STREAM](/home/sasha/linux-cve/drivers/thunderbolt/stream.c:604) ·
  [TX](/home/sasha/linux-cve/drivers/thunderbolt/nhi.c:620)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6`, commit
  `1a0388846138`. The checked-out source contains both the unconditional
  warning and the deliberate polling mask. [Warning](/home/sasha/linux-
  cve/drivers/thunderbolt/nhi.c:142) · [Polling mask](/home/sasha/linux-
  cve/drivers/thunderbolt/nhi.c:409)
- **6.2 Record:** `git apply --check --index --verbose` accepted the
  upstream patch with a one-line offset. No edit was required. The
  patched local `nhi.c` also compiled to an x86-64 kernel object in a
  temporary build.
- **6.3 Record:** Local history contains `9f9666e65359`, which corrected
  Intel hardware masking after an **already-enabled** warning. The local
  source still contains the unconditional **already-disabled** check
  addressed here. No equivalent local fix was found.

### Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL.** This affects the USB4/Thunderbolt
  native host interface. The verified local consumer is networking over
  a Thunderbolt or USB4 cable. [Driver Kconfig](/home/sasha/linux-
  cve/drivers/thunderbolt/Kconfig:2) · [Networking
  Kconfig](/home/sasha/linux-cve/drivers/net/thunderbolt/Kconfig:2)
- **7.2 Record:** The subsystem is active. The latest 20 local subsystem
  history entries include ring locking, USB4STREAM, XDomain, tunnel
  teardown, and device-specific changes. The warning and polling
  behavior themselves predate this recent activity.

### Phase 8 — Impact and risk

- **8.1 Record:** The verified affected population is users of connected
  Thunderbolt networking with `CONFIG_USB4_NET`, which depends on `USB4`
  and `INET`. The `.config` in this workspace disables USB4. The
  backport decision concerns the configurations supported by the
  checked-out source. [Networking Kconfig](/home/sasha/linux-
  cve/drivers/net/thunderbolt/Kconfig:2)
- **8.2 Record:** The trigger is stopping a running callback-polled RX
  ring while its interrupt bit is clear. This depends on ordering and is
  not inevitable on every shutdown. Administrative interface-down is a
  verified userspace entry point and requires `CAP_NET_ADMIN` through
  rtnetlink. Trigger frequency and an unprivileged trigger are
  unverified. [Link permission check](/home/sasha/linux-
  cve/net/core/rtnetlink.c:7068) · [Network device stop
  callback](/home/sasha/linux-cve/drivers/net/thunderbolt/main.c:1288)
- **8.3 Record:** **MEDIUM** under default warning policy: a false
  kernel warning and backtrace. **CRITICAL** when `panic_on_warn=1`:
  `dev_WARN()` expands to `WARN(1, ...)`, and the warning handler calls
  `panic()` under that policy. This is a verified conditional
  consequence. No field panic was verified. [Warning
  macro](/home/sasha/linux-cve/include/linux/dev_printk.h:271) · [Panic
  check](/home/sasha/linux-cve/kernel/panic.c:528)
- **8.4 Record:** Benefit is meaningful for affected networking users
  and high on panic-on-warning systems. Regression risk is very low. The
  change narrows one diagnostic, and the tests below verified the same
  register operation in every case.

### Phase 9 — Synthesis

- **9.1 Record:** In favor are a reachable local false warning, a
  conditional panic, an exact upstream patch match, a clean apply, and
  successful build and predicate tests. The counterweights are the
  limited hardware population and reduced diagnostic coverage if a
  polled ring’s interrupt was cleared for some unrelated reason.
  Hardware reproduction, field frequency, and independent runtime
  testing remain unverified.
- **9.2 Record:** The six requested criteria assess as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:6)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The polling contract explains
the state. The patched object compiled, and all eight warning-state
combinations passed a focused test. |
| Fixes a real user-visible bug | PASS | Connected network teardown
reaches the erroneous warning check. |
| Important issue | PASS | A normal teardown can issue a kernel
backtrace and can panic a system configured to panic on warnings. |
| Small and contained | PASS | One hunk, one function, 13 additions and
4 deletions. |
| No new feature or API | PASS | Only the warning predicate changes. |
| Applies to this tree | PASS | The upstream diff applied to v7.3.6
without edits. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  diagnostic correctness fix with a concrete runtime consequence.
- **9.4 Record:** Backport this commit on its own to the checked-out
  tree. The other three patches in the USB4STREAM series are
  unnecessary.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | A path-limited subject search located
`ea958a19076769ed2bc82efccc0168819e437d57` on `origin/master`. `git
show` verified the author, message, two trailers, and diff against the
supplied candidate. |
| 2 | Compared the supplied preimage and postimage blobs, examined the
hunk and local register operations, and ran `git diff --check`. The
count was `+13/−4`, with one warning guard and no whitespace errors. |
| 3 | Used line-limited blame, `git show`, path-limited file and author
history, `MAINTAINERS`, and `git merge-base --is-ancestor`. Release-
boundary checks distinguished the original v3.17 warning from the v4.15
polling interaction. The v4.15 networking source independently confirmed
a callback-polled RX consumer. |
| 4 | `b4 dig -c`, `-a`, and `-w` returned server errors. Direct archive
access also failed, and an initial `lei` search timed out. A narrower
`lei` query and the mirrored six-message thread recovered the
submission, recipients, series, and maintainer reply. `git patch-id
--stable` returned `e596e0a50cb31fabea46fda23ddf3898cae460e8` for both
the email and commit. The stable-only subject search returned zero
matches. [Series archive](https://lore-kernel.gnuweeb.org/linux-
usb/20260903123455.2048076-1-mika.westerberg@linux.intel.com/T/) |
| 5 | Semcode was unavailable. `git grep`, `rg`, and source reads traced
both direct helper callers, both interrupt dispatch paths, all
identified RX allocation sites, NAPI completion, and connected teardown.
|
| 6 | `git describe`, the Makefile, and the generated release string
identified v7.3.6. Checked the indexed file against `HEAD`, dry-ran the
patch, and applied it to a temporary copy. Kbuild produced `nhi.o` with
USB4 enabled for that isolated module compilation. The repository’s
`nhi.c` remained clean. |
| 7 | Read both Kconfigs, the driver Makefiles, the maintainer entries,
and 20 path-limited subsystem history entries to verify scope,
configuration, and activity. |
| 8 | Read the network-core interface-down path, rtnetlink capability
check, `dev_WARN` definition, warning handler, and `panic_on_warn`
documentation. These establish administrative reachability and the
conditional panic consequence. |
| 9 | Compiled and ran the original and patched register-update blocks
with mocked MMIO and warning counters. After correcting an unused-
parameter warning in the test harness, each version passed all eight
combinations of initial bit, requested state, and polling callback.
Assertions checked warning counts, write-versus-mask selection, and
resulting register bits. This was a logic test and object build;
hardware execution remains unverified. |

**YES**

 drivers/thunderbolt/nhi.c | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/drivers/thunderbolt/nhi.c b/drivers/thunderbolt/nhi.c
index be18f7b6595a6..b0c78fd4bb086 100644
--- a/drivers/thunderbolt/nhi.c
+++ b/drivers/thunderbolt/nhi.c
@@ -139,10 +139,19 @@ static void ring_interrupt_active(struct tb_ring *ring, bool active)
 		"%s interrupt at register %#x bit %d (%#x -> %#x)\n",
 		active ? "enabling" : "disabling", reg, interrupt_bit, old, new);
 
-	if (new == old)
-		dev_WARN(ring->nhi->dev, "interrupt for %s %d is already %s\n",
-			 RING_TYPE(ring), ring->hop,
-			 str_enabled_disabled(active));
+	if (new == old) {
+		/*
+		 * Rings that are polled mask the interrupt using while
+		 * the completions are being advanced (see
+		 * __ring_interrupt()) so for those it can already be
+		 * disabled by the time the ring is stopped.
+		 */
+		if (active || !ring->start_poll)
+			dev_WARN(ring->nhi->dev,
+				 "interrupt for %s %d is already %s\n",
+				 RING_TYPE(ring), ring->hop,
+				 str_enabled_disabled(active));
+	}
 
 	if (active)
 		iowrite32(new, ring->nhi->iobase + reg);
-- 
2.53.0

