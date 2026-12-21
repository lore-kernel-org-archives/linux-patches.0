Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873319;
	b=birO9niLgZ+wP7zawiePKhzpP7QECOtOgi7P7FowZafDrJzsAdTTLQt5pHCiw3s3izw2
	 baJoqe+wMnHCxF+Pq2AD7lJKb8x3/AdW0XhzG9rsCeP32Jz6G3tkCrLPg3vfkP1tCCLOL
	 UVAmhCLo7v/8ULZg4OVRk/ZYgizRHLPrdxi26mYoYJWQw++qmtSdRpwrV5jvjf0OStjoT
	 STtmXHpPad2cmq4mkYTJ0J9+n6CiLqCaWfF9cmOBhTY+O0+3isvg+BESPAsBjqVpDSDtL
	 jTubtCjk0kEbgbYShPOSc8aHHggj8fZScDG4KBnGMPGjI4iqH9fCUdZG4TdiFB1A4jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=IrxRTqgdmmzz7bZksoQyHVih4sG6z+SUfV7YDtlll0o=;
	b=Mtq/0MWM3f5MVScY8Io4xCVH+b+OH/4g9nwQAZ8iNW+QnfinfgnF6IHJ1CnBpzxwpOKz
	 usXY/vz8AihEEGv9qw2A3S0lpZJAHBWvjPILOyo4mQNZGGmaS1/d91RZesoyGnWL4wGSR
	 YHOsoJHKBq3T58cbAnHp5EdMXoTLlQ4H+XncE61aUo+iH1Bm7tCEDQErwIhhKkoKfuuu4
	 xOovzktCWPbT2auDfV5PgoKZQQvSauKYtAR/oe6cUHrY3uSyMkSwiQfWMpIMmnppV0jjl
	 oP8iCT0xWS08pH2uwRVNpFof54qbZxT9oqzZnIN4PskiEf4dvaU4qJ0sEAfT3ueqwtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLfP9KKa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 197A460A6F50;
	Mon, 21 Dec 2026 17:15:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gLfP9KKa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21A861F000D9;
	Mon, 21 Dec 2026 17:15:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873319;
	bh=IrxRTqgdmmzz7bZksoQyHVih4sG6z+SUfV7YDtlll0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gLfP9KKaJ5HECEf+a7sl4Kwi2UUk6zex5NIU1BCVj0uI08KupLSvtjLWZZveSyiwC
	 Q4kDfXe0vE6973Fq5Hwe/kFkJ1oCqCUGHkr08Ic6Mc4SpfcptOsWxsWt9VQGbsyR17
	 0cGgbu/loJNhKXAgvi8AWvpM6i3QrUigtW5KE4e2k10BoIU3aOXWGZUsvZs6rvlFR/
	 XxeB4VFIq3asFX0y9IP79QbKXrtt64esu6UCxe+hb7bxMAOF7e7z8VAouS538622Ry
	 QhwORxrv7k0Zy4Uz6b/QCHo/VDeKWjo1oFjz5g1zKaD2Fyp82UkUe7r/ecT8U5akcm
	 oqJwezAYnXIMw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Orgad Shaneh <orgads@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Sasha Levin <sashal@kernel.org>,
	linux-mips@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] MIPS: OCTEON: require the Core-14449 workaround only on CN63XX pass 1
Date: Mon, 21 Dec 2026 11:49:41 -0500
Message-ID: <20261221171316.1184659-66-sashal@kernel.org>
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

[ Upstream commit 7b4b139612f8aa1bf85176740612baeea0b6c867 ]

prom_free_prom_memory() probes the hint field of a compiler-emitted
PREF and panics when it is not 28, which is what -Wa,-mfix-cn63xxp1
(CONFIG_CAVIUM_CN63XXP1) rewrites every prefetch in the kernel to. The
test is gated on OCTEON_IS_MODEL(OCTEON_CN6XXX), so it fires on every
OCTEON II part, including the pass 2 chips that do not need the
workaround:

  Kernel panic - not syncing: OCTEON II DCache prefetch workaround not
  in place (cfa00004).
  Please build kernel with proper options (CONFIG_CAVIUM_CN63XXP1).

