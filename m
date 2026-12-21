Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873556;
	b=3TUvyLDZhuiizpoUCaXwin7tygng1VG17lOEGUcu/xhQR0w0OY3d3aBZlGQgJOwbHXYn
	 JPr4u/drUsWqLNsh1LNUyLKuJd5l+6sKWtAh5v5gctxaSk9ZlDvg1nWN+fGyCEzxk7fe+
	 kB8Aql/UsNVPRDgiEspg/zmLmGDmopIHfdKKAkdxWmuVMaHqlzdy1lVoPGcURyTp3YPDa
	 zvUV5N3JJKCm3s2kG6aZJpL7YuxIdf1rXTitSIMMxQcjeAX5DZ+PnEV+lUBwWkIGs+aee
	 TzxwwW25AoaChq8J8Eqrcy4X6a5CDPg0ySYHB9JjBPSjfD71rTZpI9XH2DllyPVZ4Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873556;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=AG4eyZMwrfdvTuMJ/LsbGBHS4mtzocqMFf6dSjpvYOg=;
	b=zBdylMn3+qEi5t6BogHcRU54jKhXf/Xt09j3A5lX85iLFgMzzRk6EbZpMOm+htc2jAKn
	 8S59OB0gJ4DZL0aMHAXX9JeXZJUI1TuvtV1TJvXxYt9tgW3pqLPWtk9jETIKtzlDaFFdp
	 yKSftfDGZAAX4CgHevItd8hQy/1iG1RG2QNvezjd5eCX2FIp+tVFOuW55yUIwRJuu5I//
	 I+8BSk/jTunj6D81wV1UA5UsvpbnVdvzHBy9W4mb/y8zGCDzKa6K7g2RQvgjIUBHnM+0w
	 WFQtOPdKa94Dk9frxefkcE3IElBCR705TjfXKzFn4F7+tRq27lkyL0lNTpBlaH2YlkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqipL3cl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 211C06090868;
	Mon, 21 Dec 2026 17:19:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GqipL3cl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C45451F00ACA;
	Mon, 21 Dec 2026 17:19:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873555;
	bh=AG4eyZMwrfdvTuMJ/LsbGBHS4mtzocqMFf6dSjpvYOg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GqipL3clMQpL/IDZ2W/oJPQ0ZCxtqSXtgfFir4VuepxddpGekXH5pf1nqwJfuFFdJ
	 vMObphD/Jxk0YeajL57Ez5WloE11ibOhFC/f5hl8KYXLBFhOUFlsYHsS9IxUFsCJNN
	 zyL9hXL8Kl/H7b5TsJnrh+dL+NIv8yh+wa0RhJggD5qrS24jZ3f68GNuc7UqpqrpVe
	 RR+uob+Ry8NdE+pMeAvucLE5UcHRAjri/8Q6pKb61/zzBhC7LVKWN21cKuieS+0uZn
	 sjTRj849uuRs6PYRaGhocINtL2kK1ywrNO/xxOrtVFj55599pg78wKTV7B9KQuavDK
	 g2ZwZTMrL3S2Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: "Jose Fernandez (Anthropic)" <jose.fernandez@linux.dev>,
	Ben Cressey <ben@cressey.dev>,
	"Florent Revest (Anthropic)" <florent.revest@linux.dev>,
	Steven Rostedt <rostedt@goodmis.org>,
	Sasha Levin <sashal@kernel.org>,
	mhiramat@kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.6] ftrace: Let ftrace_call_adjust() reject a patch site
Date: Mon, 21 Dec 2026 11:51:48 -0500
Message-ID: <20261221171316.1184659-193-sashal@kernel.org>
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

From: "Jose Fernandez (Anthropic)" <jose.fernandez@linux.dev>

[ Upstream commit c738829502be3f71500b9e70e04f8eee49734d95 ]

