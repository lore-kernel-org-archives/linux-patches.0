Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874412;
	b=gOjoUQeAxxnIAoEvf00asDEYwBSeiw21am4HVn9PZpUnGEc0MnEknQHEQHrVXMpAVVjw
	 hWioyQxARjAff9+cUjpaVoO8WQN+b4BMni9Sl2R4J9N7qPvPNbNMCRWPy2T3QGoXdvzGk
	 pIublE1LdyHo05WYWDLSDSChP3q0dMBBmUyHSZi2xhagXDRkeKs+VhWT1JsCbwn7X5Whk
	 hb2lycbadu6saIUUSUXiQFF+xOmHb1mU8tH2y5OHCcv79xzt905aYg2VV5tG4NpieeiT0
	 yccSkK5fOcspl+qIkLoBeQD1gtCqqj8jq3djgFu9gDGBz9CLBF4oDgHlxQ6oQhEnrjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874412;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=TMbi3CE0L/lchZYGlcmVprsuR3KcRfmJXqbrhJRuAGA=;
	b=DanL9qFmVjFTQSclEs0+rFIeCx68ZpydE/K/q5Y015bfmjaIT/Mi/ty3ljhp+AD5l0c2
	 BOETu0cAZhYG7XBei3VF6sBYB9vUjcmcqAaukMQZOILrbLyWrvxwyxmU8QeyGr00GnHgY
	 Fjyvj0Id19DUX9vo8BnFD7GQlbJCqaPY8g1RNwy1wsCRhHVZicX+OE1QgZjkZBKvvwSoq
	 Wim0LIQw2rK6SraOJ2zTGtVLuWbYKn53mc29YpkKInNUwW8j0e6D0TUNgePEHfJI9CqHv
	 hVTADUW7CKN+sjDiJCGgSZt59SNchKq94qlaRJhGqdXP9kZcpLxhNzzISrx4tZuY2pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2gGkq5y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69A5361142F4;
	Mon, 21 Dec 2026 17:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2gGkq5y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9B211F000DD;
	Mon, 21 Dec 2026 17:33:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874412;
	bh=TMbi3CE0L/lchZYGlcmVprsuR3KcRfmJXqbrhJRuAGA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i2gGkq5yhN2Dy51mAHzf7Mx09abzRmwL9ooaivzn2Iw7sdZvF27EzEbh8kun5XUc3
	 lNNGV6hCNzsN3xRnGU2ldxar1XyJsY2HfV06YDifiZlmFJ8L0uk7NtRlp7WuxMAuTb
	 8dnZApJqAho7HU0iWaF9KffXSfFuarO5ZC8IzMW7gBNFpsLeipnWMWNh7UwK6sx6mX
	 CPFRY6F50voHKGasG7m3Qx3AsydBKlHI+LzKYRYzPNblauVmJoLHJM2P4jvMH5EusV
	 VRNiROWDMJ51yx9eMw7ilGAz41dQGRFqb2kb4EP62smYP5y6luqRMVB52or2eMH4d+
	 hgYYHpymZqUVg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Lijo Lazar <lijo.lazar@amd.com>,
	Asad Kamal <asad.kamal@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Sasha Levin <sashal@kernel.org>,
	evan.quan@amd.com,
	christian.koenig@amd.com,
	Xinhui.Pan@amd.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	amd-gfx@lists.freedesktop.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] drm/amd/pm: Fix metrics formatting in SMUv15.0.8
Date: Mon, 21 Dec 2026 11:59:22 -0500
Message-ID: <20261221171316.1184659-647-sashal@kernel.org>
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

From: Lijo Lazar <lijo.lazar@amd.com>

[ Upstream commit b7d7649f7d99a0c3a938e960c6c38b54efa02a99 ]

Use the right formatting for some fields which are encoded in Q10
format.

Signed-off-by: Lijo Lazar <lijo.lazar@amd.com>
Reviewed-by: Asad Kamal <asad.kamal@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend **YES** for 7.3.y (v7.3.6). The fix is three lines, applies
cleanly, and corrects two monitoring values that the local tree reports
to userspace 1024 times too large.

