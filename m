Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875108;
	b=nzhXhvNae4UcVL61IiAgQZzo6Vc5957f4hQknWbzRfVMGtYsi92vhU23gGRSeuPW5DcV
	 3HWD/Zk06g3rzffTYYU+1N+aZMxJvkpl5sbDbd8GFndlH3JQCubE10NxaPIRuGwXRaf3f
	 vHoPxvcyCWh6JqWEv46jRH16C/x+7P+O5v7ZKBpXH5Z9TlbkJ8u2XKLT6pDKxEDfmlIAo
	 eQ02wDE98ykahiYEDIRA48WGOGeSlIBzYRTyO5fvKpDOzbxWIasZoAOIZIldJCnjJ+6Jb
	 Tjp+dfgkTdVSRDf8z+SWHRZT/+ZskgbgsD+KuI8zdIIcS7Rl/P5AX2Ocy2Q9FfHshLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875108;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=54Sw/3mLap2YEz3c7CpowLQdjfGCjR+kHMvDPT9eWEw=;
	b=NaZPIHy1Hpm0qeazQZz01mac26w5DFhARAPO8HHC/ce8jnkq2OWdBRWfB4kPuU3UwkBB
	 7jXDyCHKpZwRuKzdJM38uWBIxJo2OMFWVp+edhNuT+mjgtGT0upwWTdP8iMpCvWonRe+J
	 CUvRaybVRzhxFzBfl1zKdFAXiczgw/0tOPIVMGUF6nOwnU+cQMwlaPay3EXn3EgkOyjKe
	 NgJcEJxa4rNvgmhNKoF8VDUj0ExI0peoUoypRlUSTd+GcQFjJ2goOe0EwRxUg4FaommfB
	 s4HyTErqu4MVKRGnAIna0XFGfpOGEXqcw6IW/nTOS2u/ULMTMuPjoiMvMvG6Kjyvtug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRDhYq6L;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A393760CC0AB;
	Mon, 21 Dec 2026 17:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LRDhYq6L
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4276F1F008B5;
	Mon, 21 Dec 2026 17:45:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875108;
	bh=54Sw/3mLap2YEz3c7CpowLQdjfGCjR+kHMvDPT9eWEw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LRDhYq6LbOKRBmU39+6CK4wQ3dhqTG0Lo7aLFA1dDjtkO22bx0eGD7P0y2BfXUyns
	 4l8LVFfxsCCicvyblRsmADBpNEilj7y7lFfw2jeBQ2WSNVeWC/TQEGcuBnjH7M06qN
	 l31vv/DpTAwiiL7KggkErLa5CCv3hJVmducUkAIZ7R/jn9Y+YUDiZ44JnwUy/ViHnY
	 Jrl8uAtn5tggJLFc/OdG8pggudkGcYJ/WcJzj1il76PTzbuj6dwGbIr0oc3xlEtysy
	 y3O41yn4SFgOzhKp05ibDeM1N+r/t/Y06moIvCZ0GbBSy+9zi3fjg4LC1SiBn21e27
	 PIABg+tB5qw5g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Liviu Dudau <liviu.dudau@arm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	pierre-louis.bossart@linux.intel.com,
	lgirdwood@gmail.com,
	peter.ujfalusi@linux.intel.com,
	yung-chuan.liao@linux.intel.com,
	ranjani.sridharan@linux.intel.com,
	daniel.baluta@nxp.com,
	perex@perex.cz,
	tiwai@suse.com,
	matthias.bgg@gmail.com,
	sound-open-firmware@alsa-project.org,
	alsa-devel@alsa-project.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: SOF: mediatek: mt8195: Use devm_of_reserved_mem_device_init()
Date: Mon, 21 Dec 2026 12:06:00 -0500
Message-ID: <20261221171316.1184659-1045-sashal@kernel.org>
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

From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

[ Upstream commit 3531143e9cecf9728bf93a94eef0622ad2fbce53 ]

