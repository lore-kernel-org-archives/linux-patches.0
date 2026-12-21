Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874275;
	b=tct5Oq/QEtVHAq90wBAwKKdDIr6YAOeZz89cUmsM3Vp/rhKjZKAItjzdYcwsLJYmu/1/
	 xnQoCiTYgQzAmKoVpG1N/M7mUSsMLRAAQW84ACsz0qrwC0p6KApMI34X4UfLFxWigokJQ
	 hpbFMW1kDmtShEIUi8/oLaNY0p6m/3EEjLKXsANUr+JoovROc2R/coI7vzAZeAoxdvs84
	 Y4YFD/gPV3iLtWRiW2l1FintHsHApw5sgmEiT9khnu1277Nn0vaVXnth1FkfJEzzbEk6X
	 QlVasVE2pSyNw7+ETaN/6azEfN0bqIvHNW+5QWXpSfAa6KVHME5H+R6Dzp4tusq0yDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874275;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=NppqbK9umYeQop0iGtdIdJDPK5YKaR4JbXBOM8k9G9Q=;
	b=dBUFoYYIOeuQ4QlhMJ87mFYnUcJR9ln3tmHB7fGOtVE5zcs0IaHQgWLk48sNFG+2Pjri
	 5pVAu1YTh38XQK+xeNG+LklLxhMKTJWfZIG/Tkp+iU7ZrxSVp6qKoTKLrhX4SVFTFvy2h
	 IDDcyyx9ruCLlEGIfNZaEZVKaFxC8XuyvV6zsGJSfu2nlEiU6RG+/kuAE7pCnCGlEBrdg
	 4UfM1lRRypNsg7gY+G5QZX5BmCJkXZYSmbQcXWMvBR/KeZUbyjFkKH4mT43axCJxcMvvi
	 yaWXHpGrQFALmE28SJepGYYl7z7qInTEDnHGm5Fv+qqdQ//eyCo9Gjqqz7vRnwjN56Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faMsTE6U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61E03609A00A;
	Mon, 21 Dec 2026 17:31:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=faMsTE6U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5318D1F000E7;
	Mon, 21 Dec 2026 17:31:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874275;
	bh=NppqbK9umYeQop0iGtdIdJDPK5YKaR4JbXBOM8k9G9Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=faMsTE6U1wa4cwCHIRW4/h/dPX1FoYzt/s3VxJ9Rtph7fjc1aCIgRGu9oNwq+aVil
	 NtLws6C8NwwbEHZh44/3OEV76ZMTwcRlLajTHvBfBEOSHQ1wKT5bkn9ls7Jv8mpCeu
	 KnnAxL5sszwi15qJsHDrm2WrhdcGdht7qUGyluRpa4LuwnAuhVnvYt9XQO9KMazc+8
	 Qh0ecBK9cxKrzZ8iQrWOIbdJ3ivgMNiKyg7OEcEl9kTsTGKpDZpq1VkKX6TlUa+oW2
	 XFEyOIZ9zRc/vECeFzlDgEBtfGA0qpplj2k+TvXfU37TP7JYy+0tikeQRcUEhLRRnD
	 cqqMEHviCNOEw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Jiannan Du <shatyuka@qq.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Sasha Levin <sashal@kernel.org>,
	jirislaby@kernel.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.12] tty: hvc: dcc: Detect JTAG connection only on CPU core 0
Date: Mon, 21 Dec 2026 11:58:10 -0500
Message-ID: <20261221171316.1184659-575-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: Jiannan Du <shatyuka@qq.com>

[ Upstream commit 1184f87e2790e8af9be3116f608d2e86b4792d7d ]

On SMP, migration can occur inside hvc_dcc_check() during device_initcall,
so the CPU writing the probe character and the CPU reading the TXfull
status may not be the same, which can hang the system.

