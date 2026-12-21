Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874016;
	b=gU1tCpbQqt2NkW9Tx6xOc6r4lOddD45PsqpLd3ir5Cq5hKtsXw5zGIS+YFnLc1/htSLn
	 agMeefRaU21VOC1N+k4VQVcKZECLxGb0dg47BJZhVcv14rM9g1WNx63grWTIjrwDINv32
	 NT0aNUiO52KG+ISk+4l3V7TXHVp8ggUocw9kXJ+hIXQSAmvZRASyWhb6+Rx/duNlygX7g
	 EcYal94zQbaC5yTsfcsTRjSfnrQ9ZJ66vrdBUGMp9NpXJyL6Iz470d9sWyvkp2DVVumlr
	 sRuyWlwxCN2Hiya2l72LxY/F1h9TcC0FVM6Y1P36rGc9qvZP8fT0hsXBWG1XaECWZyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874016;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UXfoCQ7DyMRYJkWRux0nXSwZGaiMdCicxGuxKaatCWc=;
	b=Xgu8Z9vv7pcPZUupunuittvwcpGyRwVmDuSC5g9/EgN0SgjoS+UvumkChND/cSBNm3+Y
	 Ssxys2YAgft3QJQVlLR5Z0a6p3uonDKMVtP8/1+9nmLgLktVuqhnRmByghdWbLtkaSEGJ
	 2zNJTz1JCLowcfp6jllUXsUOGoiwSxKe68wxRdG8aiiOu0Zkg9x3aJr8L/D+FBZwE/++l
	 FkazkvskNX228+qDJ5DE61GCbnC0Pwu6o0FuaXzVBDgrP3mxxuHABB76KMv6JHs3KeSY1
	 Cs7cOf6XupM5gU5d7CuYlDfO710wUmCiUZfNksHnYLbq4sQndyCmGKyTFXfooOjn89A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkDOfh8k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3994E6075AD2;
	Mon, 21 Dec 2026 17:26:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MkDOfh8k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C5E71F000E8;
	Mon, 21 Dec 2026 17:26:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874016;
	bh=UXfoCQ7DyMRYJkWRux0nXSwZGaiMdCicxGuxKaatCWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MkDOfh8knlx1KDkXyJf/2D1lQjRqCvBxV4sYKZ154uGKh3HO0T9MzjXHUR7ZGXe6A
	 DTDszvjuFZfccztFsXK3vl0BT27TRBO8yO1skM1i7WN9r0fw4WaXA58oB9biizpBpO
	 a6dghlMqJEb3RemMCPuGu2JcmMNh/7FaCA5cArNnNT8ziGTgldQMVdhn/ODv0o7Bn3
	 yLD4EqvHr6nFYUI+lQ0iJmHhTjhxdiv8ZvbqKh68yW9ShOqdPhM5Wcdk79orxGdb2Q
	 broJlf+YeJ60Hxgn+5KygHdNJOmexIKN5AUkQbQBQswgrjYVLpSy4Ha1GoFe9loZ53
	 MQMexBxqRqEog==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	rafael@kernel.org,
	daniel.lezcano@linaro.org,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] thermal: intel: intel_tcc_cooling: Add rugged Panther Lake support
Date: Mon, 21 Dec 2026 11:55:48 -0500
Message-ID: <20261221171316.1184659-433-sashal@kernel.org>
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

From: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>

[ Upstream commit efa25d2a661e111d8dbaa924e39fdd7c4da8b581 ]

Add TCC cooling support to rugged Panther Lake.

Signed-off-by: Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Link: https://patch.msgid.link/20260819174122.1184364-1-sathyanarayanan.kuppuswamy@linux.intel.com
Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

This is a one-line CPU match for an existing driver. On this 7.3.6 tree
the rugged Panther Lake model is already defined, and the TCC cooling
table simply does not list it yet.

## Phase 1: Commit message forensics

**Step 1.1:** Record: [thermal: intel: intel_tcc_cooling] [Add] [TCC
cooling support for rugged Panther Lake (CPU model
`INTEL_PANTHERLAKE_R`)].

**Step 1.2:** Tags present:
- `Signed-off-by: Srinivas Pandruvada
  <srinivas.pandruvada@linux.intel.com>` (author)
- `Link: https://patch.msgid.link/20260819174122.1184364-1-
  sathyanarayanan.kuppuswamy@linux.intel.com`
