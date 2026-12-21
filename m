Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874891;
	b=PxvUh/e+yxzV7DNvZeDd0eqskaw/RQVgQfTxCmn0uGbFi2id6xSYLg/PdIbyUgDZROrV
	 3eWihiCXwcbwzZVL1Wug6QR0N2cHeV1ethiSi/lTLBq98raOdbEdXhtGSzsSjHiOwQoO9
	 yiA4jwTBt590XlCM9PnucTCl2zeyxSbVrNBIR/NCCowhX2gqcOswswShnq15I2wb1cP+l
	 RMdz/dqQ0MpDFi2o4BzaDkPR/Dr2gX4soPYhwWWJ/ZUjqwPadxamEDsG+foF9zDyykwal
	 IrneOgUuYNJCYFLT4KwrHoLzqc4Afubxm7e2wXib2inl11kOub/3qH3RENv4gdzYcrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874891;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=GECrBjU4YX0tlSdjNlV7+sE0NQtBIo17nynV4Y8TdJw=;
	b=QEAoIHyKf4YJ580ZIMmYchB7S0wGDxly9ghStYCGf/+2SIgiVvgy3EmDoTP2oNpfnEpQ
	 VV8qY70zchwsco0T/rKhFMBLM53Raz+ugaBdXNRNkfaKmh+FPPqpKqX8HFXKT8qSfFd4t
	 zuvc1pi7N6Wu5NMWVmZ5CzBGN7yNTuGu7zCVl3COfSL2zc53zljz4SnVDM1cwMXI9YlX+
	 Dre8kwH600t6liQeYMxXOogDQc/swV3RVusv9Jeg76lE+mql6Vru3Bo1siFm9cMngk/xw
	 HV0tUFPFTD+zRaN/G2Pg9OYVLuglefpJ/SGLIRZ27E8c/LD2iAkt7icnmUWKFt2gxwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neWRHF9J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5ECD96072A2F;
	Mon, 21 Dec 2026 17:41:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=neWRHF9J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1159B1F000E8;
	Mon, 21 Dec 2026 17:41:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874891;
	bh=GECrBjU4YX0tlSdjNlV7+sE0NQtBIo17nynV4Y8TdJw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=neWRHF9JIZAkU7jI6V1NNkw2aJ2kJvwTtkm1WT9qEJZOdt6wf9R0K0ITZxKHXSL7G
	 YZ9ftlR/4h26y7raRYCGPL1J+Qj8QLNAoWq4Is+ETndmseBjEsk6ygOsWww8RKJuIP
	 qjaxMm73016D9bazgqsymgVlca9/Co538p0ixnLGXNjkpVKkvUal0vJjlZaYPx7wAJ
	 WoWTzJhTYuDQvBw80Wxs4SFh36PZh98P7uUiZF2NfMBc4u9jElfVg5YMI1dA3Lyv1J
	 pATUDc1Bw1yUfPVU9KKSNdOqt8uwqIHFPqyr2Hu3fHPHmBoNm2kR6NPLPPCEidAweT
	 ZkJ1tXp/KSbVQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Daniel Palmer <daniel@0x0f.com>,
	Denis Ahrens <denis@h3q.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	davem@davemloft.net,
	edumazet@google.com,
	pabeni@redhat.com,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] net: i825xx: 82596: use MMIO accessors for the MVME16x PORT/CA registers
Date: Mon, 21 Dec 2026 12:03:56 -0500
Message-ID: <20261221171316.1184659-921-sashal@kernel.org>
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

From: Daniel Palmer <daniel@0x0f.com>

[ Upstream commit 7cceaba6ffbc34be198ab0ee2a669ca657d6a681 ]

On the MVME16x the two port registers need to be written in order to latch
the correct 32bit value.

The way the code is currently written means that modern GCC can decide to
optimize the writes and break that latching.

Convert the MVME16x specific register accesses to use the proper io
accessors to restore the latching and make the driver functional again.

The Patch was tested by me on real Hardware (Motorola MVME177).
On the Board is a Intel i82596CA 10Mb Ethernet Chip Stepping C.