## Phase 1: Commit message

- **1.1 Subject:** `drm/amd/pm` (SMU 15.0.8 power management), verb
  "Fix". It claims to scale firmware metric fields that come in Q10
  fixed point.
- **1.2 Tags:** Author Lijo Lazar (AMD, a main SMU/PM developer).
  Reviewed-by Asad Kamal (AMD). Signed-off-by Alex Deucher (amdgpu
  maintainer). There is no Fixes:, Reported-by:, Tested-by:, Link: or
  Cc: stable.
- **1.3 Body:** "Use the right formatting for some fields which are
  encoded in Q10 format." Firmware sends these fields as value×1024, and
  the driver passed them through without converting. Userspace therefore
  sees inflated numbers. No crash, trace or version is mentioned.
- **1.4 Hidden fix?** No. It is plainly a bug fix for wrong data
  reported to userspace.

## Phase 2: Diff analysis

- **2.1 Scope:** one file, `smu_v15_0_8_ppt.c`, +3/−2, all in
  `smu_v15_0_8_get_gpu_metrics()`. It is a surgical single-function fix.
- **2.2 Hunks:**
  - **Hunk 1:** `energy_accumulator = metrics->SocketEnergyAcc` becomes
    `SMUQ10_ROUND(metrics->SocketEnergyAcc)`. Before, the raw Q10 value
    went out, 1024× too big for the documented 15.259 µJ unit. After, it
    is in the correct unit.
  - **Hunk 2:** `xgmi_link_speed = metrics->XgmiBitrate` becomes
    `SMUQ10_ROUND(metrics->XgmiBitrate)`. Before, the raw Q10 value was
    stored in a U16 field (`smu_v15_0_8_ppt.h:120`), so it was 1024× too
    large, and any bitrate ≥ 64 wraps the U16. After, the speed is
    correct.
- **2.3 Category:** logic/unit error in data reported to userspace.
- **2.4 Quality:** obviously correct in context. Every other runtime
  metrics field in the same function already goes through
  `SMUQ10_ROUND`: temperatures, power, activity, clocks, xgmi read/write
  accumulators, gfx busy. `SMUQ10_ROUND` is a shift-and-round macro
  (`smu_v15_0_8_ppt.c:55-57`), so it is safe on the u64
  `SocketEnergyAcc`. Regression risk is close to zero: only the scale of
  two exported numbers changes.

## Phase 3: Git history

