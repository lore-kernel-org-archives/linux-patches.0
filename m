Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874517;
	b=5WcM0+A8auDkAe1/2oY49Ok7lOXtT68v2m5ulbGIuLYxKN+cSnlnPMW+31CpzajYQgbQ
	 6t3t/IyspaPO5BVZjQar33hZr8Sk/22zUBwXOEIft3V6Z9fgkdGVffdLFnRWK6uZhGbdc
	 zuNPua2JIh/2Fxj1T2uVn3gxn1MgVeMf9tUhnwXsiMEAkdj5S8CkFqWYPX/Y3sRxEBw7p
	 z7cfksQjmZwYvzuA3c5kDZdi9ypKqk/u7nZg/2txMYEpQFrongaj+7mLxEK09tajyO7R2
	 S0P7VTLl7eAMDwRuqCHgASt5RfHfNBrBX9h9Lv+T7aP4H+80rnW43bjyj4naicVFotg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874517;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=50DjraKAdCULWJAMB6fdlm+/iXq9nKD35BQNlSWs4Rw=;
	b=gSTCThJ+XOPk5rGBk+RKVxjVj/MAVrJ810SWLisoHHg4vEQgrCKrz8g4C+InEI3ktnnW
	 uH2mpbBVG91zc6+VTDydpiUachD3LSS2Qh7LVaA+p6I1AyW0g/MQ7ObzBTt8Io+tZCxXl
	 LgAwgCVUu1QkqQiibjphcBBuKdLlkP7rfi1B+/FUk7+/KAoyNSCODwckzBryT0nkgzpKQ
	 lJwHww3/QfCVjtdDsLzmvgwmdsBjurKM1Vla6p/TF8GvmrFoBpxmYpCydR7/pSS831nFe
	 uNKfn/1Xs2dvnEQ2eD4dghla0kOS9Ifgajtgpg0qaJ6I7D/hb1sS0Q/lbFc6IS4u1JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwUE9eq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCA660AB5D0;
	Mon, 21 Dec 2026 17:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NwUE9eq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A299E1F000E4;
	Mon, 21 Dec 2026 17:35:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874517;
	bh=50DjraKAdCULWJAMB6fdlm+/iXq9nKD35BQNlSWs4Rw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NwUE9eq0KvX59bPpj1q0XVdq02x+gnWdj0TpQVHTZsYPJ2enKMNqjRuUpZx1HeFEq
	 W51yJgq0rcE1CY1lRM6ZSdiwTFBrkeu7Dmb0Z6wjncps1YOS6CVOT+tJIFIYLFTq9f
	 jPmbYnvtKOtvyK+5CwHl92O54qdmP195V1GmlteU65ek+gugBruQEvIJOfTI+ssjik
	 uEzxkpqmxgqJ3ewZKaHghibPaTLvmUa2wLzr6Zxj+2Eu21n+Q0IdKrIxl4qGJQanHT
	 +30Ys56A6khEv+GKhWDF+qPaMpESShY1RG3VFncXCbcaSehVlg0wiG9eg7DvDwpccy
	 Epqzw9bRVRKbA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ihor Solodrai <ihor.solodrai@linux.dev>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Sasha Levin <sashal@kernel.org>,
	tglx@linutronix.de,
	mingo@redhat.com,
	dave.hansen@linux.intel.com,
	x86@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] x86/cpu: Initialize boot CPU cpuinfo defaults early
Date: Mon, 21 Dec 2026 12:00:28 -0500
Message-ID: <20261221171316.1184659-713-sashal@kernel.org>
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

From: Ihor Solodrai <ihor.solodrai@linux.dev>

[ Upstream commit 7a762b51a149b7bfe431a7571bc7df4beea52e5c ]

early_identify_cpu() clears the capability array, the CPUID table and
extended_cpuid_level, but the architectural defaults for the rest of struct
cpuinfo_x86 are set only later, in identify_cpu().

Use the same defaults from the start, so that the boot CPU does not
depend on a later reset to end up with the right ones.