Commit 4419da5d5d4b1788568b ("tty: hvc: dcc: Bind driver to CPU core0
for reads and writes") cached the DCC availability detected on core 0
during console_initcall. However, this is not sufficient: if core 0
does not detect DCC as available and another CPU later calls
hvc_dcc_check(), the check is not actually performed on core 0.

Since JTAG is not expected to be plugged or unplugged during kernel
boot, especially between console_initcall and device_initcall, checking
DCC availability multiple times is unnecessary. Cache the return value
from hvc_dcc_console_init and reuse it in hvc_dcc_init. This avoids
complex SMP-related code and ensures the result is always from core 0.

Signed-off-by: Jiannan Du <shatyuka@qq.com>
Link: https://patch.msgid.link/tencent_77968AD30F111278CBAE934BCFD0AF00E807@qq.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Recommendation: YES for this v7.3.6 tree.** It fixes a boot-time race
that can lock up the system, the change is 8 lines added and 22 removed
in one file, and it applies cleanly here.

## Phase 1: Commit message forensics
- **1.1** Subsystem is `tty: hvc: dcc` (the ARM JTAG DCC console). The
  verb is "detect ... only on CPU core 0". The intent is to make sure
  the JTAG check result always comes from core 0.
- **1.2** Tags: the author's SoB (Jiannan Du), a `Link:` to the v3
  posting, and Greg KH's SoB. There is no Fixes:, Reported-by:, Tested-
  by:, Reviewed-by: or Cc: stable.
- **1.3** The bug: `hvc_dcc_check()` writes a probe character and then
  polls the TX-full status. If the task migrates between the write and
  the poll during device_initcall, the poll reads another CPU's DCC
  status register. The commit says this "can hang the system". Commit
  4419da5d5d4b1 cached a positive core-0 result, but when core 0 found
  DCC unavailable, a later call on another CPU still ran a real check
  there.
- **1.4** This is an explicit hang fix, written as a simplification.

Record: tty/hvc_dcc; a race in the JTAG probe leads to a false result
and then a hang.

## Phase 2: Diff analysis
- **2.1** One file, `drivers/tty/hvc/hvc_dcc.c`, +8/-22. It touches
  `hvc_dcc_check()`, `hvc_dcc_console_init()` and `hvc_dcc_init()`.
  Surgical, single file.
- **2.2**
  - The function-static `dcc_core0_available` moves to file scope.
  - The `get_cpu()`/SERIALIZE_SMP shortcut is removed from
    `hvc_dcc_check()`.
  - The console_initcall now stores the check result.
  - The device_initcall reads the cached value instead of probing again.
- **2.3** Category: race / logic fix. Here is the failure path I traced:
  1. With no JTAG attached, the console_initcall probe on CPU0 leaves
     CPU0's TX-full bit stuck.
  2. The device_initcall probe writes on CPU X and migrates to CPU Y,
     whose TX bit is clear. `hvc_dcc_check()` returns true by mistake.
  3. `hvc_alloc()` registers hvc0, and `hvc_check_console()` may
     register it as the console.
  4. The next write spins forever in `hvc_dcc_put_chars()` (`while
     (__dcc_getstatus() & DCC_STATUS_TX) cpu_relax();`). That runs under
     `spin_lock_irqsave(&hp->lock)` from `hvc_write()`, so it is a hard
     lockup with interrupts off.
- **2.4** The fix is obviously correct. `console_init()` runs in
  `start_kernel()` (init/main.c:1127), before `smp_init()`
  (init/main.c:1667), so the cached value always comes from the boot
  CPU, which is CPU 0. The only behaviour change is that there is no
  second probe: a JTAG attached between console_initcall and
  device_initcall would no longer be seen. Regression risk is very low.

## Phase 3: Git history
- **3.1** Blame: `hvc_dcc_check()` comes from f377775dc0835 (v3.13). The
  second probe in the device initcall dates from 3d27070108216 (v4.4) or
  earlier. The SERIALIZE_SMP cache comes from 4419da5d5d4b1 (v5.19). All
  of them are in this tree.
- **3.2** There is no Fixes: tag. The referenced commit 4419da5d5d4b1 is
  in HEAD.
- **3.3** This is a standalone patch, not part of a series. Upstream it
  is 1184f87e2790e, which is in v7.4-rc1. I found no later commits to
  `drivers/tty/hvc/` that build on it or reference it.
- **3.4** The author has no other tty commits (first-time contributor).
  It was merged by Greg KH, the tty maintainer.
- **3.5** No prerequisites. `git diff HEAD 1184f87e2790e~1 --
  drivers/tty/hvc/hvc_dcc.c` is empty, so the file here is identical to
  upstream's parent.

## Phase 4: Mailing list
- **4.1** `b4 dig` found v2 and v3. The lei search also showed a v1
  posting with three replies; I only read the bot's reply, not the other
  two.
  - v1 and v2: the sashiko-bot only flagged that the commit message had
    the initcall order backwards. The author agreed it was a typo.
  - v2 changed only the SoB name.
  - v3 fixed the commit message and a comment. The bot reported no
    issues, and v3 is what was applied.
- **4.2** Sent to Greg KH, Jiri Slaby, linux-serial and LKML.
- **4.3** There is no bug report. Nobody objected or NAKed. Nobody asked
  for stable.
- **4.4/4.5** Single patch, no series. No stable discussion of this fix
  was found.

## Phase 5: Code semantics
- **5.1/5.2** `hvc_dcc_check()` has two callers, both `__init` initcalls
  in this file.
- **5.3** It calls `__dcc_putchar` and `__dcc_getstatus` (reads of the
  per-CPU `mdccsr_el0` register).
- **5.4** The racy path runs on every boot with CONFIG_HVC_DCC=y and
  SMP. It is not reachable by unprivileged users.
  - arm64 selects ARCH_HAS_PREEMPT_LAZY, and in 7.3 PREEMPT_NONE and
    PREEMPT_VOLUNTARY are unavailable there. So the up-to-100 ms busy-
    poll loop can be preempted and migrated.
  - The hang shows up once hvc0 is written to, either as the console or
    by userspace.
- **5.5** No sibling code has the same pattern.

## Phase 6: Local tree
- **6.1** The tree is v7.3.6. The buggy two-probe code is present, with
  the SERIALIZE_SMP cache from v5.19.
- **6.2** The patch applies cleanly; the file is byte-identical to the
  upstream parent.
- **6.3** No earlier fix for this is in the tree.

## Phase 7: Subsystem
This is a peripheral driver: a debug JTAG console for ARMv6+ and arm64,
not in the arm64 defconfigs. The file changes rarely.

## Phase 8: Impact and risk
- **Who is affected:** arm64 and ARMv6+ kernels built with
  CONFIG_HVC_DCC and SMP.
- **Trigger:** a timing-dependent migration during the boot probe,
  usually with no JTAG attached.
- **Failure mode:** a hard lockup when writing to hvc0. Severity is high
  when it triggers.
- **Benefit vs risk:** moderate benefit (rare, but it is a hang) against
  very low risk (net 14 lines removed, init-only code, obviously correct
  ordering).

## Phase 9: Synthesis
- **For:** it fixes a real hang mechanism, which I verified by tracing
  the code. The change is small and simplifies the code, applies
  cleanly, was merged by the maintainer, needs no prerequisites and has
  no follow-up fixes.
- **Against:** niche config, no user report, and a race window that is
  not easy to hit.
- **Stable rules checklist:**

| Rule | Result |
|---|---|
| Obviously correct | PASS |
| Fixes a real bug | PASS |
| Important issue (hang / hard lockup) | PASS |
| Small and contained | PASS |
| No new features or APIs | PASS |
| Applies to this tree | PASS |

- **Exception categories:** none apply.

## Verification
- [Phase 1] Read the upstream commit 1184f87e2790e with `git show`; tags
  are as listed above.
- [Phase 2] Read the current `hvc_dcc.c`; `hvc_dcc_put_chars()` busy-
  waits on TX-full. `hvc_write()` holds `spin_lock_irqsave`, and
  `hvc_alloc()` calls `hvc_check_console()`.
- [Phase 2] init/main.c: `console_init()` (line 1127) runs before
  `smp_init()` (line 1667).
- [Phase 3] Blame gives f377775dc0835 (v3.13) and 4419da5d5d4b1 (v5.19);
  both are ancestors of HEAD. 1184f87e2790e is in v7.4-rc1. No follow-
  ups in `drivers/tty/hvc/`.
- [Phase 3] `git diff` against upstream's parent is empty, so the patch
  applies cleanly.
- [Phase 4] Read the v2 and v3 threads with `b4 dig -a` and `b4 mbox`,
  and the v1 bot reply via lei. Only bot comments about the commit
  message; no NAKs.
- [Phase 5] arm64/Kconfig selects ARCH_HAS_PREEMPT_LAZY; Kconfig.preempt
  limits PREEMPT_NONE to ARCH_NO_PREEMPT.
- [Phase 6] `git describe` gives v7.3.6.
- UNVERIFIED: which distributions ship CONFIG_HVC_DCC=y, and whether
  anyone has actually hit this hang (there is no report).
- UNVERIFIED: the contents of the two other replies to the v1 posting.

**YES**

 drivers/tty/hvc/hvc_dcc.c | 30 ++++++++----------------------
 1 file changed, 8 insertions(+), 22 deletions(-)

diff --git a/drivers/tty/hvc/hvc_dcc.c b/drivers/tty/hvc/hvc_dcc.c
index dfc5c9c38f074..0223b26b5b284 100644
--- a/drivers/tty/hvc/hvc_dcc.c
+++ b/drivers/tty/hvc/hvc_dcc.c
@@ -29,6 +29,9 @@ static DEFINE_SPINLOCK(dcc_lock);
 static DEFINE_KFIFO(inbuf, u8, DCC_INBUF_SIZE);
 static DEFINE_KFIFO(outbuf, u8, DCC_OUTBUF_SIZE);
 
+/* Cached result of hvc_dcc_check() on core 0 */
+static bool dcc_core0_available;
+
 static void dcc_uart_console_putchar(struct uart_port *port, u8 ch)
 {
 	while (__dcc_getstatus() & DCC_STATUS_TX)
@@ -90,36 +93,18 @@ static ssize_t hvc_dcc_get_chars(uint32_t vt, u8 *buf, size_t count)
 }
 
 /*
- * Check if the DCC is enabled. If CONFIG_HVC_DCC_SERIALIZE_SMP is enabled,
- * then we assume then this function will be called first on core0. That way,
- * dcc_core0_available will be true only if it's available on core0.
+ * Check if the DCC is enabled. This function will be called once on core 0.
  */
 static bool hvc_dcc_check(void)
 {
 	unsigned long time = jiffies + (HZ / 10);
-	static bool dcc_core0_available;
-
-	/*
-	 * If we're not on core 0, but we previously confirmed that DCC is
-	 * active, then just return true.
-	 */
-	int cpu = get_cpu();
-
-	if (IS_ENABLED(CONFIG_HVC_DCC_SERIALIZE_SMP) && cpu && dcc_core0_available) {
-		put_cpu();
-		return true;
-	}
-
-	put_cpu();
 
 	/* Write a test character to check if it is handled */
 	__dcc_putchar('\n');
 
 	while (time_is_after_jiffies(time)) {
-		if (!(__dcc_getstatus() & DCC_STATUS_TX)) {
-			dcc_core0_available = true;
+		if (!(__dcc_getstatus() & DCC_STATUS_TX))
 			return true;
-		}
 	}
 
 	return false;
@@ -265,7 +250,8 @@ static int __init hvc_dcc_console_init(void)
 {
 	int ret;
 
-	if (!hvc_dcc_check())
+	dcc_core0_available = hvc_dcc_check();
+	if (!dcc_core0_available)
 		return -ENODEV;
 
 	/* Returns -1 if error */
@@ -279,7 +265,7 @@ static int __init hvc_dcc_init(void)
 {
 	struct hvc_struct *p;
 
-	if (!hvc_dcc_check())
+	if (!dcc_core0_available)
 		return -ENODEV;
 
 	if (IS_ENABLED(CONFIG_HVC_DCC_SERIALIZE_SMP)) {
-- 
2.53.0

