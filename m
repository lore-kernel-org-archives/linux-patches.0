Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873775;
	b=aIlYg1BwHUbYrlBUgqhAwDvVKvtXtNeWpsQ3FjNRORg3atNwNpvZavhNTPPAxS1cRfAn
	 StRrJmlakbFETzesWJ0o8o8bhvdYnsz7I8LlKIJYMopM4u/UZuRtAAO2bIKA/YyU1YxUx
	 l1Fh6xippWNTCJdUpos+T4QbUJT20aEwWEio4PyVq2EghaI2xS3pqbwuZLB5Cr3+v1/Ma
	 HiPWefAeNqVGD22ajiB1BaZq3HYHx7GsQO2zb2JxmD0Qggm9OzsFRtNWrwpIhOiuEPe8z
	 gwblsUXcRrkrjg7z7Qj05nCNZme7uOcdMtq45L1jbvlVHS9mRSRamm/oMt7PrS7/OTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873775;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=HMBKcb14EnTnHlXSX8uzk+9bR2TVAL2x1/OO50qAiB8=;
	b=qOJakaz8Kd89SSVarU9Fp8LWPsnpycLxVTTnUjVTrzgh8UavUZFyBDFYU1HXrgc/HCOP
	 i6dUd8TuzoH4LvxFEL2ubmbn/18FXeTXFdGFtInYn6y6bpF9YTnilgWjNRZdocSVK2lTw
	 xXcOon4intQkQ5sTfHePFasgugBKmgZ8mC2gkgSee8a4CW4E/HSwuVXYJfUMKW9yU8Cy4
	 PKFGsrGy4vC10eK//YajmSdD6WM+oQgwBVqgp6DROoKqrcPsPceWR3Y/6IFYJck7ulDSF
	 DCsmKumJfD042IYvX1JOAk1JR4B6eL7IoZT4t5EPEl6eqRSKqrsulpThFbbiSuJjRZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUV3zygz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1A06081B92;
	Mon, 21 Dec 2026 17:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WUV3zygz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34C8A1F000D9;
	Mon, 21 Dec 2026 17:22:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873775;
	bh=HMBKcb14EnTnHlXSX8uzk+9bR2TVAL2x1/OO50qAiB8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WUV3zygzaEsxqvjtCoKh9ODLGeP9OlQg1JToLYgzsHDGPKFFOk/UfcsCXaggOLNL7
	 rtzuYYWUbc+1eVosD2BnLF1/vTHojCAcMj8j4yD3DU03lCKiHR/SdcPSSUAdfq9UE3
	 srA8EZ98kl4rtWsvJW1wWI8hm2Kf4nhbcG2lbPXjyNPZ/3ithdfdFNwK5jz32FmKV7
	 wCW2cZUiT5GW/elbOAe2Xeemy+m8LacIezJo+YDvqaDtsae327EfFxY3kC4tmYxkik
	 zOaPmHwJMJiD4DbazgrgSJ65oc/yW/aDU7dwVE+K9ofyzvC/USuX8wYW3c9G8b8UmO
	 YQ8jnfLAA8Pmw==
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
Subject: [PATCH AUTOSEL 7.3] ASoC: SOF: mediatek: mt8186: Use devm_of_reserved_mem_device_init()
Date: Mon, 21 Dec 2026 11:53:50 -0500
Message-ID: <20261221171316.1184659-315-sashal@kernel.org>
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

[ Upstream commit 6b006d357f03993da15cfa0f3e618ab09f22a12d ]

Use the devres-managed devm_of_reserved_mem_device_init() to ensure
the reserved memory region is released on device removal, fixing a
missing cleanup in the original code.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Link: https://patch.msgid.link/20260902194712.2003414-11-mukesh.ojha@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `6b006d357f03` to the checked-out Linux v7.3.6 tree.** On the
MT8186 Corsola and MT8188 Geralt device trees, the SOF driver leaves its
coherent DMA pool attached after unbind. The next probe of the same
device can then fail with `-EBUSY`, preventing the audio DSP driver from
binding again. The one-line fix applies cleanly, uses a helper already
in v7.3.6, and passed a focused ARM64 build and an isolated lifecycle
test.

### Phase 1 — Commit message forensics

