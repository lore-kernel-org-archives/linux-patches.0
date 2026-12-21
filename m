Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875017;
	b=PRVa4UnMDlWm9cULIxG4BEyGBGmIeEqHdObGj7lROJvuoy6OejRxAtokQJbYzlAHGsX+
	 9tI7VS1WzoIgrGWFCTz+yE3y/hF1h37FJ+G11DkipvBZkJPWgGUOZvSsaBXPTIAUajMp2
	 7idI34wacOdJmaF9SJsr3UuJDJuWbrFrN8lroXKkgcZZcZx21LuGAn9dGVH9AmhUpcaJS
	 MM1TMLcZTRCS+kSVJodga8Wsvq289e2NO60VCxoX+lvHLC/Lo1LkgGPusTbGNFV2jHkt1
	 Bi8JnAA5JL1SeJ3ULKeieYVTm4ryYYNeKzmtgkbI4nkrAJmBeGgA+VjCHJ6A9RvZwCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=0E/aWgJzJth7EP5idpUhFbFpfvumx6KVe9uNYxvbLVQ=;
	b=Drw2pxDlysLsd/zzjpPFvVumy8rceZgXgFiE0Tk76/0oCun/3iGWQseiobyRRjDacqhU
	 o0fViKuq03xY3m2FP1m3H7iuBcA6ROED6cEYtVQg3YlDFC6Y/Mw/BQkOUbEA1BIN+LqDF
	 duVkdEeniMWhwH4F4TyNETykpgHkO1rAg8rOXo6ejWKsfoYm5QJaFtA5XGVasMpQW3dYh
	 MQrM0L2VUSyrVdrN3jjGV9yZYbZlM8dRGGea8ftZDAWUO2H7W8eSrOxcqR9MfMa8xAKD2
	 gBEEq2zV3wEJYtDRXa0T+70/Br+RZx3bl7VzQQpiDcS6c+AN9cBkeYLo+wNMVZIjLRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="RbSS/upB";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B83F6086CF4;
	Mon, 21 Dec 2026 17:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RbSS/upB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1683A1F000E7;
	Mon, 21 Dec 2026 17:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875016;
	bh=0E/aWgJzJth7EP5idpUhFbFpfvumx6KVe9uNYxvbLVQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RbSS/upBWHjfr7arDOtC8aBm2SxOZuzpl1TPkv4BDSCxW3sCJE4poPpvdP8M7gXo9
	 ul+3I90FCow5GJuQaeD0ccJ3OGnVYu4P0FNWhwdA0F15ISvdR1u+NjTWrJjWU3r5qh
	 DV44AGRnXGGKV7jvYleIMgOj4rlFNRAWeuIbg8VsSKFAm4acceKfe2DTSIMvIdelOK
	 afOG5fX3r6AfI3MNMh5sNLJRXgxX1gUy2fRTLKHZuAYCvb8RXV3MAHpT5gXq/JtCvC
	 AFhv4T708jJ6esuWk+yKihOHrFBXCRA53RLyB4L9C/nfVamnyIAalRXIN8dFdgkOeY
	 LhPj3XZqvruCg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
	Liviu Dudau <liviu.dudau@arm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	lgirdwood@gmail.com,
	perex@perex.cz,
	tiwai@suse.com,
	matthias.bgg@gmail.com,
	alsa-devel@alsa-project.org,
	linux-arm-kernel@lists.infradead.org,
	linux-mediatek@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: mediatek: mt8173: Use devm_of_reserved_mem_device_init()
Date: Mon, 21 Dec 2026 12:05:09 -0500
Message-ID: <20261221171316.1184659-994-sashal@kernel.org>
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

[ Upstream commit f33929d53089f03b1c879466b451bd0e21778de2 ]

Use the devres-managed devm_of_reserved_mem_device_init() to ensure
the reserved memory region is released on device removal, fixing a
missing cleanup in the original code.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Link: https://patch.msgid.link/20260902194712.2003414-7-mukesh.ojha@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `f33929d53089` to the checked-out v7.3.6 tree.** MT8173 probe
attaches the device to its reserved DMA pool, but removal and later
probe failures leave that assignment in place. On a subsequent probe of
the same device, the coherent DMA allocator returns `-EBUSY`, and the
audio driver incorrectly selects its buffer-preallocation fallback. The
one-line fix applies cleanly, uses a helper already present in v7.3.6,
and passed a targeted ARM64 cross-build.

