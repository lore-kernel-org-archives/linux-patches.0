Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873357;
	b=r5s2zFH2KdZKInCX+SMh9oTF+6XelBdZolMqt/ML5ALHnHmD38DhgrOxyBrWI6wK5oQb
	 1w81YwV4iH9Hibt/yyXA8MGONaWoaCilBkliyCUT+qIVwj/25Ocrv8W6XM+qggy3bCjEu
	 yc+DJBCjCn26bv6qL6A85UDMLxeSw+WaNbKc/u0MkWmfUA80d9Kmh+3HZyTDAr+lx5P7w
	 +lbCiJncmRjMZkndkREMYBRlvFPyFVh9Jrgxqau9fcAcVPdRBjWiIQ9fLSfOFS/rgT0tE
	 Bf+l29enRD/RzPNFk7tWNrbTGEZfLtbVsPrr1hN5HuwY9w6n+LGrUkfA0QmrCrh+iqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=hk6uLbVGIcicugORCcpczh6kL1ASPDEwDZQNbKd+jkY=;
	b=xIyz6dSvKz7prZ23A6mJk+ZMuiGp2rELx3qXUPCzricqvh+TPaaRD2a1dsiyHCyLvcLW
	 etNNVeMuor8woDwf0HqBCiZ0SwPK57dQI2UO9FQ2NF9GvOov80iSFkgeM8rpsktUnldKX
	 WA9Fo96z8QN6/1Bv+JazO0x80BkuBa2fe2Jet7tSwjKUFfKmpzROEGuNJzElzrP2qcBEx
	 do6vtDIp2U10dGmibLWV+sm0a/Ic+rGTfpp7dz9b9yZnEp9VaE1FjCIRJabzlDFK0wG6v
	 3dHpmFPk8CPOUPXpMJbEaTi132zPJguAf7yZqUhv7kMs72foa3o0kbV067x0kNWQ0Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="onCBhe//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 446856075407;
	Mon, 21 Dec 2026 17:15:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=onCBhe//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0CCC81F00AED;
	Mon, 21 Dec 2026 17:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873356;
	bh=hk6uLbVGIcicugORCcpczh6kL1ASPDEwDZQNbKd+jkY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=onCBhe//HWui9g7eUL/PcWK/z+5NHmO+d6ksVxqCdYwYtjKE/s9N1pwE36iQd7u/y
	 CK5l9IFv8AGgFIjRI5nGKWPv+pNv8CqxtNUFIsnubqyDgVRBNyLLyYhCOXaYNMkiP0
	 DKo9huKe/LvB8ceg+EZ18vy6MsbTaOxq5SuzAYJnlQTuIbmdpZ6/07spye4G98UXUE
	 HtSaP7ahciMKMoJQfAzCf5S4gJ1cXtT3de5qs9D6vV0S6IlqeQDBHezohb5VPw1t/H
	 /IzwkoNj7uI/CqsqihJxkP+VnCOp/0b6tHKy9qaZ27P0B950PYibnh+anOT0lwBns0
	 5IfWSsEHbDROg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Orgad Shaneh <orgads@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sasha Levin <sashal@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] MIPS: OCTEON: program L2C_CTL, not L2C_CFG, on OCTEON II
Date: Mon, 21 Dec 2026 11:50:03 -0500
Message-ID: <20261221171316.1184659-88-sashal@kernel.org>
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

From: Orgad Shaneh <orgads@gmail.com>

[ Upstream commit bd978130307cfe330b98e7a5fccfd489d736f6a7 ]

cvmx_helper_initialize_packet_io_global() sets the L2 arbitration modes
by rewriting L2C_CFG. That register (0x1180080000000) does not exist on
OCTEON II; there the L2 controller is configured through L2C_CTL
(0x1180080800000), whose corresponding fields are rsp_arb_mode and
xmc_arb_mode.

On a CN6335 the stray write hung the board hard when this function ran -
no exception, no watchdog, just a dead console.