| Step | Record: |
|---|---|
| 1.1 | Subsystem `ASoC: SOF: mediatek: mt8186`. Action verb `Use`. The
stated intent is to make reserved-memory cleanup automatic on device
removal. |
| 1.2 | All four trailers, in order: `Signed-off-by: Mukesh Ojha
<mukesh.ojha@oss.qualcomm.com>`, `Reviewed-by: Liviu Dudau
<liviu.dudau@arm.com>`, the `Link` below, and `Signed-off-by: Mark Brown
<broonie@kernel.org>`. No `Fixes`, `Reported-by`, `Tested-by`, `Acked-
by`, or stable `Cc` appears. [Commit’s Link trailer](https://patch.msgid
.link/20260902194712.2003414-11-mukesh.ojha@oss.qualcomm.com) |
| 1.3 | The author identifies a successful reserved-memory
initialization with no matching cleanup on removal. The message gives no
affected version, trace, reproducer, or observed user symptom. The
`-EBUSY` consequence comes from the local code and test. |
| 1.4 | This is a resource-lifetime fix. The neutral subject understates
it, but the body explicitly identifies the missing cleanup. |

### Phase 2 — Diff analysis

| Step | Record: |
|---|---|
| 2.1 | One file, one hunk, **+1/−1**. Only `platform_parse_resource()`
changes. [MT8186 call site](/home/sasha/linux-
cve/sound/soc/sof/mediatek/mt8186/mt8186.c:52) |
| 2.2 | Before the change, probe assigns `memory-region` index 0
directly. Afterward, the managed helper performs the same assignment and
registers a release callback on the platform device. The subsequent
index-1 resource lookup and the driver’s error checks are identical.
[Managed helper](/home/sasha/linux-cve/drivers/of/of_reserved_mem.c:804)
|
| 2.3 | A successful assignment allocates an `rmem_assigned_device` and
links it into the OF core’s list. For the coherent pool, it also sets
`dev->dma_mem`. Release removes the list entry, calls the pool’s release
operation to clear that pointer, and frees the entry. Without release,
the next assignment finds `dev->dma_mem` occupied and returns `-EBUSY`.
The leaked allocation is the assignment record. The board’s physical
carveout remains reserved by design. [OF assignment and
release](/home/sasha/linux-cve/drivers/of/of_reserved_mem.c:730) · [DMA
assignment](/home/sasha/linux-cve/kernel/dma/coherent.c:87) · [Pool
release](/home/sasha/linux-cve/kernel/dma/coherent.c:358) |
| 2.4 | The fix is surgical. The helper allocates devres before
assigning the pool, frees that allocation if assignment fails, and
registers cleanup only on success. Its additional allocation can return
`-ENOMEM` before any assignment takes place. The existing error message
still names the old helper, a diagnostic issue raised in review. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 | Blame traces the call to `1f0214a86de87`, “ASoC: SOF: mediatek:
Add mt8186 hardware support.” The original driver had the initialization
and a remove callback with no matching release. Ancestry checks place
the introduction in v5.19, present by v5.19-rc1 and present in this
checkout. |
| 3.2 | There is no `Fixes` trailer to follow. I inspected the
introducing commit identified by blame instead. |
| 3.3 | `bc163baef5700` changed the index-1 resource lookup.
`24489150c5d9a` consolidated MediaTek helpers. Neither supplied index-0
teardown. The candidate was submitted in a series but works
independently in this tree. |
| 3.4 | Mukesh Ojha also authored the corresponding MT8195 conversion,
`3531143e9cec`, and signed off on the OF helper introduction. The local
ASoC and SOF maintainer entries list Mark Brown as an ASoC maintainer
and do not list Ojha as a maintainer of this driver.
[MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25662) |
| 3.5 | The prerequisite is `b71ace1a003e5`, which introduced
`devm_of_reserved_mem_device_init()`. It is an ancestor of `HEAD`. Its
declaration, implementation, and GPL export are present. |

### Phase 4 — Mailing-list research