Signed-off-by: Ihor Solodrai <ihor.solodrai@linux.dev>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Link: https://patch.msgid.link/20260916195203.1099646-3-ihor.solodrai@linux.dev
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `7a762b51a149b` to the checked-out v7.3.6 tree.** On this
tree, an x86-64 boot CPU that exposes CPUID leaf `0x80000008` but does
not advertise CLFLUSH can retain a 32-byte cache alignment after boot.
The kernel’s x86-64 default is 64 bytes. That value feeds slab alignment
decisions and appears in `/proc/cpuinfo`. A focused test of the
checkout’s detection code produced 32 bytes before the patch and 64
after it. The upstream commit applies cleanly. [Local
fallback](/home/sasha/linux-cve/arch/x86/kernel/cpu/common.c:1127) ·
[Slab alignment](/home/sasha/linux-cve/mm/slab_common.c:141) · [Author’s
explanation](https://lore.kernel.org/bpf/20260916195203.1099646-3-
ihor.solodrai@linux.dev/)

### Phase 1 — Commit message

- **1.1 Record:** The subsystem is `x86/cpu`, the verb is “Initialize,”
  and the intent is to establish architectural defaults before the boot
  CPU’s first identification pass.
- **1.2 Record:** The complete trailers are `Signed-off-by: Ihor
  Solodrai <ihor.solodrai@linux.dev>`, `Signed-off-by: Borislav Petkov
  (AMD) <bp@alien8.de>`, and `Link: https://patch.msgid.link/20260916195
  203.1099646-3-ihor.solodrai@linux.dev`. There are no `Fixes`,
  `Reported-by`, `Tested-by`, `Reviewed-by`, `Acked-by`, or `Cc`
  trailers.
- **1.3 Record:** The body describes an initialization-order dependency.
  Early detection clears capability and CPUID state, while the full
  identification pass historically supplied the remaining defaults. The
  commit body gives no affected version, crash, or reproducer. The
  author’s note below the submitted patch explains the 32-versus-64-byte
  consequence.
- **1.4 Record:** This is a correctness fix on this checkout. The later
  boot CPU reset on which the old code relied has been removed.
  [Submission and author’s note](https://lore.kernel.org/bpf/20260916195
  203.1099646-3-ihor.solodrai@linux.dev/) · [Local boot CPU
  path](/home/sasha/linux-cve/arch/x86/kernel/cpu/common.c:2161)

### Phase 2 — Diff

- **2.1 Record:** One file, `arch/x86/kernel/cpu/common.c`, changes by
  **+3/−4**. The only executable change is in `early_identify_cpu()`.
  The other edit updates its comment.
- **2.2 Record:** Before the change, early detection clears
  `x86_capability`, `cpuid`, and `extended_cpuid_level`. Afterwards it
  calls the existing `init_cpu_info()`, which performs those clears and
  establishes the vendor, model, cache, and address-width defaults,
  including the conditional VMX capability reset. Detection then
  proceeds in the same order.
- **2.3 Record:** The mechanism is an incorrect initialization default.
  `cpu_detect()` sets the cache-line size from leaf 1 only when CLFLUSH
  is advertised. With extended leaf `0x80000008` available,
  `get_cpu_address_sizes()` substitutes 32 if the size is still zero,
  then copies it into `x86_cache_alignment`. Starting at 64 preserves
  the x86-64 default through both identification passes. [CPU
  detection](/home/sasha/linux-cve/arch/x86/kernel/cpu/common.c:943) ·
  [Address-size handling](/home/sasha/linux-
  cve/arch/x86/kernel/cpu/common.c:1102)
- **2.4 Record:** The fix reuses the existing architecture-specific
  initializer and adds no locking, allocation, or API. The main review
  caveat concerns the comment: several fields are populated again during
  early detection itself. The executable change is small and directly
  addresses the observed value. [Initializer](/home/sasha/linux-
  cve/arch/x86/kernel/cpu/common.c:1786) · [Comment review](https://lore
  .kernel.org/all/e7ff3f8ea537dfb920e2eb4b8a10c729d4e40014cb801472f4be84
  8eab69da2c@mail.kernel.org/)

### Phase 3 — Git history