## Verification

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ASoC: mediatek: mt8173`. The verb is **Use**. The
stated intent is to give device-managed resources responsibility for
releasing the reserved-memory assignment. |
| 1.2 Tags | `git show` found `Signed-off-by: Mukesh Ojha
<mukesh.ojha@oss.qualcomm.com>`, `Reviewed-by: Liviu Dudau
<liviu.dudau@arm.com>`, the `Link` below, and `Signed-off-by: Mark Brown
<broonie@kernel.org>`. There is no `Fixes`, `Reported-by`, `Tested-by`,
`Acked-by`, or stable `Cc` trailer. [Commit’s message link](https://patc
h.msgid.link/20260902194712.2003414-7-mukesh.ojha@oss.qualcomm.com) |
| 1.3 Body | The author identifies missing cleanup on removal. The
message gives no affected version, user report, crash trace, or test
result. Local code inspection also establishes the probe-failure case. |
| 1.4 Hidden fix | The subject reads like an API conversion. The body
and diff identify a concrete lifetime bug: successful acquisition has no
matching release in the original driver. |

### Phase 2 — Diff and fix quality

| Step | Record: |
|---|---|
| 2.1 Inventory | `git show --numstat` and the blob diff confirmed one
file, one hunk, **+1/−1**, entirely within `mt8173_afe_pcm_dev_probe()`.
[MT8173 probe](​/home/sasha/linux-
cve/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c:1075) |
| 2.2 Before and after | Both helpers initialize reserved-memory index
zero. The new helper also registers a devres callback on success. If
initialization fails, probe still sets `afe->preallocate_buffers` and
continues. [OF helper implementation](/home/sasha/linux-
cve/drivers/of/of_reserved_mem.c:804) |
| 2.3 Mechanism | Successful pool attachment allocates an
`rmem_assigned_device` and links it into the OF assignment list. The
missing release leaves that record and the coherent pool’s
`dev->dma_mem` pointer in place. Release removes and frees the record
and invokes the pool callback, which clears the pointer. The 1 MiB
device-tree reservation itself persists by design. [OF assignment and
release](/home/sasha/linux-cve/drivers/of/of_reserved_mem.c:730) ·
[Coherent pool release](/home/sasha/linux-cve/kernel/dma/coherent.c:358)
|
| 2.4 Quality and risk | Devres unwinds in reverse registration order.
The driver registers the memory action before its managed audio
component and IRQ, so those later resources unwind first. The additional
devres allocation can fail with `-ENOMEM` before attachment, which takes
the driver’s existing fallback. [Devres release
order](/home/sasha/linux-cve/drivers/base/devres.c:540) |

### Phase 3 — Git history and prerequisites

| Step | Record: |
|---|---|
| 3.1 Blame | `git blame` attributes the current spelling to
`b2c090c9f6aa`, a local `dev` pointer conversion. Inspecting the
preceding change identifies **`ec4a10ca4a68`** as the commit that added
the unmanaged acquisition. Ancestry checks placed it after v6.16, in
v6.17-rc1 and v6.17, and in local `HEAD`. |
| 3.2 Introducing commit | The candidate has no `Fixes` trailer. `git
show ec4a10ca4a68` independently confirmed that it added reserved-memory
initialization and the fallback without adding teardown. Its report of
playback failures concerned the earlier buffer-allocation problem and
supplies no field report for this cleanup bug. |
| 3.3 File history | The path-limited history from the introduction to
local `HEAD` contains the pointer conversion and a debugfs-prefix
change. Neither supplies cleanup. The upstream submission was part of a
series of driver conversions. |
| 3.4 Author | Author-filtered ASoC history shows Mukesh Ojha submitted
corresponding MT8183, MT8186, MT8188, and MT8195 changes. `MAINTAINERS`
lists Liam Girdwood and Mark Brown for ASoC. Brown is the candidate’s
committer. [ASoC maintainers](/home/sasha/linux-cve/MAINTAINERS:25662) |
| 3.5 Dependencies | Blame and `git merge-base --is-ancestor` confirmed
that **`b71ace1a003e`**, which introduced and exported the managed
helper, is in local `HEAD`. Its declaration and disabled-configuration
stub are present. No sibling conversion is required. [Helper declaration
and stub](/home/sasha/linux-cve/include/linux/of_reserved_mem.h:43) |

### Phase 4 — Mailing-list investigation

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4 dig -c f33929d53089` matched **v2
6/12**. `-a` found the July v1 and September v2. The v2 cover letter
records a rebase and carried review credit. The posted hunk matches the
commit. I found no later MT8173 revision or objection to this hunk in
the retrieved discussion. [Posted
patch](https://lists.infradead.org/pipermail/linux-
mediatek/2026-September/112569.html) · [v2 cover
letter](https://lists.infradead.org/pipermail/linux-
mediatek/2026-September/112563.html) |
| 4.2 Review | `b4 dig -w` and the saved message headers confirmed that
both ASoC maintainers, both MediaTek SoC maintainers, and the sound and
MediaTek lists received the patch. **Dudau’s public review explicitly
covered the HDLCD, Komeda, and Mali-DP drivers.** I could not verify a
separate MT8173 review from him, so his commit trailer carries no
independent weight in this decision. [Reviewer’s original
reply](https://lists.infradead.org/pipermail/linux-
mediatek/2026-July/109417.html) |
| 4.3 Bug report | The commit link leads to the patch submission.
Neither the submission nor the retrieved thread supplies an MT8173
teardown incident, reporter count, or hardware test. |
| 4.4 Series | The cover letter and `b4 dig -m` thread show independent
conversions in separate drivers. Brown’s requests about an error message
and subject wording concerned other patches. His series reply identifies
patch 6 by its upstream hash. [Maintainer’s
reply](https://lists.openwall.net/linux-kernel/2026/09/18/3129) |
| 4.5 Stable discussion | The stable-list mirror returned no results for
`mt8173 devm_of_reserved_mem_device_init`. Direct lore searches returned
HTTP 403, some `b4` requests returned 503, and another mirror timed out.
A separate stable nomination or objection remains unverified. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Modified function | The hunk changes only
`mt8173_afe_pcm_dev_probe()`. Semcode was unavailable, so I used the
diff, `git grep`, and the local function bodies. |
| 5.2 Callers | `git grep` found one callback registration:
`mt8173_afe_pcm_driver.probe`. The platform bus invokes it during driver
binding. [Callback registration](/home/sasha/linux-
cve/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c:1196) · [Platform probe
dispatch](/home/sasha/linux-cve/drivers/base/platform.c:1481) |
| 5.3 Callees | The managed helper allocates devres bookkeeping, calls
`of_reserved_mem_device_init_by_idx()`, and registers the release
callback after success. Later IRQ lookup, MMIO mapping, clock
initialization, and component registration can each fail after
attachment. [Managed helper](/home/sasha/linux-
cve/drivers/of/of_reserved_mem.c:804) · [Probe error
paths](/home/sasha/linux-cve/sound/soc/mediatek/mt8173/mt8173-afe-
pcm.c:1081) |
| 5.4 Call chain | `really_probe()` dispatches to platform probe. Both
failed-probe unwind and driver detach reach `device_unbind_cleanup()`
and `devres_release_all()`. Administrative sysfs unbind also reaches
detach. The bind and unbind attributes have mode `0200`. I found no
direct unprivileged PCM operation that invokes this path. [Driver-core
cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594) · [Sysfs bind and
unbind](/home/sasha/linux-cve/drivers/base/bus.c:235) |
| 5.5 Sibling pattern | Local MT8183 code already pairs successful
reserved-memory initialization with `devm_add_action_or_reset()` and a
release callback. This independently confirms the intended lifetime in a
sibling AFE driver. [MT8183 probe](/home/sasha/linux-
cve/sound/soc/mediatek/mt8183/mt8183-afe-pcm.c:798) |

### Phase 6 — Applicability to the checkout

| Step | Record: |
|---|---|
| 6.1 Local tree | `git describe HEAD` returned **v7.3.6**, at
`1a0388846138`. The Makefile agrees. The local probe still uses the
unmanaged helper, and its remove callback only unregisters components
and handles runtime PM. [Probe](/home/sasha/linux-
cve/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c:1075) ·
[Remove](/home/sasha/linux-cve/sound/soc/mediatek/mt8173/mt8173-afe-
pcm.c:1174) |
| 6.2 Application and build | `git apply --check --verbose` passed
against the checkout. I applied the exact hunk to an isolated copy of
`HEAD` and cross-compiled the MT8173, OF reserved-memory, and coherent
DMA objects with the relevant ARM64 config options enabled. `nm`
confirmed the driver references the symbol defined by the OF object.
Initial scratch builds omitted build-support files. The completed build
included them and passed. Hardware runtime behavior was not tested. |
| 6.3 Equivalent fixes | Path-limited history searches and inspection of
the MT8173 remove, probe-unwind, and platform DMA cleanup paths found no
equivalent release. [Platform DMA cleanup](/home/sasha/linux-
cve/drivers/base/platform.c:1564) |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL**, specific to the MediaTek MT8173 ASoC
audio front end. Kconfig gates the driver on `ARCH_MEDIATEK`, and its
Makefile builds it under `CONFIG_SND_SOC_MT8173`.
[Kconfig](/home/sasha/linux-cve/sound/soc/mediatek/Kconfig:89) |
| 7.2 Activity | The last 20 path-limited MediaTek ASoC commits include
multiple clock, probe, and stream error-handling fixes. The MT8173
file’s own history shows only two subsequent local changes after
reserved-memory support arrived. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | MT8173 systems whose AFE successfully attaches a
reserved pool. The local SoC device tree explicitly defines a 1 MiB
`shared-dma-pool` with `no-map` and points the audio controller’s
`memory-region` at it. [Pool definition](/home/sasha/linux-
cve/arch/arm64/boot/dts/mediatek/mt8173.dtsi:322) · [AFE pool
reference](/home/sasha/linux-
cve/arch/arm64/boot/dts/mediatek/mt8173.dtsi:898) |
| 8.2 Trigger | Successful pool attachment followed by driver detach or
a later probe error. Reprobing the same device exposes the stale
pointer. This follows directly from the bind lifecycle and requires no
timing race. Field frequency is unverified. |
| 8.3 Severity | **MEDIUM.** The OF bookkeeping entry survives teardown.
`dma_assign_coherent_memory()` then returns `-EBUSY` if the device still
has `dma_mem` set. MT8173 treats that failure as an unavailable pool and
requests buffer preallocation. A crash, loss of playback, or fresh 1 MiB
leak per rebind was not established. [Busy check](/home/sasha/linux-
cve/kernel/dma/coherent.c:88) · [PCM fallback
consumer](/home/sasha/linux-cve/sound/soc/mediatek/common/mtk-afe-
platform-driver.c:145) |
| 8.4 Risk and benefit | **Moderate benefit for affected systems, low
regression risk.** One call restores a valid assignment on reprobe and
covers both removal and probe failure. The added allocation and its
fallback are the identifiable behavior change under memory pressure. |

### Phase 9 — Stable decision

**9.1 Record:** The evidence for backporting is the reachable cleanup
omission, the stale state’s concrete effect on reprobe, the existing
local helper, the clean application, and the ARM64 build. The limits are
the platform-specific trigger, the extra devres allocation, and the
absence of a hardware test or field report.

**9.2 Record:** I checked the six requested criteria against the [local
stable rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:9).

| Criterion | Result |
|---|---|
| Obviously correct and tested | **PASS** — acquisition and release
match in the inspected code. The patched objects passed an ARM64 compile
test. Runtime testing remains unverified. |
| Fixes a real bug | **PASS** — the old path retains both an OF record
and a device pool pointer across teardown. |
| Important issue | **PASS** — a repeatable driver-lifecycle error
changes buffer policy on reprobe. Severity is medium. |
| Small and contained | **PASS** — one replacement in one driver
function. |
| No new feature or API | **PASS** — the driver consumes an existing
exported helper. |
| Applies to this tree | **PASS** — the exact patch applies and compiles
without adjustment. |

**9.3 Record:** No exception category is needed. This qualifies as a
resource-lifetime fix.

**9.4 Record:** The technical benefit justifies the one-line change on
v7.3.6.

**YES**

 sound/soc/mediatek/mt8173/mt8173-afe-pcm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c b/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c
index b4c6ef6f0845a..cd09e2909024a 100644
--- a/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c
+++ b/sound/soc/mediatek/mt8173/mt8173-afe-pcm.c
@@ -1072,7 +1072,7 @@ static int mt8173_afe_pcm_dev_probe(struct platform_device *pdev)
 
 	afe->dev = dev;
 
-	ret = of_reserved_mem_device_init(dev);
+	ret = devm_of_reserved_mem_device_init(dev);
 	if (ret) {
 		dev_info(dev, "no reserved memory found, pre-allocating buffers instead\n");
 		afe->preallocate_buffers = true;
-- 
2.53.0