| Step | Record: |
|---|---|
| 4.1 | `b4 dig` matched the exact patch ID. Revision history showed v1
patch 38/42 and v2 patch 10/12. The v2 cover letter reports a rebase and
carried review tags. V2 was the latest matching revision found. Mark
Brown asked for the error message to be updated. The retrieved MT8186
discussion contained no technical objection to the cleanup or stable
nomination. [V2 submission](https://lists.infradead.org/pipermail/linux-
mediatek/2026-September/112573.html) · [Brown’s
review](https://lists.infradead.org/pipermail/linux-
mediatek/2026-September/112643.html) |
| 4.2 | `b4 dig -w` confirmed inclusion of Brown, Liam Girdwood, the SOF
maintainers, and the sound, SOF, and MediaTek lists. The committed patch
carries Dudau’s review trailer. His public v1 reply expressly limited
his review to three display drivers, and the posted v2 MT8186 patch
lacks that trailer. I therefore give it no independent weight as
evidence of MT8186 review or testing. [Dudau’s
reply](https://lists.infradead.org/pipermail/linux-
mediatek/2026-July/109417.html) |
| 4.3 | The commit link leads to the patch submission. I found no
separate MT8186 incident report, hardware test result, or affected-user
count. |
| 4.4 | The other v2 patches convert separate drivers, including the
MT8186 AFE and MT8195 SOF drivers. None is needed for this call-site
change. [Series cover
letter](https://lists.infradead.org/pipermail/linux-
mediatek/2026-September/112563.html) |
| 4.5 | The completed stable-list subject search returned no matches.
Some broader archive queries returned HTTP 403 or 503, so a definitive
claim about all prior stable discussion is unverified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 | The only modified function is the file-local
`platform_parse_resource()`. |
| 5.2 | Its sole direct caller in this driver is `mt8186_dsp_probe()`.
Both the MT8186 and MT8188 descriptors reach that probe because MT8188
copies the MT8186 operations. [Direct caller](/home/sasha/linux-
cve/sound/soc/sof/mediatek/mt8186/mt8186.c:203) · [Shared operations and
device matches](/home/sasha/linux-
cve/sound/soc/sof/mediatek/mt8186/mt8186.c:504) |
| 5.3 | The parser assigns the pool, looks up the second region, checks
DRAM alignment and size, then obtains and maps MMIO resources. Several
of those later operations can return an error after assignment. The
caller also has a later `-EPROBE_DEFER` path. [Resource
parsing](/home/sasha/linux-
cve/sound/soc/sof/mediatek/mt8186/mt8186.c:58) · [Probe
deferral](/home/sasha/linux-
cve/sound/soc/sof/mediatek/mt8186/mt8186.c:270) |
| 5.4 | The call chain is `sof_of_probe()` → `snd_sof_device_probe()` →
`sof_probe_continue()` → `sof_init_environment()` → `snd_sof_probe()` →
`mt8186_dsp_probe()` → `platform_parse_resource()`. Driver core releases
devres on unbind and when a probe error propagates to it. With optional
SOF workqueue probing, a later worker error is logged and cleanup occurs
on eventual unbind. [SOF probe dispatch](/home/sasha/linux-
cve/sound/soc/sof/core.c:714) · [Driver-core cleanup](/home/sasha/linux-
cve/drivers/base/dd.c:594) |
| 5.5 | The local MT8195 SOF driver has the same unmanaged call. The
i.MX SOF code provides a comparison with an explicit reserved-memory
release. [MT8195](/home/sasha/linux-
cve/sound/soc/sof/mediatek/mt8195/mt8195.c:52) ·
[i.MX](/home/sasha/linux-cve/sound/soc/sof/imx/imx-common.c:335) |

### Phase 6 — Local-tree applicability

| Step | Record: |
|---|---|
| 6.1 | `git describe HEAD` reports **v7.3.6**, at `1a0388846138e`. The
unmanaged call is present at line 52. `mt8186_dsp_remove()` unregisters
the IPC device, shuts down the DSP, powers off SRAM, and disables
clocks. It leaves the reserved-memory assignment in place. [Remove
callback](/home/sasha/linux-
cve/sound/soc/sof/mediatek/mt8186/mt8186.c:291) |
| 6.2 | **Clean apply.** The local driver file matches the upstream
parent blob exactly. `git apply --check --index` succeeded. The patched
ARM64 driver object compiled against this tree and references the symbol
defined by the separately compiled OF object. |
| 6.3 | File history and inspection of the SOF, platform DMA, and
driver-core teardown paths found no equivalent release for this
assignment. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 | **Peripheral, platform-specific.** The change affects the
MediaTek audio-DSP platform driver under ASoC/SOF. Its scope includes
both supported DSP compatibles. |
| 7.2 | The broader SOF subsystem has recent fixes in the checkout. The
MediaTek directory has lower churn, and the most recent local change to
this particular file was the July 2025 resource-lookup conversion. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 | Affected systems use `CONFIG_SND_SOC_SOF_MT8186` and a matching
device. Two concrete in-tree examples are MT8186 Corsola and MT8188
Geralt. Both enable the DSP and name a non-reusable `shared-dma-pool` as
its first memory region. [Corsola](/home/sasha/linux-
cve/arch/arm64/boot/dts/mediatek/mt8186-corsola.dtsi:176) ·
[Geralt](/home/sasha/linux-
cve/arch/arm64/boot/dts/mediatek/mt8188-geralt.dtsi:195) |
| 8.2 | A successful assignment followed by unbind, or a later
synchronous probe failure, leaves the same device vulnerable to failed
reassignment. This is a lifecycle event, with no timing race required.
The verified manual bind and unbind interfaces are owner-write-only,
mode `0200`. Frequency in deployed systems and an unprivileged trigger
are unverified. [Bus attributes](/home/sasha/linux-
cve/drivers/base/bus.c:235) |
| 8.3 | **Medium severity.** The concrete functional failure is loss of
SOF DSP availability on reprobe. The OF assignment record also remains
allocated. I found no evidence of a kernel crash, corruption, or
privilege escalation. |
| 8.4 | **High benefit for an affected reprobe, low regression risk.**
One call-site substitution restores a usable device lifecycle. The
additional allocation and its early `-ENOMEM` return are the principal
implementation cost. |