When ftrace_call_adjust() returns 0 for a patch site,
ftrace_process_locs() does not skip the site. The NULL test runs before
the adjustment since commit 6eeca746fa5f ("ftrace: Test mcount_loc
addr before calling ftrace_call_addr()"), so the 0 is stored as the
record's ip and ftrace_init_nop() later hits the BUG_ON() in arm64's
patch_map(). Test the adjusted address too and count the site as
skipped.

Link: https://patch.msgid.link/20260924-b4-arm64-callops-kcfi-v2-2-587865b6d991@linux.dev
Reviewed-by: Ben Cressey <ben@cressey.dev>
Reviewed-by: Florent Revest (Anthropic) <florent.revest@linux.dev>
Assisted-by: LLM
Signed-off-by: Jose Fernandez (Anthropic) <jose.fernandez@linux.dev>
Signed-off-by: Steven Rostedt <rostedt@goodmis.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The answer is YES for 7.3.6. The patch fixes a boot or module-load crash
on arm64 that has been possible since v6.15. The fix is five lines and
applies cleanly. Upstream patch 1/9 of the same series (6703ab347f4b7,
"ftrace: Do not leak a module's empty page group") should go in with it.

## Phase 1: Commit message

- **1.1 Subject:** `ftrace:`, verb "Let … reject". It fixes a broken
  contract: an architecture's `ftrace_call_adjust()` may return 0 to
  reject a patch site, and the core code no longer honours that.
- **1.2 Tags:** Link to the v2 2/9 posting; Reviewed-by Ben Cressey and
  Florent Revest; Assisted-by: LLM; signed off by the author (Jose
  Fernandez) and by Steven Rostedt, the ftrace maintainer. There is no
  Fixes:, Reported-by: or Cc: stable tag, but the body names
  6eeca746fa5f as the commit that caused it.
- **1.3 Body:** Since 6eeca746fa5f, the NULL test runs on the raw
  mcount_loc address, before `ftrace_call_adjust()`. A 0 returned by the
  arch is therefore stored as `rec->ip`. `ftrace_init_nop()` then hits
  the `BUG_ON()` in arm64's `patch_map()`.
- **1.4 Hidden fix?** Yes. Upstream it is prep for patch 5 of the
  kCFI/CALL_OPS series, but it also repairs a regression that already
  exists in this tree.

## Phase 2: Diff

- **2.1:** One file, `kernel/trace/ftrace.c`, +5 lines in
  `ftrace_process_locs()`.
- **2.2:** Before, a 0 from `ftrace_call_adjust()` was stored as a
  record. After, it increments `skipped` and the loop continues. This is
  the same handling as the NULL check and the kernel-text check just
  above it.
- **2.3:** Logic error leading to a crash. A rejected patch site becomes
  a record at ip 0. `ftrace_rec_set_ops()` then writes a literal at
  `ALIGN_DOWN(0 - 12, 8)`, and `patch_map()` reaches `BUG_ON(!page)`.
- **2.4:** Obviously correct. `skipped++` keeps the `pg_unuse` page
  accounting consistent. On architectures that never return 0 nothing
  changes: x86, s390 and others return the address as is, and parisc and
  riscv add an offset to an address already checked to be non-zero.

## Phase 3: Git history

- **3.1:** `git blame` shows the `addr = ftrace_call_adjust(addr)` line
  came from 6eeca746fa5f, which is in v6.15-rc1 and in this tree.
  arm64's `return 0` for a misaligned site came from baaf553d3bc3
  (v6.3-rc1). Before v6.15 that 0 was caught by the post-adjust NULL
  test; since v6.15 it reaches the record table.
- **3.2:** No Fixes: tag, but 6eeca746fa5f is confirmed in this tree
  (`merge-base --is-ancestor`).
- **3.3:** Upstream c738829502be3 is patch 2/9; patch 1/9 is
  6703ab347f4b7. Patch 1 frees a module's page group when every site is
  skipped, which this patch makes possible. Patch 1 is not in this tree.
  Patches 3-9 are the new feature (kCFI plus CALL_OPS) and are not
  needed here.
- **3.4:** The author has other arm64 ftrace commits (9315e22b0c0a5,
  123b4fc0f8576). Steven Rostedt, the maintainer, applied this one.
- **3.5:** The patch applies on its own (`git apply --check` passes at
  offset -5). The trailing context from patch 1 is not required.

## Phase 4: Mailing list

- **4.1:** `b4 dig -a` found RFC v1 1/8 (2026-09-04) and v2 2/9
  (2026-09-24); the applied version is v2. On v1, Rostedt asked for a
  comment and remarked he "didn't even realize some architectures do
  that". The author replied: "Today arm64 returns 0 only for a mis-
  aligned patch site". On v1, an AI review bot (sashiko-bot) flagged
  that a module with every site rejected would leak its page group. That
  finding led to patch 1 in v2. There were no NAKs.
- **4.2:** Steven Rostedt applied it via his ftrace for-next (posted
  2026-10-19). It is in v7.4-rc1.
- **4.3:** Real-world trigger evidence: in Feb 2024, Petr Pavlu (SUSE)
  reported "Misaligned patch-site" warnings on arm64 with CALL_OPS and
  GCC older than 14, despite the in-kernel workarounds. In Feb 2023,
  Florian Fainelli hit the same warning in
  `bcm2836_arm_irqchip_handle_irq`, which led Mark Rutland to forbid
  CALL_OPS with `CC_OPTIMIZE_FOR_SIZE`. Back then those sites were
  skipped with a warning; in this tree they would end in the BUG_ON.
- **4.4:** Of the series, only patch 1 (6703ab347f4b7) is relevant here.
- **4.5:** Searching the stable list turned up nothing, and lore has no
  independent BUG report since v6.15.

## Phase 5: Code semantics

- **Call path:** `ftrace_init()` → `ftrace_process_locs()` at boot, and
  `ftrace_module_init()` at every module load. Both then go through
  `ftrace_update_code()` → `ftrace_nop_initialize()` → arm64
  `ftrace_init_nop()` → `ftrace_rec_set_nop_ops()` →
  `aarch64_insn_write_literal_u64()` → `patch_map()`.
  `ftrace_update_code()` has no ip==0 check.
- **Returners of 0 in this tree:**
  - arm64: a misaligned site under `DYNAMIC_FTRACE_WITH_CALL_OPS`. Its
    "unexpected insn" BTI branch only warns.
  - powerpc: exit-text addresses. For vmlinux these are already filtered
    by the `is_kernel_text`/`is_kernel_inittext` check (`_einittext`
    comes before `__exittext_begin`), so in practice arm64 is the one
    affected.

## Phase 6: This tree

- **6.1:** The tree is v7.3.6. The buggy ordering from 6eeca746fa5f is
  present, and so is arm64's `return 0`.
- **6.2:** Applies cleanly, as does 6703ab347f4b7.
- **6.3:** No equivalent fix is present.

## Phase 7: Subsystem

Core tracing (`kernel/trace`). The symptom only appears on arm64
configurations where `HAVE_DYNAMIC_FTRACE_WITH_CALL_OPS` is selected
(not CFI, and either clang or not optimised for size), which includes
common distro configs.

## Phase 8: Impact and risk

- **Who:** arm64 kernels with CALL_OPS where any function's patch site
  is misaligned. Known case: GCC older than 14, where
  `CC_HAS_SANE_FUNCTION_ALIGNMENT` is not set.
- **Trigger:** boot or module load. A toolchain or alignment problem is
  needed; an unprivileged user cannot trigger it.
- **Severity:** what used to be a rate-limited warning becomes a `BUG()`
  at boot or module load. HIGH, though the trigger is uncommon.
- **Risk:** very low. Five lines that mirror the two neighbouring skip
  checks. The one side effect is the all-sites-rejected module page-
  group case, which patch 1 covers. Without patch 1, that extreme case
  moves from a BUG to a leak and an out-of-bounds read in
  `ftrace_free_mem()`, still better than now.

## Phase 9: Decision

**For:**
- It restores the pre-v6.15 behaviour, turning a BUG_ON at boot or
  module load back into a skipped site.
- It is tiny, obviously correct and applied by the maintainer.
- The trigger condition has been observed in real configurations (2023
  and 2024 reports).
- The regression's origin (6eeca746fa5f) is in this tree.

**Against:**
- Upstream wrote it as prep for a feature.
- No crash report since v6.15.
- 6703ab347f4b7 should go with it.

**Stable rules:**

| Rule | Result |
|---|---|
| Correct | PASS |
| Real bug | PASS |
| Important (crash) | PASS |
| Small | PASS |
| No new feature | PASS |
| Applies | PASS |

No exception category applies.

## Verification

- [Phase 1] Read the upstream commit c738829502be3: +5 lines, Steven
  Rostedt's SoB, in v7.4-rc1.
- [Phase 2] Read `ftrace_process_locs()` in the local tree: the NULL
  test comes before `ftrace_call_adjust()` (line 7704) and nothing
  checks the result.
- [Phase 3] `git show 6eeca746fa5f`: it moved `ftrace_call_adjust()`
  after the NULL check; v6.15-rc1; in this tree.
- [Phase 3] `git blame` on `arch/arm64/kernel/ftrace.c`: the misaligned
  `return 0` came from baaf553d3bc3 (v6.3-rc1).
- [Phase 3] 6703ab347f4b7 (patch 1/9) is not in this tree and applies
  cleanly.
- [Phase 4] `b4 dig -a`: RFC v1 then v2; the applied version is the
  latest. Read the v1 replies from Rostedt, the author and sashiko-bot,
  and the v2 cover letter ("Patch 2 … which patch 5 relies on").
- [Phase 4] Searched lore for "Misaligned patch-site": the Fainelli
  report (2023) and Petr Pavlu's statement (2024) about GCC older than
  14.
- [Phase 4] Searched lore for `patch_map` + `ftrace_process_locs` since
  2025-03: only this patch. The stable-list search found nothing.
- [Phase 5] Traced `ftrace_init_nop` → `ftrace_rec_set_ops`
  (`ALIGN_DOWN(ip - 12, 8)`) → `patch_map` `BUG_ON(!page)`.
  `ftrace_update_code()` has no ip check.
- [Phase 5] Read powerpc `ftrace_call_adjust` and its vmlinux.lds
  layout: exit text is filtered earlier for vmlinux.
- [Phase 6] `git describe`: v7.3.6. `git apply --check` succeeds for
  both patches.
- UNVERIFIED: I did not boot-test a misaligned site. The BUG_ON outcome
  comes from the author's statement plus the code trace (that
  `vmalloc_to_page()` returns NULL for that address was not checked).

**YES**

 kernel/trace/ftrace.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/trace/ftrace.c b/kernel/trace/ftrace.c
index 59c9f8b95ce1e..afd8ef6773f93 100644
--- a/kernel/trace/ftrace.c
+++ b/kernel/trace/ftrace.c
@@ -7710,6 +7710,11 @@ static int ftrace_process_locs(struct module *mod,
 		}
 
 		addr = ftrace_call_adjust(addr);
+		/* The architecture may return 0 to reject a patch site */
+		if (!addr) {
+			skipped++;
+			continue;
+		}
 
 		end_offset = (pg->index+1) * sizeof(pg->records[0]);
 		if (end_offset > PAGE_SIZE << pg->order) {
-- 
2.53.0