Keep the L2C_CFG write for CN3XXX/CN5XXX and program L2C_CTL on CN6XXX
with the values the vendor SDK uses there (rsp_arb_mode 1,
xmc_arb_mode 0), which is the same trade the existing code makes for
the older parts: keep IO blocks from being starved under high L2 load.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
Signed-off-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `bd978130307cf` to the checked-out v7.3.6 tree
(`1a0388846138`).** Its Ethernet probe still accesses an L2 register
that the hardware SDK excludes on CN6XXX. The author observed a CN6335
board hang at that access. The patch applies cleanly, the patched kernel
object cross-builds, and the new register address and field values match
the SDK. The main limitation is CNF71XX coverage, which the author
addressed in a separate follow-up. [Local register
access](/home/sasha/linux-cve/arch/mips/cavium-octeon/executive/cvmx-
helper.c:1032) · [Hardware report](https://lore.kernel.org/linux-
mips/20260915071306.15006-4-orgads@gmail.com/) · [CNF71XX follow-
up](https://lists.openwall.net/linux-kernel/2026/10/19/258)

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `MIPS: OCTEON`. Action verb `program`. The
stated intent is to select the correct L2 arbitration register on OCTEON
II. |
| 1.2 Tags | `Assisted-by: Claude:claude-opus-5`; `Signed-off-by: Orgad
Shaneh <orgads@gmail.com>`; `Signed-off-by: Thomas Bogendoerfer
<tsbogend@alpha.franken.de>`. These are all the trailers. |
| 1.3 Body | The author reports that writing `L2C_CFG` during packet-I/O
initialization hung a CN6335, with a dead console and no observed
exception or watchdog recovery. The body identifies the board and
register addresses but gives no affected kernel release or stack trace.
|
| 1.4 Hidden fix | The subject describes a register change. The body
explicitly identifies the board hang it fixes. High L2 load explains the
arbitration policy; the reported hang occurred during initialization. |

### Phase 2 — Diff

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `arch/mips/cavium-octeon/executive/cvmx-
helper.c`, with 15 insertions and 5 deletions in
`cvmx_helper_initialize_packet_io_global()`. |
| 2.2 Hunks | The first hunk removes the function-wide `l2c_cfg`
declaration. The second replaces the unconditional `L2C_CFG` read-
modify-write with a model check. CN6XXX reads `L2C_CTL`, sets
`rsp_arb_mode=1` and `xmc_arb_mode=0`, then writes it back. The fallback
performs the original `L2C_CFG` operation with both original fields
cleared. |
| 2.3 Mechanism | Hardware register selection. The SDK restricts
`L2C_CFG` (`0x1180080000000`) to CN3XXX/CN5XXX and lists `L2C_CTL`
(`0x1180080800000`) for CN61XX, CN63XX, CN66XX and CN68XX. Its
packet-I/O initializer uses the candidate’s two field values. [SDK
register definitions](https://github.com/HighW4y2H3ll/OCTEON-im8724-
SDK/blob/45fe77bbbc785a3cd7b8889604f02d68ab4a25b3/executive/cvmx-l2c-
defs.h#L298) · [SDK
initialization](https://github.com/HighW4y2H3ll/OCTEON-
im8724-SDK/blob/45fe77bbbc785a3cd7b8889604f02d68ab4a25b3/executive/cvmx-
helper.c#L1860) |
| 2.4 Quality | The change preserves unrelated register bits and
introduces no locking, allocation, API or error-path change. Its scope
is narrower than its title because the local `OCTEON_IS_OCTEON2()`
predicate also includes CNF71XX. [Local model
definitions](/home/sasha/linux-cve/arch/mips/include/asm/octeon/octeon-
model.h:388) |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | All four unconditional register-access lines trace to
`80ff0fd3ab645`, the original Octeon Ethernet import, first released in
v2.6.31. CN63XX model detection arrived separately in `a70b13a9f07ae`,
first released in v2.6.37. Those dates establish code history. The first
release on which a CN6335 actually hung is unverified. |
| 3.2 Fixes target | The candidate has no `Fixes:` trailer. Blame and
release-tag ancestry establish the origin of the affected lines
independently. |
| 3.3 File history | Related changes include OCTEON II interface
detection (`d8ce75934b888`), CN66XX interface support (`aa88b7066a10e`)
and an interface-mode type conversion (`1397bb27f46ed`). The local file
is byte-identical to the candidate’s parent version. |
| 3.4 Author | Orgad Shaneh has other Octeon contributions in local
history, including USB device-tree handling and Ethernet TX cleanup.
`MAINTAINERS` lists Thomas Bogendoerfer, the candidate’s committer and
second signatory, as MIPS maintainer. [MIPS entry](/home/sasha/linux-
cve/MAINTAINERS:18207) |
| 3.5 Prerequisites | The model predicate, both register addresses, both
unions and all four fields exist locally. The preceding series patches
change L2-cache helpers and early boot code. The candidate builds
against v7.3.6 independently of them. |

### Phase 4 — Mailing list and hardware evidence

| Step | Record: |
|---|---|
| 4.1 Discussion | `b4 dig` matched the exact patch ID to the September
15 submission, patch 4/5. Its revision search found v1. Thomas replied
that he applied it to `mips-next`. The recovered original thread
contains no objection or stable nomination. [Original
submission](https://lore.kernel.org/linux-
mips/20260915071306.15006-4-orgads@gmail.com/) · [Maintainer
reply](https://lists.openwall.net/linux-kernel/2026/09/26/516) |
| 4.2 Recipients | `b4 dig -w` identified Orgad Shaneh, Thomas
Bogendoerfer, `linux-mips@vger.kernel.org` and `linux-
kernel@vger.kernel.org`. The maintainer’s reply confirms receipt. There
is no separate `Reviewed-by` or `Tested-by` trailer. |
| 4.3 Bug report | The original submission is the firsthand report for
one CN6335. I found no independent board report or explicit post-fix
hardware test result in the recovered exchange. |
| 4.4 Series and follow-up | The four siblings concern L2 register
selection in cache helpers, CN66XX cache geometry, cache fuses and a
prefetch erratum. A separate October patch, resent in November, broadens
this candidate’s predicate to cover CNF71XX. The author explicitly
describes that follow-up as inspection-only. [Follow-
up](https://lists.openwall.net/linux-kernel/2026/10/19/258) · [Resend](h
ttps://lkml.indiana.edu/hypermail/linux/kernel/2611.2/06361.html) |
| 4.5 Stable discussion | Searches of the stable-list mirror for the
subject and for `CN6335 L2C_CFG` returned no matching discussion. The
broader `CN6335` query returned unrelated flash-driver patches. [Stable-
list subject search](https://lore-
kernel.gnuweeb.org/stable/?q=s%3A%22program+L2C_CTL%22) |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Function | `cvmx_helper_initialize_packet_io_global()` is the only
modified function. |
| 5.2 Callers | A tree-wide C/header search found one call site, in
`cvm_oct_probe()`. The other matches are the definition, export,
declaration and compile-test stub. [Probe call](/home/sasha/linux-
cve/drivers/staging/octeon/ethernet.c:718) |
| 5.3 Callees | The helper uses `cvmx_read_csr()` and `cvmx_write_csr()`
for the hardware access, before `cvmx_pko_initialize_global()`,
interface probing and IPD/PKO setup. [CSR accessors](/home/sasha/linux-
cve/arch/mips/include/asm/octeon/cvmx.h:266) · [Initialization
order](/home/sasha/linux-cve/arch/mips/cavium-octeon/executive/cvmx-
helper.c:1032) |
| 5.4 Call chain | A matching `cavium,octeon-3860-pip` device binds to
the platform driver. Its probe configures common hardware and calls the
helper. This is reachable during driver binding, before packet traffic.
I found no direct unprivileged userspace entry point. [Driver
registration](/home/sasha/linux-
cve/drivers/staging/octeon/ethernet.c:1015) |
| 5.5 Similar patterns | Local `cvmx_l2c_address_to_index()` already
selects `L2C_CTL` for CN6XXX and `L2C_CFG` on the fallback path. In the
affected helper file, interface-mode detection explicitly groups CNF71XX
with CN6XXX, corroborating the later coverage concern. [Cache
helper](/home/sasha/linux-cve/arch/mips/cavium-
octeon/executive/cvmx-l2c.c:735) · [Interface
detection](/home/sasha/linux-cve/arch/mips/cavium-octeon/executive/cvmx-
helper.c:309) |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Bug present | `git describe HEAD` returned `v7.3.6`. Lines
1032–1035 still read and write `CVMX_L2C_CFG` unconditionally. |
| 6.2 Backport difficulty | Clean apply. `git apply --check` passed.
Applying the patch to an isolated copy produced the exact upstream
result blob, `107b1be4a45ee`. The patched object cross-built with
`cavium_octeon_defconfig`, including the CN63XX pass-1 erratum option. |
| 6.3 Equivalent fix | The unconditional access remains in the checked-
out source. The file matches the upstream preimage `1985cd66806a8`, and
a path-limited history search found no alternative arbitration fix. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** in population scope. The changed code
is MIPS Octeon architecture support, called by the staging Octeon
Ethernet driver. A failure can nevertheless stop the entire affected
board. |
| 7.2 Activity | The last 20 local Octeon architecture commits include
USB fixes and executive-library maintenance. The arbitration block
itself still blames to the original import. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Octeon CN6XXX systems that bind the packet-I/O
Ethernet driver. The local Octeon defconfig enables
`CONFIG_OCTEON_ETHERNET=y`. The CN6335 is the model with a firsthand
hang report. [Defconfig](/home/sasha/linux-
cve/arch/mips/configs/cavium_octeon_defconfig:132) |
| 8.2 Trigger | The old code accesses the register whenever the real
helper reaches this initialization block. The normal probe path requires
neither packet load nor a timing race. The hardware failure rate across
boards is unknown. |
| 8.3 Severity | **CRITICAL** on the reported board. The author observed
a system-wide hang with loss of console and no watchdog recovery. |
| 8.4 Trade-off | **High benefit, low regression risk.** The patch
removes the reported invalid access on CN6335, uses SDK-confirmed
settings and confines changed behavior to CN6XXX. CNF71XX continues down
its pre-existing legacy path; that omission limits coverage without
diminishing the CN6335 fix. |

### Phase 9 — Stable decision

**9.1 Record:** Evidence for backporting includes the firsthand board
hang, the reachable probe, the SDK register map, the matching local
preimage and successful build and register tests. The principal
limitation is incomplete OCTEON II coverage. Post-fix operation on
physical hardware, the earliest failing release and the number of
affected boards remain unverified.

**9.2 Record:** The six requested criteria give the following results.
[Local stable rules](/home/sasha/linux-cve/Documentation/process/stable-
kernel-rules.rst:10)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | **PASS** | SDK agreement, successful
MIPS64 object build and 32 passing mocked register checks. Physical
post-fix testing remains unverified. |
| Fixes a real user-visible bug | **PASS** | Firsthand CN6335 report and
reachable local driver path. |
| Important issue | **PASS** | Whole-board hang during Ethernet
initialization. |
| Small and contained | **PASS** | One function, one file, +15/−5. |
| No new feature or API | **PASS** | Corrects register selection inside
an existing initializer. |
| Applies to this checkout | **PASS** | Clean application, exact
upstream result blob and successful cross-build. |

**9.3 Record:** The hardware-specific fix qualifies under the stable
rules’ explicit hang criterion.

**9.4 Record:** Backport the candidate to v7.3.6. The CNF71XX follow-up
is independently relevant and is not a prerequisite for fixing the
reported CN6335 hang.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the full upstream commit and trailers with `git show`.
Matched the subject, author, hardware report and trailers against the
supplied candidate. |
| 2 | Inspected both diff hunks and `--numstat`. Checked the local CSR
addresses, bitfields and model definitions against the SDK register
checks and initialization code. |
| 3 | Ran line-limited `git blame`, path-limited file, author and
subject histories, `git show` on related commits, and release-tag
ancestry checks. Confirmed the original lines and subsequent CN63XX
detection separately. The historical helper path is absent in v2.6.30
and present in v2.6.31. |
| 4 | Ran `b4 dig` with `-c`, `-a`, `-w` and `-m`; read all ten messages
in the saved series thread. Some individual lore fetches returned HTTP
503, and direct web searches encountered access errors. The saved thread
and archive mirrors supplied the original exchange, the later follow-up
and the stable-list search results. |
| 5 | Used `git grep` and source inspection because semcode was
unavailable. Checked the platform match, probe, real-helper versus stub
selection, CSR accessors, initialization order and sibling register-
selection logic. |
| 6 | Checked `HEAD`, the Makefile version, ancestry, local history,
both blob IDs and `git apply --check`. Initial scratch-build attempts
exposed missing scheduler/syscall build inputs and an LLVM assembler
limitation. After supplying the inputs and using GNU `as`, the unchanged
Octeon defconfig produced a big-endian MIPS64 `cvmx-helper.o` containing
the patched symbol. |
| 7 | Read the MIPS `MAINTAINERS` entry, Octeon Ethernet Kconfig and
defconfig, and the last 20 local Octeon architecture commits. |
| 8 | Ran the extracted patched register block under `qemu-mips64` with
mocked CSRs and the local model and bitfield definitions. Eight
processor IDs × four initial register values passed checks for address,
read/write count and bit preservation. A forced legacy-path negative
control failed on the first CN63XX case as expected. This tested
register programming without emulating a physical board hang. [Register
test](/tmp/octeon-l2-review.6Fsr0nsu/register-check.c) |
| 9 | Read the checkout’s stable rules and verified the upstream
commit’s mainline ancestry. The verdict rests on the local defect,
hardware report, applicability and test results. |

**YES**

 .../cavium-octeon/executive/cvmx-helper.c     | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/arch/mips/cavium-octeon/executive/cvmx-helper.c b/arch/mips/cavium-octeon/executive/cvmx-helper.c
index 1985cd66806a8..107b1be4a45ee 100644
--- a/arch/mips/cavium-octeon/executive/cvmx-helper.c
+++ b/arch/mips/cavium-octeon/executive/cvmx-helper.c
@@ -1014,7 +1014,6 @@ int cvmx_helper_initialize_packet_io_global(void)
 {
 	int result = 0;
 	int interface;
-	union cvmx_l2c_cfg l2c_cfg;
 	const int num_interfaces = cvmx_helper_get_number_of_interfaces();
 
 	/*
@@ -1029,10 +1028,21 @@ int cvmx_helper_initialize_packet_io_global(void)
 	 * to the cores. This avoids conditions where IO blocks might
 	 * be starved under very high L2 loads.
 	 */
-	l2c_cfg.u64 = cvmx_read_csr(CVMX_L2C_CFG);
-	l2c_cfg.s.lrf_arb_mode = 0;
-	l2c_cfg.s.rfb_arb_mode = 0;
-	cvmx_write_csr(CVMX_L2C_CFG, l2c_cfg.u64);
+	if (OCTEON_IS_MODEL(OCTEON_CN6XXX)) {
+		union cvmx_l2c_ctl l2c_ctl;
+
+		l2c_ctl.u64 = cvmx_read_csr(CVMX_L2C_CTL);
+		l2c_ctl.s.rsp_arb_mode = 1;
+		l2c_ctl.s.xmc_arb_mode = 0;
+		cvmx_write_csr(CVMX_L2C_CTL, l2c_ctl.u64);
+	} else {
+		union cvmx_l2c_cfg l2c_cfg;
+
+		l2c_cfg.u64 = cvmx_read_csr(CVMX_L2C_CFG);
+		l2c_cfg.s.lrf_arb_mode = 0;
+		l2c_cfg.s.rfb_arb_mode = 0;
+		cvmx_write_csr(CVMX_L2C_CFG, l2c_cfg.u64);
+	}
 
 	cvmx_pko_initialize_global();
 	for (interface = 0; interface < num_interfaces; interface++) {
-- 
2.53.0

