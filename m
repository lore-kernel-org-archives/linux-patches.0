Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875089;
	b=WPgXn17erNyl/yH9uVeQc6BrJOcCcbuA7rIYcnDHkZaCcPebx6suLSnS3BvdQBRm/nPP
	 xbXMKCYvEBLpf4QHifB3O/RJbbIvnYM36+lTO9d9JN6eYarnzLK9xD3OcR+h8Q6d4dnl8
	 Z1P6Rl7cV9e2Q8vMKMR/Kp1ViwgpYU5wlMjXCmZNnhNU3bP2XK3LvJXoHgURUthEosq9o
	 Hdbde0oHW/YJ8Sh2orfcSs+3qWvjkjnA1KZ2bkZOpVakyGBs7yJ5gM7m7BpkMMi1BWLmc
	 9hLT+/IRcPY1lhyTWW0HP7PRK/p4xmsxxaphcbY/2JUQBB5rr/FCdpTzz6OnFVq0usg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=qGkcVegMlDwDRdsO0KCqEq42JjDD4iYVf6CwPzXPDd4=;
	b=EOLWxpoPnq4dRLZ7PhwXE8DUFJ4GeWzIKE9MOAaXr4k2gHus7pcnbJ9U1SbdFvBHh0BM
	 CMErXfaqDSNJAKNN8ivOTwg2/zI64oDrbfzyPNanbCrULMIQBNa4uuqoeVj3DNuEQ+PG3
	 nTwsbr8ZcNCGovKEhdZUj+M5YBMZ0RduLQvml0mZVViMIpk0Ay2CnKuSf8I/etlC95O3O
	 RYpq9DIn3e6vTcHBviVkhYUqCOlqc+LKaLL/mjyb1Tek6Kp8lg7m/pZ5ShEP4QgVw3NfD
	 ATUEmWYD/UYztthK+eM81rpckhB/cdNbcxkm2/S/BTvGPCsNKweEocdarzMiizVXbwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCszX312;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C3A56073D3E;
	Mon, 21 Dec 2026 17:44:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eCszX312
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F15001F000DB;
	Mon, 21 Dec 2026 17:44:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875088;
	bh=qGkcVegMlDwDRdsO0KCqEq42JjDD4iYVf6CwPzXPDd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eCszX312fxzSR4iWZqLO6J8PWs5eKT15wqishE77v4O8s3XD2qKmayoyYyq20HbcK
	 d56ohtnbgqmY27F9nMNHGiKCB+1qnvQRDepJ/qJ6LfbqS1xJ5sfsdU97xESexN6WUm
	 ifo3J+lROrVYS0wdXBaECkVqqwzPeCYkzF0Fo61mJtFnXvqX0c2c2g29KfcW5fr75o
	 vEnmc7q/C6FYIy67cqj8wUkubyp5HoT0jvRP3Z6udvROyYfRUZO/Vvz1g+PVSYEfvj
	 10neIj6efuRO319n+YE6b/6vlk2hm2iXpG/lyq/JzJjYjbG+FMwGfrkp3J+WTmQMsI
	 ukZwwJBLrCOhA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Michal Simek <michal.simek@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	monstr@monstr.eu,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] microblaze: Enable xilinx dmas and axi emac drivers
Date: Mon, 21 Dec 2026 12:05:50 -0500
Message-ID: <20261221171316.1184659-1035-sashal@kernel.org>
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

From: Michal Simek <michal.simek@amd.com>

[ Upstream commit 6b125c73aaa0dab9ce625437c63b176afe453776 ]

Both drivers are used on Microblaze systems for quite a long time that's
why enable them.