on a CN6335-AAP pass 2.2.

Core-14449 is a CN63XX pass 1.x erratum, and the vendor's own runtime
check says so: it errors out only for OCTEON_CN63XX_PASS1_X without the
fix, and otherwise merely warns about lost performance when fixed code
runs on a part that is not a CN63XX. Narrow the check to CN63XX pass
1.x to match.

The alternative - enabling CONFIG_CAVIUM_CN63XXP1 to satisfy the check -
is not free: the assembler flag rewrites every prefetch in the kernel
(77 of them in this build) to pref 0x1c, which is worth avoiding on an
in-order core whose receive path is dominated by memcpy.

uasm_i_pref() keeps its OCTEON_CN6XXX condition: it only touches the
handful of runtime-generated TLB handlers, where the cost does not
matter.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Orgad Shaneh <orgads@gmail.com>
Signed-off-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7b4b139612f8a` to the checked-out v7.3.6 tree.** This tree
can panic during boot on a CN6335-AAP pass 2.2 because it requires a
prefetch workaround documented for CN63XX pass 1.x. The reported
instruction decodes to exactly the hint that the local kernel rejects.
The one-line change applies cleanly, and a test using this tree’s model
matcher confirmed that all three named pass-1 revisions still enter the
protective check. [Local boot check](/home/sasha/linux-
cve/arch/mips/cavium-octeon/setup.c:1110) · [Hardware report](https://lo
re.kernel.org/all/20260915071306.15006-5-orgads@gmail.com/) · [OCTEON
SDK release notes](https://github.com/HighW4y2H3ll/OCTEON-
im8724-SDK/blob/master/release-notes.txt#L808-L811)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `MIPS: OCTEON`. Action verb `require`. The
  commit limits mandatory Core-14449 workaround verification to CN63XX
  pass 1.x.
- **1.2 Record:** The complete trailers are `Assisted-by: Claude:claude-
  opus-5`, `Signed-off-by: Orgad Shaneh <orgads@gmail.com>`, and
  `Signed-off-by: Thomas Bogendoerfer <tsbogend@alpha.franken.de>`.
  There are no `Fixes`, `Reported-by`, `Tested-by`, `Reviewed-by`,
  `Acked-by`, `Link`, or `Cc` trailers. The hardware report is in the
  body.
- **1.3 Record:** Shaneh reports a boot panic on a CN6335-AAP pass 2.2
  with instruction `0xcfa00004`. Its opcode is `0x33` (`PREF`) and its
  hint is `0`. It therefore passes the local opcode check and reaches
  the panic requiring hint `28`. The report identifies the silicon
  revision but gives no kernel release. The count of 77 rewritten
  instructions applies to the author’s build. [Original submission](http
  s://lkml.iu.edu/hypermail/linux/kernel/2609.1/18012.html)
- **1.4 Record:** This is an explicit boot-failure fix. The performance
  cost of enabling the workaround is secondary to the observed panic.

### Phase 2 — Diff

- **2.1 Record:** One file, `arch/mips/cavium-octeon/setup.c`, one
  insertion and one deletion. The sole modified function is
  `prom_free_prom_memory()`.
- **2.2 Record:** The single hunk replaces `OCTEON_CN6XXX` with
  `OCTEON_CN63XX_PASS1_X` in the outer condition. Previously, CN63XX
  pass 2.2 entered the instruction probe. With the patch it skips the
  probe. Pass 1.x still executes both the opcode and hint checks.
- **2.3 Record:** The bug is an overly broad hardware-revision match on
  the normal boot path. The local header also distinguishes CNF71XX from
  `OCTEON_CN6XXX`, so the precise old scope is CN6XXX, narrower than the
  submission’s phrase “every OCTEON II part.” [Model definitions and
  matcher](/home/sasha/linux-cve/arch/mips/include/asm/octeon/octeon-
  model.h:275)
- **2.4 Record:** Regression risk is low. The patch changes which CPUs
  enter the probe. The probe instructions, assembler option, and runtime
  instruction generator retain their existing behavior. The SDK release
  notes identify CN63XX pass 1.x as the target of the prefetch
  workaround. [SDK release
  notes](https://github.com/HighW4y2H3ll/OCTEON-
  im8724-SDK/blob/master/release-notes.txt#L808-L811)

### Phase 3 — Git history

- **3.1 Record:** `c9941158fd8a` introduced the probe with the
  **pass-1.x** guard in the v2.6.37 development cycle. `e3d0ead59f6c`
  broadened it to CN6XXX, first present in v4.0. Blame attributes
  today’s spelling to `8e7291d603a3`, which replaced the intermediate
  macro with its equivalent model test in 2020. All three commits are
  ancestors of local `HEAD`.
- **3.2 Record:** There is no `Fixes` target. Following blame identified
  `e3d0ead59f6c` as the behavioral regression. Its diff explicitly
  defined `CAVIUM_OCTEON_DCACHE_PREFETCH_WAR` as
  `OCTEON_IS_MODEL(OCTEON_CN6XXX)` and used it in the boot check.
  [Original broadening
  patch](https://lore.kernel.org/all/1421327487-28679-10-git-send-email-
  aleksey.makarov@auriga.com/)
- **3.3 Record:** The last 20 local file changes include the 2020 macro
  removal and unrelated work on memory setup, configuration, and
  comments. The candidate was submitted as patch 5/5. The preceding
  change to the same file, `7d22c1e6d1fe6`, concerns L2 fuse detection
  in `prom_init()`.
- **3.4 Record:** Shaneh has other OCTEON contributions, including
  `126f16e0a1b35` on USB device-tree fixups and `8bd336b7495cc` on
  SWIOTLB sizing. Thomas Bogendoerfer is the listed MIPS maintainer and
  the candidate’s committer. [MAINTAINERS](/home/sasha/linux-
  cve/MAINTAINERS:18207)
- **3.5 Record:** The fix stands alone. The replacement macro already
  exists and is used in this same local file. None of patches 1–4
  supplies a symbol or code path needed by this hunk. [Existing pass-1.x
  use](/home/sasha/linux-cve/arch/mips/cavium-octeon/setup.c:603)

### Phase 4 — Mailing lists and external evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID. Its revision
  search found v1, submitted September 15, 2026. Bogendoerfer replied
  that he had applied it to `mips-next`. The retrieved thread contains
  no objection, requested revision, or reviewer nomination for stable. [
  Submission](https://lore.kernel.org/all/20260915071306.15006-5-
  orgads@gmail.com/) · [Maintainer
  reply](https://lore.kernel.org/all/areR7bJxN9YBgrn_@alpha.franken.de/)
- **4.2 Record:** Shaneh addressed the patch to Bogendoerfer and copied
  `linux-mips@vger.kernel.org` and `linux-kernel@vger.kernel.org`. The
  maintainer reply establishes acceptance. It contains no hardware test
  result.
- **4.3 Record:** A lore search for the board and prefetch symptom
  returned the submission and its reply. That establishes one reported
  board failure. The number of additional affected users is unknown.
- **4.4 Record:** Patches 1–4 address L2 register selection, CN66XX
  cache geometry, L2 fuse detection, and packet-I/O arbitration. Each
  addresses a different operation from the instruction probe. [Series th
  read](https://lore.kernel.org/all/20260915071306.15006-1-
  orgads@gmail.com/)
- **4.5 Record:** Stable-list searches by erratum number, subject, board
  name, and panic text returned no matches. No stable-specific technical
  objection surfaced.

### Phase 5 — Code semantics

- **5.1 Record:** `prom_free_prom_memory()` is the only modified
  function. Semcode was unavailable, so I traced the local source with
  `git grep` and `rg`.
- **5.2 Record:** MIPS `free_initmem()` calls `prom_free_prom_memory()`
  directly. The OCTEON platform links `setup.o`, providing the platform
  implementation of the weak MIPS hook. [MIPS caller](/home/sasha/linux-
  cve/arch/mips/mm/init.c:483) · [OCTEON Makefile](/home/sasha/linux-
  cve/arch/mips/cavium-octeon/Makefile:12)
- **5.3 Record:** The hook reads the processor ID through
  `OCTEON_IS_MODEL()`, emits `prefetch(foo)`, reads back the instruction
  word, and calls `panic()` on an unexpected opcode or hint. The guard
  is the only decision the patch changes. [Probe
  implementation](/home/sasha/linux-cve/arch/mips/cavium-
  octeon/setup.c:1110)
- **5.4 Record:** The call chain is `kernel_init()` → `free_initmem()` →
  OCTEON `prom_free_prom_memory()`. It runs before the kernel launches
  the userspace init program. Booting the affected image reaches the
  check without a syscall or timing race. [Kernel init
  sequence](/home/sasha/linux-cve/init/main.c:1554)
- **5.5 Record:** The separate `uasm_i_pref()` path still rewrites hints
  0–4 and 6–24 to 28 on CN6XXX. One correction to the submission matters
  here: local callers include the generated page-clear and page-copy
  routines, so its “only TLB handlers” description is inaccurate. This
  patch does not touch those callers. [Instruction
  generator](/home/sasha/linux-cve/arch/mips/mm/uasm.c:395) · [Page-
  operation callers](/home/sasha/linux-cve/arch/mips/mm/page.c:236)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The Makefile agrees. The overbroad CN6XXX guard is
  present at [setup.c:1112](/home/sasha/linux-cve/arch/mips/cavium-
  octeon/setup.c:1112).
- **6.2 Record:** `git apply --check --verbose` accepted the upstream
  diff with an 18-line offset. The index check also passed. No backport
  adjustment is required.
- **6.3 Record:** Source inspection and path-limited history found no
  equivalent local correction. The reported instruction still reaches
  the hint-mismatch panic on this tree.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** by reach: MIPS Cavium OCTEON platform
  initialization. Failure of this hook prevents the affected machine
  from completing boot.
- **7.2 Record:** The last 20 local OCTEON platform commits show ongoing
  maintenance, including USB and SWIOTLB fixes in September 2026. The
  specific family-wide probe behavior dates to v4.0.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is platform- and build-specific. The local
  Kconfig defaults `CONFIG_CAVIUM_CN63XXP1` to `n` and recommends that
  setting on hardware that does not need it. The shipped
  `cavium_octeon_defconfig` explicitly selects `y`.
  [Kconfig](/home/sasha/linux-cve/arch/mips/cavium-octeon/Kconfig:4) ·
  [Defconfig](/home/sasha/linux-
  cve/arch/mips/configs/cavium_octeon_defconfig:13)
- **8.2 Record:** On the reported pass-2.2 board, a kernel whose probe
  contains the reported hint `0` hits the panic each time it reaches
  that check. The trigger depends on the CPU revision and kernel image.
  There is no unprivileged runtime trigger in the traced path.
- **8.3 Record:** **CRITICAL for the affected machine.** The explicit
  `panic()` prevents startup of userspace init. The report supplies both
  the board revision and the instruction word.
- **8.4 Record:** **High benefit, low regression risk.** The change
  removes a boot blocker and retains enforcement on all three locally
  named CN63XX pass-1 revisions. Enabling the assembler workaround
  globally is a possible operational workaround, but it also rewrites
  eligible prefetch instructions elsewhere in the image. [MIPS build
  flag](/home/sasha/linux-cve/arch/mips/Makefile:176) · [GNU assembler
  specification](https://sourceware.org/binutils/docs/as/MIPS-
  Options.html)

### Phase 9 — Synthesis

- **9.1 Record:** Evidence for backporting includes the hardware report,
  exact instruction decode, original pass-specific implementation, SDK
  documentation, tested model matching, and clean application. The main
  caution is that the 2015 change deliberately broadened the guard, and
  a later SDK kernel also used that broader guard. The 2015 submission
  gives no silicon-specific reason for broadening it. I did not
  independently verify the particular vendor runtime warning cited by
  the author, a patched hardware boot, or the claimed performance cost.
  The decision rests on the boot failure and verified model scope. [2015
  submission](https://lore.kernel.org/all/1421327487-28679-10-git-send-
  email-aleksey.makarov@auriga.com/) · [SDK kernel
  guard](https://github.com/HighW4y2H3ll/OCTEON-
  im8724-SDK/blob/master/linux/kernel/linux/arch/mips/include/asm/mach-
  cavium-octeon/war.h#L25-L26)
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:7)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | The changed predicate passed an
11-chip-ID test using the local header, including pass 2.2 and all named
CN63XX pass-1 revisions. Hardware boot testing remains unverified. |
| Fixes a real user-visible bug | PASS | Reported board panic and
instruction match the local failure path. |
| Fixes an important issue | PASS | The kernel cannot complete boot with
the affected image. |
| Small and contained | PASS | One condition in one platform boot
function, `+1/−1`. |
| No new feature or API | PASS | Uses an existing model constant and
boot hook. |
| Applies to this tree | PASS | Working-tree and index apply checks
succeeded. |

- **9.3 Record:** Hardware erratum workaround scope correction. The
  reported panic also satisfies the ordinary stable bug-fix criterion.
- **9.4 Record:** Recommend backporting this commit independently to
  v7.3.6.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Located the commit by path-limited subject search. `git show`
confirmed the author, committer, message, trailers, and reported
instruction. |
| 2 | Inspected the upstream diff, full local function, model header,
Kconfig, and assembler documentation. Confirmed one changed condition,
both panic checks, and the documented hint-rewrite ranges. |
| 3 | Ran line-limited blame, inspected the three historical diffs, and
checked release and `HEAD` ancestry with `git merge-base --is-ancestor`.
Path-limited file, function, and author histories identified the
broadening, its later equivalent spelling, and the independent L2 work.
|
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the matched series and
replies, the 2015 submission, the SDK release notes, and SDK source.
Direct lore web and Atom requests failed, but the lore mailbox endpoint
returned the thread and search results. The stable queries returned “No
results found.” |
| 5 | Traced the platform build, weak hook, direct caller, init
sequence, CPU-ID read, prefetch probe, and `uasm_i_pref()` callers.
Confirmed the page-operation callers in local code. |
| 6 | Checked `git describe`, the Makefile, local source against `HEAD`,
related history, and both apply checks. Confirmed v7.3.6, the live buggy
condition, and clean application. |
| 7 | Read the MIPS `MAINTAINERS` entry and the last 20 commits under
`arch/mips/cavium-octeon/`. Confirmed maintainer identity and platform
activity. |
| 8 | Compiled and ran the old and new guard expressions against the
checkout’s header with supplied CPU IDs. CN63XX 1.0–1.2 entered both
guards. CN63XX 2.0–2.2 and the sampled CN61XX, CN66XX, and CN68XX
entered only the old guard. The CNF71XX and CN58XX controls entered
neither. Independently decoded `0xcfa00004` as opcode `0x33`, hint `0`.
|
| 9 | Checked the conclusions against the local stable rules. No full
kernel build, physical-board boot, or performance measurement was
performed. |

**YES**

 arch/mips/cavium-octeon/setup.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/mips/cavium-octeon/setup.c b/arch/mips/cavium-octeon/setup.c
index 1ad2602a0383e..9fde0d37932d6 100644
--- a/arch/mips/cavium-octeon/setup.c
+++ b/arch/mips/cavium-octeon/setup.c
@@ -1109,7 +1109,7 @@ EXPORT_SYMBOL(prom_putchar);
 
 void __init prom_free_prom_memory(void)
 {
-	if (OCTEON_IS_MODEL(OCTEON_CN6XXX)) {
+	if (OCTEON_IS_MODEL(OCTEON_CN63XX_PASS1_X)) {
 		/* Check for presence of Core-14449 fix.  */
 		u32 insn;
 		u32 *foo;
-- 
2.53.0