- **3.1 Record:** Blame attributes the 32-byte fallback to
  `2a38e4ca3022`, present by v6.10. The early capability clear and
  extended-level reset predate it. `fa6dcbc69ad4` added the CPUID-table
  clear. The change that made the wrong default **persist after boot**
  locally is `594e93600705`: its parent still called `init_cpu_info()`
  in `identify_cpu()`. Ancestry places that change between v7.3.5 and
  v7.3.6.
- **3.2 Record:** The candidate has no `Fixes` trailer to follow. The
  local regression point above was verified from the diff and its
  parent.
- **3.3 Record:** Recent file history includes `6621d3ab37f0`, which
  extracted the initializer, `6ecdbbac2c7f`, which inlined generic
  identification, and `594e93600705`, which restricted the full reset to
  secondary CPUs. Upstream, the candidate was patch 2 of 5.
- **3.4 Record:** Ihor Solodrai authored all five upstream series
  commits. The local `MAINTAINERS` entry lists signatory Borislav Petkov
  as an x86 maintainer. [x86 maintainers](/home/sasha/linux-
  cve/MAINTAINERS:29553)
- **3.5 Record:** The prerequisite is `init_cpu_info()`, present locally
  through `6621d3ab37f0`. The candidate can be applied on its own to
  this checkout.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID to **v3 2/5**. The
  cover letters establish that the series went through v1, v2, and v3.
  This patch was added in v2. Petkov questioned how much detail the
  uncommon CLFLUSH case warranted and requested a shorter changelog. The
  author retained the dependency explanation below the separator in v3.
  I found no NAK or stable nomination for this patch in the retrieved
  review. [v2 review](https://lore.kernel.org/all/20260915023115.GFaqit8
  zcWHGkAdHD5@fat_crate.local/) · [v3 cover letter](https://lore.kernel.
  org/bpf/20260916195203.1099646-1-ihor.solodrai@linux.dev/)
- **4.2 Record:** `b4 dig -w` lists x86 maintainers Petkov, Dave Hansen,
  Ingo Molnar, and Thomas Gleixner, along with the x86, LKML, BPF,
  KASAN, and MM lists. Petkov participated in review and signed the
  commit. The candidate carries no independent test trailer.
- **4.3 Record:** The linked series grew out of a KASAN false positive
  involving five-level paging and a transiently cleared LA57 capability.
  Patch 5 addresses that failure; its local counterpart is
  `594e93600705`. I found no report of a crash or data loss caused by
  the 32-byte cache default itself. The number of users affected by that
  default is unknown. [Original report](https://lore.kernel.org/bpf/2026
  0610175651.647515-1-ihor.solodrai@linux.dev/) · [Patch 5](https://lore
  .kernel.org/bpf/20260916195203.1099646-6-ihor.solodrai@linux.dev/)
- **4.4 Record:** Patch 1 supplies the shared helper. Patch 2
  establishes boot CPU defaults early. Patch 5 removes the late boot CPU
  reset. The author explicitly identified the dependency between patches
  2 and 5, and this checkout has the behavior that makes it matter.
  [Series explanation](https://lore.kernel.org/bpf/20260814235134.346143
  5-3-ihor.solodrai@linux.dev/)
- **4.5 Record:** An exact-subject stable archive query returned no
  candidate discussion. A separate query found the stable-list posting
  of the related late-reset fix. The original report thread discussed a
  possible stable workaround for KASAN. I found no stable-specific
  technical objection to this candidate in the material retrieved.
  [Related stable-list posting](https://lore.kernel.org/stable/202611181
  50306.044937267@linuxfoundation.org/)

### Phase 5 — Code semantics

- **5.1 Record:** `early_identify_cpu()` is the sole modified function.
  `init_cpu_info()` is its newly invoked helper.
- **5.2 Record:** The sole executable caller is `early_cpu_init()`,
  which passes `&boot_cpu_data`. This is the boot processor’s normal
  initialization path. [Caller](/home/sasha/linux-
  cve/arch/x86/kernel/cpu/common.c:1932)
- **5.3 Record:** The relevant callees are `init_cpu_info()`,
  `cpuid_scan_cpu()`, `cpu_detect()`, `get_cpu_cap()`, and
  `get_cpu_address_sizes()`. The first establishes the software default,
  while the detection routines can replace it with an enumerated value.
  [Early identification](/home/sasha/linux-
  cve/arch/x86/kernel/cpu/common.c:1821)