- `Signed-off-by: Rafael J. Wysocki <rafael.j.wysocki@intel.com>`
  (thermal maintainer, applied the patch)
- No `Fixes:`, `Reported-by:`, `Tested-by:`, `Reviewed-by:`, `Acked-
  by:`, or `Cc: stable`. Absence of `Fixes:` and `Cc: stable` is
  expected for this review.

The mailing-list copy is `[PATCH v1]` from Kuppuswamy Sathyanarayanan,
with `From: Srinivas Pandruvada`. Single patch, not `N/M`.

**Step 1.3:** Record: The body only says the driver should support
rugged Panther Lake. No crash, oops, or reproducer. The user-visible gap
is that `intel_tcc_cooling` returns `-ENODEV` on that CPU, so the "TCC
Offset" cooling device is never registered. No version range is stated.

**Step 1.4:** Record: This is hardware enablement of an existing driver,
the CPU-model equivalent of a device ID, rather than a hidden leak or
race fix.

## Phase 2: Diff analysis

**Step 2.1:** Record: `drivers/thermal/intel/intel_tcc_cooling.c`, +1
line. Function touched: the `tcc_ids[]` table only (init uses it via
`x86_match_cpu()`). Scope: single-file, one-line.

**Step 2.2:** Record: Before, `tcc_ids[]` lists `INTEL_PANTHERLAKE_L`
and not `INTEL_PANTHERLAKE_R`. After, rugged Panther Lake (`IFM(6,
0xE5)`) matches the same `NULL` driver data as every other model. Init
still requires `MSR_PLATFORM_INFO` bit `TCC_PROGRAMMABLE` and an
unlocked `MSR_IA32_TEMPERATURE_TARGET` before
`thermal_cooling_device_register("TCC Offset", ...)`. Other CPU models
are unchanged.

**Step 2.3:** Record: [Hardware ID enablement] The match table is the
only gate. `intel_tcc_get_offset_mask()` is model-specific inside
`intel_tcc.c`, and Panther Lake L, Arrow Lake, Wildcat Lake, and Nova
Lake are already on this cooling list while absent from
`intel_tcc_cpu_ids`. They use the library default (`tcc_offset = 0x7f`).
Rugged Panther Lake is the same Cougar Cove / Darkmont comment as
Panther Lake L, so it follows that existing path.

**Step 2.4:** Record: Obviously correct and minimal. Regression risk is
limited to model `0xE5`, and only when the offset is programmable and
unlocked. No API, lock, or structure change.

## Phase 3: Git history

**Step 3.1:** Record: `tcc_ids[]` has existed since `2eb87d75f980b`
(2021, driver introduction). `INTEL_PANTHERLAKE_L` was added by
`169934ba2b73f` (2025-12-23). `INTEL_PANTHERLAKE_R` was added to
`arch/x86/include/asm/intel-family.h` by `dedcf8e104414` (2026-05-21,
Tony Luck): "Derivative of Panther Lake with P-cores and low power
E-cores intended for use in harsh environments." That commit is an
ancestor of HEAD.

**Step 3.2:** No `Fixes:` tag. The missing entry dates from the CPU
model commit, which did not update this driver.

**Step 3.3:** Recent history of this file is the same kind of one-line
model additions: Arrow Lake (`f2f2ebd675c55`, 2026-06-08), then Panther
Lake L / Wildcat Lake / Nova Lake (`169934ba2b73f`). This patch is
standalone.

**Step 3.4:** Srinivas Pandruvada wrote those earlier model-list updates
and is the Intel thermal contributor who owns this table. Rafael J.
Wysocki applied this one.

**Step 3.5:** Record: The only dependency is `INTEL_PANTHERLAKE_R` and
`X86_MATCH_VFM()`, both present. The local blob of `intel_tcc_cooling.c`
is `52ea4f7fc9f91`, the exact preimage in the patch index. It applies
unchanged.

## Phase 4: Mailing list

**Step 4.1:** Lore: https://lore.kernel.org/linux-
pm/20260819174122.1184364-1-sathyanarayanan.kuppuswamy@linux.intel.com/
(2026-08-19). Only revision is v1. Rafael replied on 2026-09-04
(https://lore.kernel.org/linux-pm/CAJZ5v0gdO41izSghgyCY_-kfMPWz0MyZxzA-
Y_F8DMypBc26qQ@mail.gmail.com/): "Applied as 7.4 material, thanks!" No
NAK, no requested changes, no `Cc: stable` in review. "7.4 material"
means it missed the 7.3 merge window (`v7.3-rc1` was 2026-09-01; 7.3
final is 2026-10-18) and was queued for the next release. That is the
normal path for a late device-ID patch.