Reported-by: Denis Ahrens <denis@h3q.com>
Signed-off-by: Daniel Palmer <daniel@0x0f.com>
Tested-by: Denis Ahrens <denis@h3q.com>
Link: https://patch.msgid.link/20261025024514.802862-1-daniel@0x0f.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7cceaba6ffbc` to the checked-out Linux v7.3.6 tree
(`1a0388846138`).** I cross-compiled the local driver with m68k GCC 15.3
and `mvme16x_defconfig`. On interface initialization, GCC combined the
two PORT reset writes into one 32-bit instruction. With the patch, GCC
emitted two 16-bit writes in the order Motorola specifies. The patch
applies cleanly, and the commit records a successful test on an MVME177.
[Motorola MVME177 manual, Table 3-2, note 8](https://www.bitsavers.org/p
df/motorola/VME/MVME177/MVME177A_Installation_and_Use.pdf) · [Upstream
commit](https://git.kernel.org/netdev/net/c/7cceaba6ffbc)

## Verification

### Phase 1 — Commit message

- **1.1 — Record:** `git show` identified the subsystem as `net: i825xx:
  82596` and the action as **use MMIO accessors**. The stated purpose is
  to restore reliable PORT command latching on MVME16x.
- **1.2 — Record:** The complete trailers, in order, are `Reported-by:
  Denis Ahrens <denis@h3q.com>`, `Signed-off-by: Daniel Palmer
  <daniel@0x0f.com>`, `Tested-by: Denis Ahrens <denis@h3q.com>`, the
  `Link` below, and `Signed-off-by: Jakub Kicinski <kuba@kernel.org>`.
  Ahrens is both reporter and tester. The commit has no `Fixes`,
  `Reviewed-by`, `Acked-by`, or stable `Cc` trailer. [Commit’s Link trai
  ler](https://patch.msgid.link/20261025024514.802862-1-daniel@0x0f.com)
- **1.3 — Record:** The author reports that GCC can optimize ordinary
  stores in a way that breaks the hardware latch and leaves Ethernet
  unusable. The commit identifies the test hardware as a Motorola
  MVME177 with an Intel i82596CA 10 Mb/s stepping C. It gives no
  affected kernel range, GCC version, or crash trace. [Commit
  message](https://git.kernel.org/netdev/net/c/7cceaba6ffbc)
- **1.4 — Record:** This is an explicit functional fix despite the
  neutral subject verb. The body describes a broken device, and the
  local compilation below demonstrates the incorrect access width.

### Phase 2 — Diff and generated instructions

- **2.1 — Record:** `git show --numstat -p` reports **16 additions and 9
  deletions** in `drivers/net/ethernet/i825xx/82596.c`. Three hunks
  change the private register definitions and the MVME16x branches of
  `CA()` and `MPU_PORT()`.
  [Patch](https://git.kernel.org/netdev/net/c/7cceaba6ffbc)
- **2.2 — Record:** The first hunk replaces the register struct with
  offsets `0x00`, `0x02`, and `0x04`. The second changes the channel-
  attention store to `__raw_writel(1, base + 4)`. The third preserves
  the existing data mapping: the low 16 bits of the command go to
  `PORT_HI` at `+0`, then the high 16 bits go to the latching `PORT_LO`
  at `+2`. Each PORT write now uses `__raw_writew()`.
- **2.3 — Record:** This is an MMIO access-width and ordering bug. The
  original struct members are ordinary C objects. The local m68k
  accessors expand to volatile `u16` and `u32` stores. I built both
  driver objects with GCC 15.3 at the board configuration’s `-Os`
  setting and disassembled `init_i596_mem()`. The first `PORT_RESET`
  compiled as follows. [m68k accessor definitions](/home/sasha/linux-
  cve/arch/m68k/include/asm/raw_io.h:30)

  | v7.3.6 driver | Patched driver |
  |---|---|
  | `clr.l (%a0)` | `clr.w (%a0)` followed by `clr.w 2(%a0)` |

- **2.4 — Record:** Motorola specifies two 16-bit PORT writes, upper
  register first. The patched object satisfies that requirement and
  preserves the existing halfword mapping and channel-attention value.
  The change adds no locks, delays, allocation, or public interface. The
  separate BVME6000 protocol is outside all three functional edits.
  [MVME177 hardware specification](https://www.bitsavers.org/pdf/motorol
  a/VME/MVME177/MVME177A_Installation_and_Use.pdf) · [Patched assembly](
  /tmp/i82596-
  review.XLFMgkmZ/build/drivers/net/ethernet/i825xx/82596.s:1343)

### Phase 3 — Git history

- **3.1 — Record:** Local `git blame` traces the struct and stores to
  `1da177e4c3f41`, the Linux 2.6.12-rc2 initial Git import. The
  historical release archive goes further: `b5a22d4d57e3`, the **Linux
  2.1.110 import**, added `drivers/net/82596.c` with these stores. I
  checked the preceding 2.1.109 directory and its `apricot.c`
  predecessor. This dates the source defect; the first compiler release
  to expose it remains unverified. [Historical driver source](https://ke
  rnel.googlesource.com/pub/scm/linux/kernel/git/history/history/+/refs/
  tags/2.1.110/drivers/net/82596.c)
- **3.2 — Record:** There is no `Fixes` target to follow. `git merge-
  base --is-ancestor` confirmed the 2.6.12-rc2 import is in local
  `HEAD`. I verified the defective lines directly.
- **3.3 — Record:** The path-limited 20-entry history shows the last
  local file change was `9ac40d080befb`, an SPDX update in 2023. Earlier
  changes include Ethernet address handling and probe maintenance. The
  candidate’s parent and local `HEAD` have identical driver contents.
- **3.4 — Record:** A path-limited author search found only this commit
  by Daniel Palmer in the candidate’s `i825xx` history. Local
  `MAINTAINERS` lists him for the neighboring MVME147 platform. Jakub
  Kicinski, who signed the commit, is listed under Networking Drivers.
  [MVME147 entry](/home/sasha/linux-cve/MAINTAINERS:15632) · [Networking
  Drivers entry](/home/sasha/linux-cve/MAINTAINERS:18896)
- **3.5 — Record:** File-scoped history searches for `MPU_PORT`, port
  registers, channel attention, and MVME16x found no prerequisite. The
  driver already includes `<asm/io.h>`, the required m68k accessors
  exist, and the patched object built with the single candidate diff.

### Phase 4 — Mailing list and external evidence

- **4.1 — Record:** `b4 dig -c 7cceaba6ffbc` matched the original
  submission by patch ID. `b4 dig -a` found one unnumbered v1 dated
  October 25, 2026. I read the four-message thread using `b4 dig -m` and
  the archive mirror. A netdev bot requested hardware test details.
  Palmer identified an earlier MVME177 test and asked Ahrens to test the
  submitted version. The final commit carries Ahrens’s `Tested-by`. The
  public thread contains no NAK, technical objection, or reviewer stable
  nomination. [Original thread](https://80x24.org/lore/netdev/2026102502
  4514.802862-1-daniel@0x0f.com/T/)
- **4.2 — Record:** `b4 dig -w` lists Andrew Lunn, David Miller, Eric
  Dumazet, Jakub Kicinski, Paolo Abeni, Denis Ahrens, and the netdev,
  linux-kernel, and linux-m68k lists. This verifies who received the
  patch. The formal endorsements are the trailers in step 1.2.
  [Patchwork record](https://patchwork.kernel.org/project/netdevbpf/patc
  h/20261025024514.802862-1-daniel@0x0f.com/)
- **4.3 — Record:** Palmer says Ahrens emailed him the report and a
  working approach using volatile struct members. I found one identified
  reporter and one tested board. The private report and a separate
  public final-test email were unavailable. The committed test credit
  identifies who tested the fix. [Submission and replies](https://80x24.
  org/lore/netdev/20261025024514.802862-1-daniel@0x0f.com/T/)
- **4.4 — Record:** Both b4 and Patchwork identify a single-patch v1.
  Palmer explicitly deferred a platform-driver conversion until after
  Ethernet worked again. That conversion is independent of this fix.
  [Original submission](https://80x24.org/lore/all/20261025024514.802862
  -1-daniel@0x0f.com/)
- **4.5 — Record:** Direct lore web requests returned HTTP 403. The
  stable archive mirror returned no results for the patch subject or for
  `MVME177` during the submission and review period. I found no stable-
  specific technical objection or rationale in those searches. [Stable
  archive subject search](https://80x24.org/lore/stable/?q=s%3A%22use+MM
  IO+accessors+for+the+MVME16x%22)

### Phase 5 — Call paths and reachability

- **5.1 — Record:** Semcode was unavailable. Diff headers, `git grep`,
  and manual source inspection identify two modified functions,
  `MPU_PORT()` and `CA()`. [Local driver](/home/sasha/linux-
  cve/drivers/net/ethernet/i825xx/82596.c:374)
- **5.2 — Record:** `init_i596_mem()` is the only direct caller of
  `MPU_PORT()`. It issues the initial reset, sets the alternate system
  configuration pointer, and resets again on initialization failure.
  `CA()` has six direct callers: `init_i596_mem()`, `i596_reset()`,
  `i596_add_cmd()`, `i596_tx_timeout()`, `i596_interrupt()`, and
  `i596_close()`. They cover initialization, recovery, command
  submission, interrupt handling, and shutdown.
- **5.3 — Record:** On MVME16x, the modified helpers perform register
  stores. `MPU_PORT()` emits the command halves and `CA()` signals
  channel attention. `init_i596_mem()` subsequently waits for controller
  initialization; its failure path logs `Failed to initialise 82596` and
  resets the chip. [Initialization and error
  handling](/home/sasha/linux-
  cve/drivers/net/ethernet/i825xx/82596.c:614)
- **5.4 — Record:** I traced administrative interface bring-up through
  `SIOCSIFFLAGS`, the flag-change path, `__dev_open()`, `ndo_open =
  i596_open`, and `init_i596_mem()`. An initialization failure
  propagates as `-EAGAIN` from `i596_open()`. The verified ioctl path
  requires `CAP_NET_ADMIN` in the relevant user namespace. [Ioctl
  permission check](/home/sasha/linux-cve/net/core/dev_ioctl.c:788) ·
  [Driver open and error propagation](/home/sasha/linux-
  cve/drivers/net/ethernet/i825xx/82596.c:977)
- **5.5 — Record:** The sibling SNI 82596 driver also uses two explicit
  word writes in its 16-bit PORT mode. The BVME6000 branch of the
  reviewed driver implements its own protocol with two volatile 32-bit
  writes and a delay. The candidate preserves that board-specific
  behavior. [SNI implementation](/home/sasha/linux-
  cve/drivers/net/ethernet/i825xx/sni_82596.c:52) · [BVME6000
  branch](/home/sasha/linux-cve/drivers/net/ethernet/i825xx/82596.c:400)

### Phase 6 — Local applicability

- **6.1 — Record:** `git describe HEAD` returned `v7.3.6`, consistent
  with the top-level Makefile. The checked-out driver, the `HEAD` blob,
  and the candidate’s parent all hash to `773d7aa29ef5…`. The local file
  therefore contains the exact defective source. [Local PORT
  stores](/home/sasha/linux-cve/drivers/net/ethernet/i825xx/82596.c:391)
- **6.2 — Record:** `git apply --check --verbose` passed. I applied the
  diff to a temporary export of local `HEAD` and built `82596.o` before
  and after with `mvme16x_defconfig`. Both builds succeeded. The patched
  source hash matched the upstream result, `bb8798b0d3ae…`. The initial
  out-of-tree build encountered the checkout’s existing configuration;
  using the temporary export preserved it. No backport adjustment was
  required.
- **6.3 — Record:** The candidate is not an ancestor of `HEAD`. The
  identical preimage, matching file history, and incorrect reset
  instruction in the local object independently establish that this
  checkout still needs the fix. [Original
  assembly](/tmp/i82596-review.XLFMgkmZ/original.s:1343)

### Phase 7 — Subsystem context

- **7.1 — Record:** **PERIPHERAL**, a platform-specific Ethernet driver.
  `CONFIG_MVME16x_NET` depends on `MVME16x`, selects `82596.o`, and is
  enabled in the board defconfig. The driver checks `MACH_IS_MVME16x`
  and skips boards marked as lacking Ethernet. [Driver
  Kconfig](/home/sasha/linux-cve/drivers/net/ethernet/i825xx/Kconfig:43)
  · [Hardware probe](/home/sasha/linux-
  cve/drivers/net/ethernet/i825xx/82596.c:1139)
- **7.2 — Record:** `git log -20 -- drivers/net/ethernet/i825xx/` shows
  occasional maintenance, including sibling-driver fixes in 2024. The
  affected file’s local history ends with the 2023 license update.
  Recent churn poses little integration risk here.

### Phase 8 — Impact and risk

- **8.1 — Record:** The affected population is users of MVME16x systems
  with onboard 82596 Ethernet and this driver enabled. The specifically
  documented hardware is the MVME177 with i82596CA stepping C.
- **8.2 — Record:** Every call to `init_i596_mem()` issues `PORT_RESET`,
  including normal interface bring-up and driver reset recovery. The GCC
  15.3 board build emits the invalid width on that ordinary path.
  Triggering it requires neither a timing race nor an unusual error
  condition. I verified privileged administrative bring-up; an
  independent unprivileged trigger remains unverified.
- **8.3 — Record:** **HIGH for affected users.** The reported
  consequence is loss of onboard Ethernet functionality. The code shows
  how failed initialization prevents the interface from opening. The
  exact diagnostic seen on Ahrens’s board was not published.
- **8.4 — Record:** **High benefit on affected hardware, low backport
  risk.** The change restores the documented device protocol, has a
  named hardware tester, and corrects the generated machine
  instructions. Its scope is two private helpers and their register
  definitions. Local verification covered compilation and disassembly;
  runtime verification comes from Ahrens’s hardware test.

### Phase 9 — Stable rules and synthesis

- **9.1 — Record:** Evidence for backporting includes the hardware
  specification, a user-reported loss of functionality, a hardware test
  credit, a reproduced compiler transformation, corrected machine code,
  and an exact clean application. The limitations are the narrow
  hardware population and the absence of a local board test. The
  reporter’s GCC version and the number of other affected users remain
  unverified.
- **9.2 — Record:** I checked the requested criteria against the local
  stable rules. [Stable kernel rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | The fixed instruction sequence
  matches the board manual; Ahrens supplied `Tested-by`. |
  | Fixes a real user bug | PASS | Ahrens reported broken Ethernet; the
  local object demonstrates the invalid PORT access. |
  | Important issue | PASS | The affected board can lose use of its
  onboard Ethernet interface. |
  | Small and contained | PASS | One file, three hunks, 16 additions and
  9 deletions. |
  | No new feature or API | PASS | The change corrects access to
  existing registers in an existing driver. |
  | Applies to the local tree | PASS | Exact preimage, successful apply
  check, and successful patched m68k build. |

- **9.3 — Record:** The hardware-specific fix category applies. The
  driver already supports this controller, and the patch restores the
  register protocol required by the board.
- **9.4 — Record:** The technical evidence supports taking the candidate
  unchanged for the checked-out v7.3.6 tree.

**YES**

 drivers/net/ethernet/i825xx/82596.c | 25 ++++++++++++++++---------
 1 file changed, 16 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/i825xx/82596.c b/drivers/net/ethernet/i825xx/82596.c
index 773d7aa29ef5f..bb8798b0d3ae0 100644
--- a/drivers/net/ethernet/i825xx/82596.c
+++ b/drivers/net/ethernet/i825xx/82596.c
@@ -196,11 +196,10 @@ enum commands {
 #define TX_TIMEOUT	(HZ/20)
 
 
-struct i596_reg {
-	unsigned short porthi;
-	unsigned short portlo;
-	unsigned long ca;
-};
+/* MVME16x: the 82596 PORT and CA registers */
+#define MVME_I596_PORT_HI	0x00
+#define MVME_I596_PORT_LO	0x02
+#define MVME_I596_CA		0x04
 
 #define EOF		0x8000
 #define SIZE_MASK	0x3fff
@@ -375,7 +374,9 @@ static inline void CA(struct net_device *dev)
 {
 #ifdef ENABLE_MVME16x_NET
 	if (MACH_IS_MVME16x) {
-		((struct i596_reg *) dev->base_addr)->ca = 1;
+		void __iomem *regs = (void __iomem *)dev->base_addr;
+
+		__raw_writel(1, regs + MVME_I596_CA);
 	}
 #endif
 #ifdef ENABLE_BVME6000_NET
@@ -392,9 +393,15 @@ static inline void MPU_PORT(struct net_device *dev, int c, volatile void *x)
 {
 #ifdef ENABLE_MVME16x_NET
 	if (MACH_IS_MVME16x) {
-		struct i596_reg *p = (struct i596_reg *) (dev->base_addr);
-		p->porthi = ((c) | (u32) (x)) & 0xffff;
-		p->portlo = ((c) | (u32) (x)) >> 16;
+		void __iomem *regs = (void __iomem *)dev->base_addr;
+		u32 v = (u32)c | (u32)x;
+
+		/*
+		 * The 32bit value is latched on the write of the lo register,
+		 * so the 16bit writes must happen in this order.
+		 */
+		__raw_writew(v & 0xffff, regs + MVME_I596_PORT_HI);
+		__raw_writew(v >> 16, regs + MVME_I596_PORT_LO);
 	}
 #endif
 #ifdef ENABLE_BVME6000_NET
-- 
2.53.0