Use the devres-managed devm_of_reserved_mem_device_init() to ensure
the reserved memory region is released on device removal, fixing a
missing cleanup in the original code.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Link: https://patch.msgid.link/20260902194712.2003414-12-mukesh.ojha@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `3531143e9cec` to the checked-out **Linux v7.3.6** tree. On
MT8195 Cherry boards, the driver leaves the DSP’s coherent DMA pool
attached after unbind. A later probe of the same device can fail with
`-EBUSY`, leaving the SOF audio DSP unavailable. The one-line fix
applies cleanly, its prerequisite is present, and the patched driver
cross-compiles for ARM64. [MT8195 driver](/home/sasha/linux-
cve/sound/soc/sof/mediatek/mt8195/mt8195.c:52) · [DMA assignment
check](/home/sasha/linux-cve/kernel/dma/coherent.c:87)

## Verification

### Phase 1 — Commit message

- **1.1 Record:** `git show` identified the subsystem as `ASoC: SOF:
  mediatek: mt8195`, the action verb as “Use,” and the intent as
  releasing the device’s reserved-memory assignment on removal.
- **1.2 Record:** The complete trailers are `Signed-off-by: Mukesh Ojha
  <mukesh.ojha@oss.qualcomm.com>`, `Reviewed-by: Liviu Dudau
  <liviu.dudau@arm.com>`, the `Link:` below, and `Signed-off-by: Mark
  Brown <broonie@kernel.org>`. There are no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or stable `Cc` trailers. [Commit’s Link trail
  er](https://patch.msgid.link/20260902194712.2003414-12-
  mukesh.ojha@oss.qualcomm.com)
- **1.3 Record:** The author identifies a missing release on removal.
  The message gives no affected version, observed failure, or
  reproducer. The `-EBUSY` consequence comes from tracing the local
  code.
- **1.4 Record:** The neutral subject describes a real lifetime fix. The
  old call creates a device assignment, and the MT8195 remove callback
  never releases it. [Remove callback](/home/sasha/linux-
  cve/sound/soc/sof/mediatek/mt8195/mt8195.c:288)

### Phase 2 — Diff and mechanism

- **2.1 Record:** `git show --numstat` found one file,
  `sound/soc/sof/mediatek/mt8195/mt8195.c`, with one insertion and one
  deletion. The only changed function is `platform_parse_resource()`.
- **2.2 Record:** The single hunk replaces
  `of_reserved_mem_device_init(dev)` with
  `devm_of_reserved_mem_device_init(dev)` during probe. Both initialize
  `memory-region` index 0. The managed helper also registers a release
  callback after successful initialization. The subsequent index-1 DRAM
  lookup is a separate operation. [Driver hunk](/home/sasha/linux-
  cve/sound/soc/sof/mediatek/mt8195/mt8195.c:52) · [Managed
  helper](/home/sasha/linux-cve/drivers/of/of_reserved_mem.c:804)
- **2.3 Record:** This is a resource leak. Successful OF initialization
  adds an `rmem_assigned_device` record to a global list. Release
  removes the record, invokes the provider’s release callback, and frees
  the record. For the coherent pool used on Cherry, that callback clears
  `dev->dma_mem`. The physical carveout stays reserved. [OF assignment
  and release](/home/sasha/linux-cve/drivers/of/of_reserved_mem.c:704) ·
  [Coherent-pool release](/home/sasha/linux-
  cve/kernel/dma/coherent.c:358)
- **2.4 Record:** The fix leaves setup and error propagation intact for
  the affected configuration. It adds one small devres allocation, which
  can return `-ENOMEM` before the device acquires the pool. Later
  managed resources unwind first. One minor difference outside that
  configuration is that the disabled-OF stub returns `-EOPNOTSUPP` where
  the old stub returned `-ENOSYS`. [OF header](/home/sasha/linux-
  cve/include/linux/of_reserved_mem.h:58) · [Devres release
  order](/home/sasha/linux-cve/drivers/base/devres.c:540)