**Step 4.2:** To: Daniel Lezcano, Rafael J. Wysocki. Cc: Lukasz Luba,
Srinivas Pandruvada, Zhang Rui, `linux-pm`, `linux-kernel`. The thermal
maintainer applied it.

**Step 4.3:** No bug report, syzbot, or `Reported-by`.

**Step 4.4:** Not a multi-patch series.

**Step 4.5:** `lore.kernel.org/stable/?q=tcc_cooling+rugged` returned no
hits.

## Phase 5: Call paths

**Step 5.1:** Modified symbol: `tcc_ids[]`. Behavior change is in
`tcc_cooling_init()`.

**Step 5.2:** `tcc_cooling_init()` is `module_init` only. No other
callers. It runs when `CONFIG_INTEL_TCC_COOLING` (`tristate`, `depends
on X86`, `select INTEL_TCC`) is built in or modprobed.

**Step 5.3:** Callees: `x86_match_cpu()`, `rdmsrq_safe()` on
`MSR_PLATFORM_INFO` and `MSR_IA32_TEMPERATURE_TARGET`, then
`thermal_cooling_device_register()`. Later get/set use
`intel_tcc_get_offset_mask()`, `intel_tcc_get_offset(-1)`,
`intel_tcc_set_offset(-1, state)`.

**Step 5.4:** Reachable on boot or module load on a matching CPU.
Unprivileged users do not call this directly; a thermal zone policy can
later set the cooling state. On rugged Panther Lake today the match
fails and init returns `-ENODEV`, so that cooling device does not exist.
Hardware TCC at Tjmax still exists; what is missing is the OS-
programmable offset.

**Step 5.5:** `INTEL_PANTHERLAKE_R` appears only in `intel-family.h` in
this tree. Sibling models in this same table were enabled the same way,
with `driver_data` NULL and the default TCC offset mask.

## Phase 6: This tree

**Step 6.1:** `git describe HEAD` is `v7.3.6` (`VERSION = 7`,
`PATCHLEVEL = 3`, `SUBLEVEL = 6`, 2026-11-23). The driver, the match
table, and `#define INTEL_PANTHERLAKE_R IFM(6, 0xE5)` are all present.
The rugged ID is not in `tcc_ids[]`.

**Step 6.2:** Clean apply. Context lines around `INTEL_PANTHERLAKE_L`
match the patch.

**Step 6.3:** No other commit on this file adds rugged Panther Lake.
`git log --grep` was not needed; the file history and a tree-wide search
show the ID is unused outside the family header.

## Phase 7: Subsystem

**Step 7.1:** Record: Intel thermal cooling driver. Criticality:
IMPORTANT for users of that platform, peripheral for everyone else.

**Step 7.2:** The file is still actively extended with new CPU models
(Arrow Lake in June 2026, Panther Lake L in December 2025). The
subsystem is mature; this is the usual model-list update.

## Phase 8: Impact and risk

**Step 8.1:** Platform-specific and config-specific: rugged Panther Lake
with `CONFIG_INTEL_TCC_COOLING`.

**Step 8.2:** Trigger is boot or module load on model `0xE5`. Every such
machine misses the cooling device. Not an unprivileged crash primitive.

**Step 8.3:** Failure mode is a missing thermal cooling device, so the
OS cannot lower the TCC activation temperature through this driver.
Severity: MEDIUM for that hardware (thermal policy gap on a harsh-
environment SKU). Hardware still throttles at Tjmax.

**Step 8.4:** Benefit is real for those systems and matches the device-
ID exception. Risk is very low: one line, no effect on other models,
same MSR checks as every existing entry.

## Phase 9: Synthesis

For backporting: the driver and the CPU macro are already in 7.3.6; the
change is the standard one-line model ID; the thermal maintainer applied
it unchanged; it cannot affect other CPUs.

Against: it does not fix a crash, leak, or corruption, and nobody
nominated it for stable. Rafael queued it for 7.4 because the 7.3 window
had closed, which does not argue against a later stable pickup.