- **5.4 Record:** `start_kernel()` disables interrupts before
  `setup_arch()`, which calls `early_cpu_init()`. Later,
  `arch_cpu_finalize_init()` calls `identify_boot_cpu()` and copies the
  boot CPU data into the per-CPU record. There is no userspace call into
  this initialization path. Userspace can read the resulting cache
  fields through `/proc/cpuinfo`. [Boot order](/home/sasha/linux-
  cve/init/main.c:999) · [Per-CPU copy](/home/sasha/linux-
  cve/arch/x86/kernel/cpu/common.c:2641) · [CPU information
  output](/home/sasha/linux-cve/arch/x86/kernel/cpu/proc.c:136)
- **5.5 Record:** The sibling path `identify_secondary_cpu()` already
  calls `init_cpu_info()` before detection. Consequently the boot and
  secondary CPUs can start detection with different cache defaults even
  when they expose the same CPUID information. [Secondary CPU
  path](/home/sasha/linux-cve/arch/x86/kernel/cpu/common.c:2178)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` reports **v7.3.6**, commit
  `1a0388846138`. The three manual early resets and the missing boot CPU
  helper call are present in the checked-out source. The persistent
  regression first appears in this stable series at v7.3.6.
- **6.2 Record:** `git show 7a762b51a149b | git apply --check --verbose
  -` passed with a one-line offset. The supplied expanded-context
  rendering fails because it includes an adjacent Cyrix comment reworded
  locally. The ordinary upstream patch applies without a code
  adjustment.
- **6.3 Record:** The local tree contains the helper extraction and
  late-reset fix. Inspection of both boot identification passes confirms
  that neither supplies the missing early 64-byte default. [Early
  pass](/home/sasha/linux-cve/arch/x86/kernel/cpu/common.c:1823) · [Late
  pass](/home/sasha/linux-cve/arch/x86/kernel/cpu/common.c:1997)

### Phase 7 — Subsystem

- **7.1 Record:** **CORE within x86.** The change is in architecture-
  wide boot processor identification. The observable cache-default
  defect requires a particular CPU feature combination.
- **7.2 Record:** The latest 20 commits touching `arch/x86/kernel/cpu/`
  show active maintenance, including CPU identification, mitigation,
  resctrl, microcode, and machine-check changes.

### Phase 8 — Impact and risk

- **8.1 Record:** The verified affected population is x86-64 systems or
  guests exposing address-size leaf `0x80000008` without CLFLUSH. QEMU
  accepted this feature combination for its `qemu64` model.
- **8.2 Record:** The trigger is deterministic during boot for the
  tested CPUID inputs. It requires neither a race nor userspace action.
  Deployment prevalence is unverified.
- **8.3 Record:** **MEDIUM severity.** The boot CPU retains the wrong
  software cache-line size. On x86, `cache_line_size()` reads
  `boot_cpu_data.x86_cache_alignment` directly. Slab uses it when
  calculating alignment for `SLAB_HWCACHE_ALIGN` caches, and
  `/proc/cpuinfo` reports the stored values. A crash, corruption, or
  measured performance loss from this discrepancy is unverified. [x86
  cache-line accessor](/home/sasha/linux-
  cve/arch/x86/include/asm/processor.h:237) · [Slab
  calculation](/home/sasha/linux-cve/mm/slab_common.c:128)
- **8.4 Record:** **Moderate benefit for affected systems, low backport
  risk.** The patch restores the expected default while preserving
  CPUID-reported sizes in the focused tests. The main residual
  uncertainty is full-system behavior across hardware configurations
  outside those tests.

### Phase 9 — Synthesis

- **9.1 Record:** The evidence for backporting is the local loss of the
  late default, the author’s explicit dependency explanation, the
  demonstrated 32-to-64 correction, and a clean apply. The limiting
  evidence is the narrow trigger, unknown prevalence, and absence of an
  affected-hardware boot test. The series’ KASAN hang is excluded from
  this candidate’s severity assessment.
- **9.2 Record:**

  | Stable criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | A focused source-level test
  verified the affected branch and controls. Full-kernel boot testing
  remains unverified. |
  | Fixes a real user-affecting bug | PASS | The incorrect value
  persists, feeds slab alignment, and is exposed through
  `/proc/cpuinfo`. |
  | Important issue | PASS | A local stable regression changes the
  hardware-cache alignment input used by the allocator. Severity is
  medium. |
  | Small and contained | PASS | One function and its comment, +3/−4 in
  one file. |
  | No new feature or API | PASS | Reuses the existing internal
  initializer. |
  | Applies to the local tree | PASS | Upstream patch passed `git apply
  --check`. |

- **9.3 Record:** No device-ID, quirk, device-tree, build, or
  documentation exception is needed.
- **9.4 Record:** The technical reason to backport is to restore the
  boot CPU default that this tree’s late identification pass no longer
  supplies.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Read the exact commit with `git show`, matched the supplied
message and trailers, and compared it with the archived submission. |
| 2 | Checked `--numstat`, the complete diff, the helper body, and both
detection branches. Confirmed one executable edit and the precise
condition for the 32-byte fallback. |
| 3 | Ran bounded blame, inspected the fallback and late-reset commits
and their parents, checked release ancestry, and searched file- and
author-scoped history. Confirmed the helper, the series ordering, and
the v7.3.6 regression boundary. |
| 4 | Ran `b4 dig -c`, `-a`, and `-w`. Cross-checked b4’s duplicate-
message warnings against the actual v1–v3 cover letters and replies
using `b4 mbox`. Direct web reads failed and `/tmp` could not hold a
thread file, so the threads were streamed. Stable archive mbox searches
returned the exact-subject and related-fix results above. A broader
archive query was blocked, so an exhaustive absence of discussion is
unverified. |
| 5 | Used source searches and function-body inspection to trace early
boot, late boot, secondary CPU identification, the per-CPU copy,
`/proc/cpuinfo`, and slab alignment. Semcode was unavailable. |
| 6 | Verified the Makefile version, tag, HEAD, prerequisite ancestry,
file history, and both patch-context dry runs. Confirmed the reviewed
source matched HEAD. |
| 7 | Read the x86 `MAINTAINERS` entry and the most recent 20 subsystem
commits. |
| 8 | Compiled the checkout’s actual initializer, `cpu_detect()`, and
`get_cpu_address_sizes()` in a temporary harness with simulated CPUID
inputs. All 16 before/after cases passed across the two architecture
branches, leaf availability, and CLFLUSH settings. The affected case
changed from 32 to 64 after two detection passes. A QEMU model query
independently confirmed that the feature combination can be configured.
No full kernel was booted. |
| 9 | Checked the findings against the checkout’s stable rules. The
recommendation rests on the verified local regression and its
correction. [Stable rules](/home/sasha/linux-
cve/Documentation/process/stable-kernel-rules.rst:10) |

**YES**

 arch/x86/kernel/cpu/common.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/arch/x86/kernel/cpu/common.c b/arch/x86/kernel/cpu/common.c
index a81c1a367f5e9..40303018a7af8 100644
--- a/arch/x86/kernel/cpu/common.c
+++ b/arch/x86/kernel/cpu/common.c
@@ -1813,16 +1813,15 @@ static void init_cpu_info(struct cpuinfo_x86 *c)
  * Do minimum CPU detection early.
  * Fields really needed: vendor, cpuid_level, family, model, mask,
  * cache alignment.
- * The others are not touched to avoid unwanted side effects.
+ * The others are reset to their defaults here and only filled in later,
+ * by identify_cpu().
  *
  * WARNING: this function is only called on the boot CPU.  Don't add code
  * here that is supposed to run on all CPUs.
  */
 static void __init early_identify_cpu(struct cpuinfo_x86 *c)
 {
-	memset(&c->x86_capability, 0, sizeof(c->x86_capability));
-	memset(&c->cpuid, 0, sizeof(c->cpuid));
-	c->extended_cpuid_level = 0;
+	init_cpu_info(c);
 
 	if (!cpuid_feature())
 		identify_cpu_without_cpuid(c);
-- 
2.53.0