### Phase 3 — Git history

- **3.1 Record:** Line-range `git blame` traced the unmanaged call to
  `32d7e03d26fd`, “ASoC: SOF: mediatek: Add mt8195 hardware support.”
  `git merge-base --is-ancestor` confirmed it is in `HEAD` and first
  appeared in the v5.17 release cycle: absent from v5.16 and present by
  v5.17-rc1.
- **3.2 Record:** There is no `Fixes:` target. Inspection of the
  introducing commit independently confirmed that its remove path
  omitted the release.
- **3.3 Record:** Path-limited history showed that `fc6c62cf1cbf` fixed
  device-tree node references and `bc163baef5700` changed region-to-
  resource lookup. Neither releases the DMA assignment. The adjacent
  upstream MT8186 conversion, `6b006d357f03`, changes a different driver
  file.
- **3.4 Record:** Path-limited author history found Mukesh Ojha’s paired
  MT8186 and MT8195 SOF conversions upstream. Local `MAINTAINERS` lists
  Mark Brown as an ASoC maintainer and identifies separate SOF
  maintainers. [ASoC maintainers](/home/sasha/linux-
  cve/MAINTAINERS:25662) · [SOF maintainers](/home/sasha/linux-
  cve/MAINTAINERS:25691)
- **3.5 Record:** Blame and ancestry checks identified the prerequisite
  as `b71ace1a003e`, “of: reserved_mem: Introduce devres-managed
  initialization function.” It is an ancestor of this checkout. The
  local implementation exports the symbol GPL, and the driver declares a
  GPL-compatible license. [Helper export](/home/sasha/linux-
  cve/drivers/of/of_reserved_mem.c:837) · [Driver
  license](/home/sasha/linux-
  cve/sound/soc/sof/mediatek/mt8195/mt8195.c:523)

### Phase 4 — Mailing-list investigation

- **4.1 Record:** After an initial HTTP 503, `b4 dig` matched the patch
  by patch ID. `b4 dig -a` found v1, patch 39/42, and v2, patch 11/12.
  V2 is the latest match and the committed diff. The v2 cover letter
  records a rebase. I found no MT8195-specific objection in the
  retrieved thread. [Original
  series](https://lists.infradead.org/pipermail/linux-
  mediatek/2026-July/109249.html) · [V2 submission](https://lore.kernel.
  org/all/20260902194712.2003414-12-mukesh.ojha@oss.qualcomm.com/)