### Phase 9 — Final synthesis

**9.1 Record:** The technical case rests on a demonstrable failed second
assignment, two matching board descriptions, a missing release in this
checkout, an existing helper, and a clean one-line backport. The
limitations are the narrow trigger, the extra allocation, and the
absence of an on-board test or field report. The verdict does not depend
on an inferred crash, a review trailer, or prior stable-list activity.

**9.2 Record:**

| Stable criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Inspected acquisition and
release, cross-compiled both ARM64 objects, and exercised the lifecycle
in an isolated host test. Hardware execution remains unverified. |
| Fixes a real user-affecting bug | PASS | A stale pool assignment can
prevent the DSP driver from binding again. |
| Important issue | PASS | Loss of the affected device’s functionality
on reprobe is a concrete, medium-severity failure. |
| Small and contained | PASS | One replacement line in one driver
function. |
| No new feature or API | PASS | Uses an existing exported helper. |
| Applies to the local tree | PASS | Exact parent-file match, successful
apply check, and successful focused build. |

**9.3 Record:** No exception category is needed. This qualifies as a
driver resource-lifetime fix.

**9.4 Record:** The verified reprobe failure and low backport risk
justify taking the commit unchanged for v7.3.6.

### Verification

- **Phase 1.** Located the exact commit with a path-limited subject
  search and read `git show --no-patch --format=fuller`. Confirmed the
  author, committer, complete trailers, and scope of the author’s claim.
- **Phase 2.** Read the patch with `git show --numstat --patch`, then
  inspected the local driver, OF assignment list, devres wrapper, and
  coherent DMA callbacks. Confirmed the single hunk, region index,
  allocation ordering, release behavior, and `-EBUSY` check.
- **Phase 3.** Ran line-limited blame, inspected the introducing and
  helper commits, checked ancestry with `git merge-base --is-ancestor`,
  and reviewed path-limited file and author history plus `MAINTAINERS`.
  Confirmed the introduction, prerequisite, sibling conversion, and
  maintainer roles.
- **Phase 4.** Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the recovered
  thread, the v1 review, and the v2 submission and reply from the
  MediaTek archive. Direct lore access and some searches failed with
  HTTP 403/503. The completed stable-list search produced no match.
- **Phase 5.** Semcode was unavailable. Used `git grep` and direct
  source reads to trace probe, removal, optional workqueue dispatch,
  driver-core unwind, and sibling implementations. Confirmed that both
  DSP compatibles use the affected probe.
- **Phase 6.** Checked the Makefile version, HEAD, driver blob,
  upstream-parent diff, apply check, and affected-file status. Built
  `mt8186.o` and `of_reserved_mem.o` from a temporary patched v7.3.6
  source copy with ARM64 defconfig. `nm` confirmed the driver reference
  and helper definition. Temporary-space exhaustion and two incomplete
  source subsets interrupted earlier attempts. The final build completed
  successfully.
- **Phase 7.** Reviewed dated, path-limited logs for the target file,
  MediaTek SOF directory, and broader SOF subsystem. Confirmed the
  activity assessment.
- **Phase 8.** Checked both board device trees, Kconfig, DMA pool
  selection, sysfs permissions, and teardown code. A host-side test
  exercised the checkout’s OF and DMA functions with mocked device-tree
  lookup and devres dispatch. The unmanaged second assignment returned
  `-EBUSY`. Two managed assignment/cleanup cycles succeeded and emptied
  the assignment list. A simulated devres allocation failure left the
  device unassigned.
- **Phase 9.** Compared the evidence against the checkout’s stable
  rules. **Unverified:** physical-board execution, field incidence, and
  exhaustive stable-list history. [Local stable kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:9)

**YES**

 sound/soc/sof/mediatek/mt8186/mt8186.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/sof/mediatek/mt8186/mt8186.c b/sound/soc/sof/mediatek/mt8186/mt8186.c
index c1bea967737d5..a5ccee87e684e 100644
--- a/sound/soc/sof/mediatek/mt8186/mt8186.c
+++ b/sound/soc/sof/mediatek/mt8186/mt8186.c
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