- **3.1 Blame:** both lines come from 0a66ca3b351f1 ("drm/amd/pm: add
  get_gpu_metrics support for 15.0.8", Yang Wang), which `git describe
  --contains` places at `amd-drm-next-7.1-2026-03-25`. The bug has
  existed since the function was first written.
- **3.2 Fixes: tag:** none, so there was nothing to follow.
- **3.3 File history:** in this tree, 4ecf76a3fecf5 ("Align PPTable fill
  with non-Q10 static metrics") shows firmware moved *static* metrics to
  raw values. Runtime metrics stayed Q10, which matches this fix.
  Upstream from v7.3 to origin/master, the only later commits to the
  file are a PMFW header update, NPM metrics, node unload and a
  kmalloc_obj refresh. None of them touch these lines or depend on this
  fix. The fix is standalone.
- **3.4 Author:** Lijo Lazar is a core AMD PM developer with many
  commits in `swsmu/`.
- **3.5 Dependencies:** none. It uses only the existing `SMUQ10_ROUND`
  and existing fields.

## Phase 4: Mailing list

- **4.1** `b4 dig` found a single v1 posting:
  https://patch.msgid.link/20260924051736.2567772-1-lijo.lazar@amd.com.
  The saved thread holds one message with no replies, no NAK and no
  stable discussion. The committed version is the posted v1.
- **4.2** The Reviewed-by from Asad Kamal is carried in the posted
  patch. It went through Alex Deucher's amdgpu tree.
- **4.3** No bug report or Link: to follow.
- **4.4** It is a standalone patch, not part of a series.
- **4.5** A lore search (`lei`) by exact subject found only the drm
  7.4-rc1 pull mails, so no stable-specific discussion.

## Phase 5: Code semantics

- **5.1** Only `smu_v15_0_8_get_gpu_metrics()` is modified.
- **5.2 Callers:** `.get_gpu_metrics` (`smu_v15_0_8_ppt.c:2366`) →
  `smu_sys_get_gpu_metrics()` (`amdgpu_smu.c:3788`) →
  `amdgpu_dpm_get_gpu_metrics()` → `amdgpu_get_gpu_metrics()`
  (`amdgpu_pm.c:1777`). That is the `gpu_metrics` sysfs attribute,
  `ATTR_FLAG_BASIC|ATTR_FLAG_ONEVF`.
- **5.3 Callees:** pure field assignments plus the macro.
- **5.4 Reachability:** any read of
  `/sys/class/drm/cardN/device/gpu_metrics` on SMU 15.0.8 hardware.
  Monitoring tools such as amd-smi poll this file routinely.
- **5.5 Similar code:** SMU 13.0.12 has the same raw assignments
  (`smu_v13_0_12_ppt.c:898,1008`). That is a different firmware
  interface, and the commit does not touch it.

## Phase 6: Local tree

- **6.1** The tree is v7.3.6 (`git describe`, Makefile). The buggy lines
  are present at `smu_v15_0_8_ppt.c:1759` and `:1837`. SMU 15.0.8 is
  wired up in `amdgpu_smu.c:838` and `amdgpu_discovery.c`, so the
  hardware is supported in this tree. The fix is not in HEAD and is
  first in v7.4-rc1, so no newer tree is missing it.
- **6.2** `git apply --check` passes cleanly, with an offset of −14
  lines on both hunks.
- **6.3** No other fix for these two fields exists in this tree.

## Phase 7: Subsystem

- **7.1** amdgpu power management for one datacenter-class GPU family
  (SMU 15.0.8). This is peripheral and driver-specific.
- **7.2** Very active: the file has dozens of commits since 7.1.

## Phase 8: Impact and risk

- **8.1 Affected users:** owners of SMU 15.0.8 GPUs running 7.3.y.
- **8.2 Trigger:** every read of `gpu_metrics`, every time. Reading that
  attribute needs no special privilege beyond the sysfs file
  permissions.
- **8.3 Severity:** MEDIUM. Energy and power accounting is 1024× wrong,
  and the XGMI link speed is wrong or truncated in the U16 field. There
  is no crash or corruption, but data that fleet monitoring and power
  capping tooling depend on is wrong.
- **8.4 Benefit vs risk:** the benefit is correct telemetry on supported
  hardware. The risk is very low: three lines in one reporting function,
  no locking or memory changes.

## Phase 9: Synthesis

**For:**
- It is a real, always-on, user-visible bug that exists in this tree.
- The fix is 3 lines, matches every sibling field in the same function,
  was reviewed by AMD, and applies cleanly with no dependencies.

**Against:**
- It is not a crash or security issue.
- The hardware population is narrow.
- That the two fields are Q10 rests on the author's word about the
  firmware interface. The header has no unit annotation.

**Stable rules:**
1. Obviously correct and tested: PASS. It is consistent with all
   neighbouring Q10 conversions and was in mainline from v7.4-rc1
   through rc4.
2. Fixes a real bug: PASS. Wrong energy and link speed are reported to
   userspace.
3. Important issue: PASS, at medium severity. It fixes wrong telemetry
   (energy 1024× too high), not a crash.
4. Small and contained: PASS (+3/−2, one function).
5. No new features or APIs: PASS.
6. Applies to the local tree: PASS (clean apply, offset only).

**Exception category:** none applies; it is an ordinary bug fix.

This is the kind of wrong-hardware-data fix stable takes: tiny,
obviously right, and fixing values users and their tooling rely on.

## Verification

- [Phase 1] Read the full upstream message of b7d7649f7d99a via `git
  show`. Tags are only Signed-off-by Lazar, Reviewed-by Kamal and
  Signed-off-by Deucher.
- [Phase 2] Diff is +3/−2 in `smu_v15_0_8_get_gpu_metrics()` and changes
  only the two assignments.
- [Phase 2] `SMUQ10_ROUND` is defined at `smu_v15_0_8_ppt.c:55-57`.
  Destination types are `energy_accumulator` U64 and `xgmi_link_speed`
  U16 (`smu_v15_0_8_ppt.h:96,120`).
- [Phase 2] The PMFW header defines `uint64_t SocketEnergyAcc` and
  `uint32_t XgmiBitrate` in the runtime metrics struct.
- [Phase 3] `git blame` attributes both lines to 0a66ca3b351f1, which
  `describe --contains` places at `amd-drm-next-7.1-2026-03-25`.
- [Phase 3] `git show 4ecf76a3fecf5` confirms static metrics were
  switched to raw, while runtime fields stay Q10.
- [Phase 3] `git log b7d7649f7d99a..origin/master` on the file shows 4
  later commits, none touching these lines.
- [Phase 4] `b4 dig -a`: single v1, msgid
  `20260924051736.2567772-1-lijo.lazar@amd.com`.
- [Phase 4] `b4 dig -m`: the thread has 1 message, no replies, no stable
  mention.
- [Phase 4] `lei` search on lore: only the drm 7.4-rc1 pull mails match,
  so no stable discussion.
- [Phase 5] Call chain traced from `.get_gpu_metrics` to the
  `gpu_metrics` sysfs attribute (`amdgpu_pm.c:1777,2621`).
- [Phase 6] `git describe HEAD` = v7.3.6. The buggy lines are at `:1759`
  and `:1837`.
- [Phase 6] `merge-base --is-ancestor`: the commit is in v7.4-rc1 and
  not in HEAD.
- [Phase 6] `git apply --check`: clean, offset −14 lines.
- [Phase 6] SMU 15.0.8 is enabled in this tree (`amdgpu_smu.c:838`,
  `amdgpu_discovery.c`).
- **UNVERIFIED:** that firmware encodes `SocketEnergyAcc` and
  `XgmiBitrate` in Q10. This rests on the author's statement and
  consistency with the sibling fields; the header does not say.
- **UNVERIFIED:** whether any user reported the wrong values. No report
  was found.

**YES**

 drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
index 62423f486017f..8a79127693cd9 100644
--- a/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
+++ b/drivers/gpu/drm/amd/pm/swsmu/smu15/smu_v15_0_8_ppt.c
@@ -1765,7 +1765,8 @@ static ssize_t smu_v15_0_8_get_gpu_metrics(struct smu_context *smu, void **table
 	gpu_metrics->mem_max_bandwidth = SMUQ10_ROUND(metrics->MaxDramBandwidth);
 
 	/* Energy counter reported in 15.259uJ (2^-16) units */
-	gpu_metrics->energy_accumulator = metrics->SocketEnergyAcc;
+	gpu_metrics->energy_accumulator =
+		SMUQ10_ROUND(metrics->SocketEnergyAcc);
 
 	for (i = 0; i < NUM_XCC(adev->gfx.xcc_mask); ++i) {
 		xcc_id = GET_INST(GC, i);
@@ -1843,7 +1844,7 @@ static ssize_t smu_v15_0_8_get_gpu_metrics(struct smu_context *smu, void **table
 	}
 
 	gpu_metrics->xgmi_link_width = metrics->XgmiWidth;
-	gpu_metrics->xgmi_link_speed = metrics->XgmiBitrate;
+	gpu_metrics->xgmi_link_speed = SMUQ10_ROUND(metrics->XgmiBitrate);
 
 	gpu_metrics->firmware_timestamp = metrics->Timestamp;
 
-- 
2.53.0