- **4.2 Record:** `b4 dig -w` confirmed recipients included Mark Brown,
  Liam Girdwood, Peter Ujfalusi, and the sound, SOF, and MediaTek lists.
  Mark Brown’s upstream reply identifies this exact commit. Liviu
  Dudau’s retrieved review email explicitly scoped his review to the
  hdlcd, komeda, and malidp DRM drivers. I therefore give the commit’s
  `Reviewed-by` trailer no independent weight as MT8195 validation.
  [Maintainer reply](https://lists.openwall.net/linux-
  kernel/2026/09/18/3129) · [Dudau’s
  review](https://lists.openwall.net/linux-kernel/2026/07/07/1425)
- **4.3 Record:** The linked message is the patch submission. Neither it
  nor the retrieved v2 discussion supplied an MT8195 hardware test,
  field report, or affected-user count.
- **4.4 Record:** `b4 dig -m` retrieved the series discussion. The other
  v2 patches convert separate drivers. Brown requested an error-message
  update on the MT8186 sibling. The MT8195 patch likewise retains the
  old helper name in its diagnostic, with no effect on the returned
  error. [Series discussion](https://lore-kernel.gnuweeb.org/linux-
  sound/df541310-cc36-497e-b3c9-5ad4f15ebfce%40sirena.org.uk/T/)
- **4.5 Record:** Direct stable-archive searches failed, including an
  HTTP 403 on retry. The retrieved discussion showed no stable-specific
  nomination or objection. The wider stable-list history remains
  **unverified** and carries no weight in the decision.

### Phase 5 — Code semantics and reachability

- **5.1 Record:** Inspection of the diff identified one modified
  function, `platform_parse_resource()`.
- **5.2 Record:** A scoped caller search found one direct MT8195 caller,
  `mt8195_dsp_probe()`, installed as the DSP `.probe` operation. This
  runs during driver initialization. [Direct caller](/home/sasha/linux-
  cve/sound/soc/sof/mediatek/mt8195/mt8195.c:193) · [Operations
  table](/home/sasha/linux-
  cve/sound/soc/sof/mediatek/mt8195/mt8195.c:406)
- **5.3 Record:** The parser attaches the index-0 pool, reads and
  validates index-1 DRAM, then looks up register resources. Several
  checks can fail after attachment. Later, the DSP probe can return
  `-EPROBE_DEFER` if the IPC child has no driver data.
  [Parser](/home/sasha/linux-
  cve/sound/soc/sof/mediatek/mt8195/mt8195.c:44) · [Deferred-probe
  path](/home/sasha/linux-
  cve/sound/soc/sof/mediatek/mt8195/mt8195.c:261)
- **5.4 Record:** The verified chain is `sof_of_probe()` →
  `snd_sof_device_probe()` → `sof_probe_continue()` →
  `sof_init_environment()` → `snd_sof_probe()` → `mt8195_dsp_probe()` →
  `platform_parse_resource()`. Driver-core unbind and failed synchronous
  probe both run devres cleanup. With SOF workqueue probing enabled, a
  worker error is logged and cleanup occurs at eventual unbind. [SOF
  probe dispatch](/home/sasha/linux-cve/sound/soc/sof/core.c:710) ·
  [Driver-core cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594)
- **5.5 Record:** The local MT8186 sibling uses the same unmanaged call.
  Its separate upstream conversion confirms the parallel pattern and
  introduces no dependency for MT8195. [MT8186 call
  site](/home/sasha/linux-cve/sound/soc/sof/mediatek/mt8186/mt8186.c:52)

### Phase 6 — Applicability to this checkout

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile independently reports 7.3.6. The affected
  line is present in `HEAD`. [Kernel version](/home/sasha/linux-
  cve/Makefile:2)
- **6.2 Record:** The local driver blob is identical to the candidate’s
  upstream preimage, `4d6e9300a9c03`. `git apply --check --verbose`
  passed. In an isolated ARM64 `defconfig` build, the patched MT8195
  driver, OF reserved-memory implementation, and coherent-DMA objects
  compiled. `nm` confirmed the driver references the symbol defined by
  the OF object. The build had `CONFIG_SND_SOC_SOF_MT8195=m` and
  `CONFIG_OF_RESERVED_MEM=y`.
- **6.3 Record:** Scoped history searches and inspection of the local
  driver, SOF teardown, and platform-bus cleanup found no equivalent
  release. The checked-out driver was left untouched. [MT8195
  teardown](/home/sasha/linux-
  cve/sound/soc/sof/mediatek/mt8195/mt8195.c:288) · [Platform DMA
  cleanup](/home/sasha/linux-cve/drivers/base/platform.c:1564)

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL**, specific to the MediaTek MT8195 SOF
  audio DSP. The driver matches `mediatek,mt8195-dsp` and is controlled
  by `CONFIG_SND_SOC_SOF_MT8195`. [Device match](/home/sasha/linux-
  cve/sound/soc/sof/mediatek/mt8195/mt8195.c:504) ·
  [Kconfig](/home/sasha/linux-cve/sound/soc/sof/mediatek/Kconfig:35)
- **7.2 Record:** The latest 20 path-limited MediaTek SOF commits show
  maintenance through January 2026. The latest local change to this
  specific file was the July 2025 resource-lookup conversion. Blame
  dates the missing cleanup to the original driver.

### Phase 8 — Impact and risk

- **8.1 Record:** The local Cherry board description enables the DSP and
  supplies `adsp_device_mem`, a `no-map` shared DMA pool, at index 0.
  This verifies an affected in-tree hardware configuration. [Cherry
  reserved pool](/home/sasha/linux-
  cve/arch/arm64/boot/dts/mediatek/mt8195-cherry.dtsi:188) · [DSP
  assignment](/home/sasha/linux-
  cve/arch/arm64/boot/dts/mediatek/mt8195-cherry.dtsi:276)
- **8.2 Record:** The trigger is a successful pool assignment followed
  by unbind, or a later synchronous probe failure and retry on the same
  device. It requires no timing race. The manual sysfs unbind attribute
  has mode `0200`. No ordinary unprivileged audio-operation trigger was
  established. [Sysfs unbind](/home/sasha/linux-
  cve/drivers/base/bus.c:235)
- **8.3 Record:** **HIGH for DSP availability on the affected device.**
  `dma_assign_coherent_memory()` returns `-EBUSY` if `dev->dma_mem`
  remains set. That error propagates out of MT8195 probe. A focused host
  test using the local helper and coherent-DMA function bodies, with
  mocked OF dispatch and devres teardown, confirmed the old reassignment
  fails, managed teardown permits reassignment, and devres allocation
  failure leaves the pool unattached. Physical-board behavior and field
  frequency remain unverified. [DMA assignment](/home/sasha/linux-
  cve/kernel/dma/coherent.c:87) · [Probe error
  propagation](/home/sasha/linux-
  cve/sound/soc/sof/mediatek/mt8195/mt8195.c:52)
- **8.4 Record:** **High benefit for affected reprobes, low regression
  risk.** The change restores the ability to attach the DSP again and
  frees the stale tracking record. Its scope is one probe-time call to
  an existing helper.

### Phase 9 — Stable decision

- **9.1 Record:** The concrete rebind failure, missing release,
  available prerequisite, identical preimage, ARM64 compile, and focused
  lifecycle test favor backporting. The limits are hardware-specific
  reach, one additional allocation, and no board-level test or field-
  frequency data.
- **9.2 Record:** Applying the requested checklist to this checkout
  gives the following results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:11)

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Matching acquire/release paths,
ARM64 compile, focused lifecycle test |
| Fixes a real user-affecting bug | PASS | Stale coherent-pool
attachment can block DSP reprobe |
| Important issue | PASS | Loss of SOF DSP availability after an
affected retry or rebind |
| Small and contained | PASS | One line replaced in one driver |
| No new feature or API | PASS | Uses a helper already exported by this
tree |
| Applies to the local tree | PASS | Identical preimage, clean apply
check, successful object build |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver resource-lifetime fix.
- **9.4 Record:** Backport the commit unchanged to the checked-out
  v7.3.6 tree.

**YES**

 sound/soc/sof/mediatek/mt8195/mt8195.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/sof/mediatek/mt8195/mt8195.c b/sound/soc/sof/mediatek/mt8195/mt8195.c
index 4d6e9300a9c03..e4b6b6c18e025 100644
--- a/sound/soc/sof/mediatek/mt8195/mt8195.c
+++ b/sound/soc/sof/mediatek/mt8195/mt8195.c
@@ -49,7 +49,7 @@ static int platform_parse_resource(struct platform_device *pdev, void *data)
 	struct mtk_adsp_chip_info *adsp = data;
 	int ret;
 
-	ret = of_reserved_mem_device_init(dev);
+	ret = devm_of_reserved_mem_device_init(dev);
 	if (ret) {
 		dev_err(dev, "of_reserved_mem_device_init failed\n");
 		return ret;
-- 
2.53.0