Stable rules:
1. Obviously correct and tested? **PASS** — one table entry, applied by
   the maintainer; runtime still gated by the programmable and lock
   bits.
2. Fixes a real bug that affects users? **PASS** — rugged Panther Lake
   does not get the existing TCC Offset cooling device.
3. Important issue? **PASS** under the device-ID exception (thermal
   control on that SKU). It is not a crash or security fix.
4. Small and contained? **PASS** — 1 line, 1 file.
5. No new features or APIs? **PASS** — existing driver, existing macro,
   no new userspace API.
6. Applies to this tree? **PASS** — preimage blob matches, macro exists.

Exception category: new CPU model ID on an existing driver.

## Verification

- [Phase 1] Parsed subject and tags from the given commit; only
  Pandruvada and Wysocki sign-offs and the msgid link.
- [Phase 1] Lore raw patch confirms `[PATCH v1]`, author Srinivas
  Pandruvada, sent by Kuppuswamy, +1 line.
- [Phase 2] Read `drivers/thermal/intel/intel_tcc_cooling.c`:
  `tcc_ids[]` has `INTEL_PANTHERLAKE_L` and not `_R`; init returns
  `-ENODEV` on no match, then checks `TCC_PROGRAMMABLE` and
  `TCC_LOCKED`.
- [Phase 2] Read `intel_tcc.c`: default mask `tcc_offset = 0x7f` for
  CPUs not in `intel_tcc_cpu_ids`; Panther Lake L is already in that
  situation.
- [Phase 3] `git blame` on the table; `git show 169934ba2b73f` and
  `f2f2ebd675c55` are the same class of model additions.
- [Phase 3] `git merge-base --is-ancestor dedcf8e104414 HEAD` succeeded.
  `INTEL_PANTHERLAKE_R` is `IFM(6, 0xE5)`.
- [Phase 3] `git rev-parse
  HEAD:drivers/thermal/intel/intel_tcc_cooling.c` is
  `52ea4f7fc9f9174abebcf93b3184422188e0e222`, the patch preimage.
- [Phase 4] Fetched the linux-pm message and Rafael's reply: "Applied as
  7.4 material, thanks!" No v2, no NAK.
- [Phase 4] Stable-list search `tcc_cooling rugged` had no messages.
- [Phase 5] `module_init(tcc_cooling_init)`; Kconfig `INTEL_TCC_COOLING`
  depends on `X86` and selects `INTEL_TCC`. Tree-wide search shows
  `INTEL_PANTHERLAKE_R` only in `intel-family.h`.
- [Phase 6] `git describe HEAD` is `v7.3.6`; Makefile `7.3.6`; Linux 7.3
  tagged 2026-10-18; this ID is missing from the cooling table.
- [Phase 8] Failure mode taken from `tcc_cooling_init()`: no cooling
  device on an unmatched CPU. No crash path in the diff.
- UNVERIFIED: No hardware test log in the thread. Behavior on real
  rugged Panther Lake silicon is not independently confirmed here; the
  patch relies on the same checks used for Panther Lake L.

Rugged Panther Lake is already a known model in 7.3.6, and this patch
only lets the existing TCC cooling driver attach to it. That is the
usual stable device-ID backport: tiny, contained, and a no-op on every
other CPU.

**YES**

 drivers/thermal/intel/intel_tcc_cooling.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/thermal/intel/intel_tcc_cooling.c b/drivers/thermal/intel/intel_tcc_cooling.c
index 52ea4f7fc9f91..75f6fbec25302 100644
--- a/drivers/thermal/intel/intel_tcc_cooling.c
+++ b/drivers/thermal/intel/intel_tcc_cooling.c
@@ -69,6 +69,7 @@ static const struct x86_cpu_id tcc_ids[] __initconst = {
 	X86_MATCH_VFM(INTEL_ARROWLAKE_U, NULL),
 	X86_MATCH_VFM(INTEL_ARROWLAKE_H, NULL),
 	X86_MATCH_VFM(INTEL_PANTHERLAKE_L, NULL),
+	X86_MATCH_VFM(INTEL_PANTHERLAKE_R, NULL),
 	X86_MATCH_VFM(INTEL_WILDCATLAKE_L, NULL),
 	X86_MATCH_VFM(INTEL_NOVALAKE, NULL),
 	X86_MATCH_VFM(INTEL_NOVALAKE_L, NULL),
-- 
2.53.0