Link: https://patch.msgid.link/6d41613ed4ccfdc38ec47070b79a5893e3abc2a6.1789381354.git.michal.simek@amd.com
Signed-off-by: Michal Simek <michal.simek@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6b125c73aaa0` to the checked-out v7.3.6 tree.** Its
MicroBlaze defconfig explicitly requests Xilinx AXI Ethernet, but
Kconfig drops the driver because its DMA dependency is disabled. I
reproduced the omission and cross-compiled the affected drivers. With
the two-line patch, both AXI Ethernet and Xilinx DMA appear in the
built-in driver archives.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `microblaze` is the subsystem and `Enable` is the
action. The stated intent is to enable Xilinx DMA and AXI Ethernet by
default. |
| 1.2 Tags | `Signed-off-by: Michal Simek <michal.simek@amd.com>` and
one `Link:` to the [original submission](https://patch.msgid.link/6d4161
3ed4ccfdc38ec47070b79a5893e3abc2a6.1789381354.git.michal.simek@amd.com).
There are no other trailers. |
| 1.3 Body | Simek says both drivers have long been used on MicroBlaze
systems. The message gives no affected version, failure report,
reproduction steps, or explanation of the Kconfig dependency. |
| 1.4 Hidden fix | The subject understates the change. MicroBlaze
already requests `CONFIG_XILINX_AXI_EMAC=y`. The patch restores that
existing default by satisfying its dependency. [Local
defconfig](/home/sasha/linux-
cve/arch/microblaze/configs/mmu_defconfig:45) |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `arch/microblaze/configs/mmu_defconfig`, one
hunk, two additions, zero deletions. No functions change. |
| 2.2 Before and after | Before, `DMADEVICES` is off and the generated
configuration omits both drivers. Adding `CONFIG_DMADEVICES=y` opens the
DMA menu. Adding `CONFIG_XILINX_DMA=y` satisfies the Ethernet driver's
dependency. The existing Ethernet selection then takes effect. |
| 2.3 Mechanism | This is a build-configuration regression. Kbuild can
successfully build the unpatched configuration while omitting the
requested driver. [DMA Kconfig](/home/sasha/linux-
cve/drivers/dma/Kconfig:33) · [Ethernet Kconfig](/home/sasha/linux-
cve/drivers/net/ethernet/xilinx/Kconfig:26) |
| 2.4 Quality and risk | Both added settings serve the fix. The main
collateral effect I verified is that `SERIAL_8250_DMA` also becomes
enabled through its existing default. The generated config also gains
`DMA_ENGINE`, `DMA_OF`, and `PHYLINK`. [8250 Kconfig](/home/sasha/linux-
cve/drivers/tty/serial/8250/Kconfig:109) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `6be76fd94ba31` deliberately enabled AXI Ethernet by
default in the v5.4 development cycle. `6a91b846af85a` added `depends on
XILINX_DMA` in the v6.8 development cycle. Both commits are ancestors of
local `HEAD`. The v6.8 defconfig retained the Ethernet request without
either DMA setting. |
| 3.2 Introducing change | There is no `Fixes:` trailer. I inspected
`6a91b846af85a` directly. It introduced DMA-engine support and
documented the driver's use of `xilinx_vdma_channel_set_config()`. Its
Kconfig hunk added the dependency that causes the omission. |
| 3.3 Related history | `873b074050a80` enabled root-over-NFS and boot-
time IP configuration. `ffb0399437ef5` enabled the Marvell PHY. Both
establish networking context. Neither supplies the missing DMA settings.
|
| 3.4 Author | `MAINTAINERS` lists Michal Simek as the MicroBlaze
maintainer. He also authored the original Ethernet default and
`a4d511aa24cab`, an earlier defconfig synchronization. [Maintainer
entry](/home/sasha/linux-cve/MAINTAINERS:17657) |
| 3.5 Prerequisites | The local tree contains both drivers, their
Kconfig symbols, and the dependency. The candidate applies and the
drivers compile without a companion patch. |

### Phase 4 — Mailing list

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig` matched the exact patch ID. It
found a single v1 dated September 14, 2026. The sole reply was Simek's
September 25 upstream application notice. It contains no technical
objection, test result, or stable nomination. [Submission](https://lkml.
iu.edu/hypermail/linux/kernel/2609.1/15312.html) ·
[Reply](https://lkml.iu.edu/2609.3/04149.html) |
| 4.2 Recipients | `b4 dig -w` identified `linux-
kernel@vger.kernel.org`, `monstr@monstr.eu`, `michal.simek@amd.com`, and
`git@amd.com`. The thread records no independent reviewer. |
| 4.3 Bug report | The commit link leads to the patch. The thread
contains no separate bug report, affected-user count, or board test. |
| 4.4 Series | The submission is a standalone `[PATCH]`. The revision
search and saved thread identified no companion patch. |
| 4.5 Stable discussion | Exact-subject and broader MicroBlaze AXI
Ethernet searches found no matching stable-list discussion. A control
search returned the v7.3.6 release thread from the same archive. |

### Phase 5 — Code semantics

| Step | Record: |
|---|---|
| 5.1 Functions | No function is added or modified. The affected
selection points are the Kbuild rules for `xilinx_emac.o` and
`xilinx_dma.o`. [Ethernet Makefile](/home/sasha/linux-
cve/drivers/net/ethernet/xilinx/Makefile:9) · [DMA
Makefile](/home/sasha/linux-cve/drivers/dma/xilinx/Makefile:2) |
| 5.2 Callers | The existing drivers register as platform drivers. On
matching devices, the platform bus dispatches to `axienet_probe()` and
`xilinx_dma_probe()`. |
| 5.3 Callees | The Ethernet probe calls `register_netdev()`. The DMA
probe calls `dma_async_device_register()` and
`of_dma_controller_register()`. [Ethernet probe](/home/sasha/linux-
cve/drivers/net/ethernet/xilinx/xilinx_axienet_main.c:3191) · [DMA
probe](/home/sasha/linux-cve/drivers/dma/xilinx/xilinx_dma.c:3399) |
| 5.4 Reachability | The omission happens at configuration time. With
the Ethernet driver absent from the build, its probe cannot register the
interface for a matching AXI MAC. Users encounter the consequence when
they need networking. |
| 5.5 Similar patterns | The ARM64 defconfig pairs AXI Ethernet and
Xilinx DMA as modules. MicroBlaze's separate Ethernet Lite and LL TEMAC
drivers remained in both tested configurations. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. Its architecture Makefile selects `mmu_defconfig` by
default. Generating that config reproduced the missing AXI Ethernet
driver. [Architecture Makefile](/home/sasha/linux-
cve/arch/microblaze/Makefile:2) |
| 6.2 Backport difficulty | Clean apply. The local defconfig and the
candidate's parent have the identical Git blob `fbbdcb394ca24`. `git
apply --check` passed. |
| 6.3 Equivalent fix | The local file history and generated baseline
establish that the omission persists. The baseline Ethernet archive
contains Ethernet Lite and LL TEMAC objects, with no AXI Ethernet
objects. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **Peripheral** by architecture scope. For an
affected board, the missing component is its Ethernet driver. |
| 7.2 Activity | The latest 20 local MicroBlaze history entries include
architecture fixes for registers, memory access, build behavior, and
page alignment. The two commits establishing this regression are
identifiable separately by blame. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | MicroBlaze users building from `mmu_defconfig`
who rely on a Xilinx AXI Ethernet MAC. |
| 8.2 Trigger | Generating the unpatched default config
deterministically omits the driver. No timing window, userspace trigger,
or unusual error path is required. |
| 8.3 Severity | **High for affected boards.** The default build cannot
provide that Ethernet interface. The same defconfig enables NFS root, so
a board relying on this interface as its only route to the root server
cannot mount root over it. That boot consequence is conditional and was
not tested on hardware. [NFS root setting](/home/sasha/linux-
cve/arch/microblaze/configs/mmu_defconfig:82) |
| 8.4 Trade-off | **High benefit for affected boards, low backport
risk.** The patch restores a deliberately supported interface through
two existing symbols. The additional built-in DMA, PHY, and serial
support is the concrete expansion in scope. |

### Phase 9 — Synthesis

**9.1 Record:** The strongest evidence for inclusion is the before-and-
after build on the target tree, backed by the commit that deliberately
enabled the driver and the later commit that made its dependency
mandatory. The evidence weighing against inclusion is the collateral
configuration growth and lack of a board-level test. The affected
population size and physical link behavior remain unverified.

**9.2 Record:** Applying the requested stable criteria to v7.3.6 gives
the following results. [Local stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:9)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Generated both configurations,
cross-compiled the affected drivers, and inspected built-in archive
membership. |
| Fixes a real user-facing bug | PASS | The baseline omits the Ethernet
driver explicitly requested by the architecture. |
| Fixes an important issue | PASS | Affected boards lose use of that
network interface with the default build. |
| Small and contained | PASS | Two additions in one architecture
defconfig. |
| No new feature or API | PASS | Restores an existing driver selection.
No driver code or interfaces change. |
| Applies to this tree | PASS | Exact preimage match and successful
apply check. |

**9.3 Record:** This qualifies as a defconfig dependency fix. The
demonstrated failure is the omission of a supported driver from a
successful build. No device-ID, quirk, or device-tree exception is
needed.

**9.4 Record:** The reproduced loss of default Ethernet support
justifies backporting the two-line change to this checkout.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the candidate by path-limited subject search and read the
full commit. Confirmed the subject, author, two trailers, and stated
rationale. The hash embedded in the mail ID did not resolve as a local
commit. The matching Git commit is `6b125c73aaa0`. |
| 2 | Inspected `git show --numstat --patch`, both Kconfig dependency
chains, the 8250 default, and `scripts/diffconfig` output. Confirmed the
two-line diff and effective symbol changes. |
| 3 | Ran line-range blame, path-limited file and author histories, `git
show` on the original default and dependency change, and release-
tag/`HEAD` ancestry checks. Read the maintainer entry and related
networking commits. |
| 4 | Ran `b4 dig` in default, `-a`, `-w`, and `-m` modes and read the
two-message mbox. Direct web access to lore was blocked. The b4 archive
interface recovered the thread and returned no stable-list matches for
the candidate queries. |
| 5 | Inspected the driver Makefiles, platform registration and matching
code, probe callbacks, registration calls, and sibling defconfig
selections. |
| 6 | Checked the local version, compared blob IDs, and ran the apply
check. Existing in-tree build artifacts prevented an out-of-tree build
directly from the checkout. I used a clean temporary export of `HEAD`,
supplied the required build inputs, and generated both configs with
`ARCH=microblaze`. |
| 7 | Read the latest 20 path-limited `arch/microblaze` history entries
and checked the architecture's default config selection. |
| 8 | Cross-compiled with MicroBlaze GCC 15.2.0. `ar t` confirmed the
baseline Ethernet archive omitted AXI Ethernet and the patched archives
contained `xilinx_axienet_main.o`, `xilinx_axienet_mdio.o`, and
`xilinx_dma.o`. `readelf` confirmed MicroBlaze machine type. Full-kernel
boot, physical link operation, and NFS-root boot remain unverified. |
| 9 | Compared the verified configuration, build, scope, and
applicability results against the checked-out stable rules. |

**YES**

 arch/microblaze/configs/mmu_defconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/microblaze/configs/mmu_defconfig b/arch/microblaze/configs/mmu_defconfig
index fbbdcb394ca24..7f9b19d0d9dbf 100644
--- a/arch/microblaze/configs/mmu_defconfig
+++ b/arch/microblaze/configs/mmu_defconfig
@@ -70,6 +70,8 @@ CONFIG_XILINX_WATCHDOG=y
 CONFIG_FB=y
 CONFIG_FB_XILINX=y
 # CONFIG_USB_SUPPORT is not set
+CONFIG_DMADEVICES=y
+CONFIG_XILINX_DMA=y
 CONFIG_UIO=y
 CONFIG_UIO_PDRV_GENIRQ=y
 CONFIG_UIO_DMEM_GENIRQ=y
-- 
2.53.0

