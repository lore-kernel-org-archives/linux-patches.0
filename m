Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874282;
	b=PhyBM9DnuR36wV+euv1rRGO5GdwzDNJKBGVytx4t8/+uTejt8BRAGwoTuobADnteZote
	 Y8B0XKbzcMdN31+HdDW4NrN73ZD17lipwD3CjtnKmEvZG7ojlLwSACGrbEliqXv43kWvN
	 qgp/Htn6YvchJB8mwvT9UBpiX4EA3pHjeTk3npo5gUn07p8NpAcEdJWZw6h5cmjbLF/Js
	 LuVpwar3E8YSPCBXCo2YmuKnDzMtv16BPOoT/rGvtaEA9laRl6/yxJwmgM5VTf4S8k+g+
	 NsYZD6ijSDB2DsiJ9gxGOCSJvrisnb8/xektzeOm2bV9OI2bpTvPiCs5aJrkYPogdgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=knblXzLpq7KbNOrtdDyXWE9r06BhFk53B+eNhKVj6hA=;
	b=aZ6us8RJi1K+8SBc8n5+lbVvhBqi8amL1EWv1AR6XXqchOG6ZRA6PbCb2f5UmlFSMF+M
	 5OPMEYvQRNPxy3MP9vug3+9RNDC1LEyA6td8Z1OYRnuTDtonH0/RRTNw75bQXhCDuYEHI
	 1BAxDcWf9QWfiuQt/6TdrqN8sbo9dJZ4HwcH23mwB7H8P/mINdhYBM/x9zPURrzv3ZIQW
	 4tOPihNEZIEHwaBbUB9kuugk+FvfrbGom60/eb4/WXeFVxsh5+HjzdvrUoMUB9B9f5qAD
	 MRFcHEshfeEoDiuBmo6e7ZghV2bN614HzlnQ+kLJKDxfZ8cTEyd/SAOFVM/wz8HkreQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuoACjTU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40F896099C1E;
	Mon, 21 Dec 2026 17:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OuoACjTU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 678A21F000E4;
	Mon, 21 Dec 2026 17:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874281;
	bh=knblXzLpq7KbNOrtdDyXWE9r06BhFk53B+eNhKVj6hA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OuoACjTUZykn5Jmj9eil87U/NKF6G8EBbvJ3YyltM/RHSbZ9TJxbRDg2OUgetvMIW
	 IHPt34Jtl7twthUmTmSlkxn6k4sgqt9cJS8vyNfMjgUj1OMtUjles00WfIHL1ddYKF
	 sgtUKXM89v0Kjtci7oqdSGQIZWv/jlXkK3HErqeB63tUkaiRkTY62OH56LrDiZ57i0
	 DGq7iot0zT8uLwPZpuaU4anpgRtCt8BJloh4bo+ddD6RRBXfbexHG77LAL8FkLXcpG
	 UoGoGEWf/92ABBxHFi1VI5BPi2/Fjk2XO8RXsZdkch327ruV/ivtsbSadka2NGzlcm
	 FSqvPKhbOTpDQ==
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
Subject: [PATCH AUTOSEL 7.3] ASoC: mediatek: mt8186: Use devm_of_reserved_mem_device_init()
Date: Mon, 21 Dec 2026 11:58:13 -0500
Message-ID: <20261221171316.1184659-578-sashal@kernel.org>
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

[ Upstream commit 55be77e8a5fb677cb972c04598040590cf00edf4 ]

Use the devres-managed devm_of_reserved_mem_device_init() to ensure
the reserved memory region is released on device removal, fixing a
missing cleanup in the original code.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Link: https://patch.msgid.link/20260902194712.2003414-8-mukesh.ojha@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `55be77e8a5fb` to the checked-out v7.3.6 tree.** The MT8186
audio driver leaves its reserved DMA pool attached after unbind or a
later probe failure. On a Corsola board, a second probe of the same
device then gets `-EBUSY` when it tries to attach the pool and switches
to buffer preallocation. The one-line fix applies cleanly, its helper is
present locally, and the patched arm64 driver builds. I verified the
rebind behavior from source and the compiled board device tree. An on-
hardware bind/unbind test remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: mediatek: mt8186`. Action verb `Use`.
  The stated intent is to release the reserved-memory assignment when
  the audio device is removed.
- **1.2 Record:** The four trailers are `Signed-off-by: Mukesh Ojha
  <mukesh.ojha@oss.qualcomm.com>`, `Reviewed-by: Liviu Dudau
  <liviu.dudau@arm.com>`, `Link: https://patch.msgid.link/20260902194712
  .2003414-8-mukesh.ojha@oss.qualcomm.com`, and `Signed-off-by: Mark
  Brown <broonie@kernel.org>`. There is no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or stable `Cc` trailer. Phase 4 qualifies the
  scope of the review tag.
- **1.3 Record:** The author identifies a missing release on device
  removal. The message gives no affected version, user report, crash
  trace, or reproducer. The additional failed-probe and rebind
  consequences below come from the local code.
- **1.4 Record:** The subject reads like a helper conversion, but the
  old driver acquires a resource without arranging its release. This is
  a lifetime bug.

### Phase 2 — Diff and mechanism

- **2.1 Record:** One file, one hunk, `+1/−1`. The only function changed
  is `mt8186_afe_pcm_dev_probe()`. [MT8186 probe](/home/sasha/linux-
  cve/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c:2839)
- **2.2 Record:** Before the change, probe assigns the first `memory-
  region` with `of_reserved_mem_device_init()`. Afterward, the managed
  helper assigns the same region and registers a release callback on
  success. If initialization returns an error, the driver still sets
  `preallocate_buffers`. [Helper implementation](/home/sasha/linux-
  cve/drivers/of/of_reserved_mem.c:804)
- **2.3 Record:** Successful assignment allocates a `struct
  rmem_assigned_device` and links it into the OF assignment list.
  Release removes the entry, calls the pool’s device-release callback,
  and frees the entry. For the Corsola coherent pool, that callback
  clears `dev->dma_mem`. The leak is the per-device assignment and its
  bookkeeping. The physical pool stays reserved by design. [OF
  assignment and release](/home/sasha/linux-
  cve/drivers/of/of_reserved_mem.c:704) · [Coherent-pool
  callbacks](/home/sasha/linux-cve/kernel/dma/coherent.c:338)
- **2.4 Record:** The cleanup order is correct. The driver registers the
  ASoC component after attaching the pool, and devres releases in
  reverse order, so component teardown precedes pool detachment. The
  helper adds one small devres allocation. If it fails, the existing
  fallback handles the error. I found no competing MT8186 release that
  could cause double cleanup. [Devres release order](/home/sasha/linux-
  cve/drivers/base/devres.c:540) · [ASoC component
  cleanup](/home/sasha/linux-cve/sound/soc/soc-devres.c:12)

### Phase 3 — Git history and prerequisites

- **3.1 Record:** Blame identifies `ec4a10ca4a68`, “ASoC: mediatek: use
  reserved memory or enable buffer pre-allocation,” as the introduction
  of the unpaired call. Ancestry checks place it in the v6.17
  development cycle and confirm it is an ancestor of local `HEAD`.
- **3.2 Record:** There is no `Fixes` trailer to follow. I inspected
  `ec4a10ca4a68` directly. It added both the assignment and the
  fallback. The audio playback failures described in that older commit
  concerned MT8173 and MT8183 under memory pressure, so they do not
  establish a playback failure for this MT8186 bug.
- **3.3 Record:** Only `b5e0fc69e42b` and `6f3658d6ee73` subsequently
  changed this file in local history. They changed control access and
  PCM callback naming, respectively. The older remove-path fix
  `a93d2afd3f77` addressed clock teardown. None supplies the missing
  pool release.
- **3.4 Record:** Mukesh Ojha authored parallel MediaTek AFE
  conversions, including MT8173, MT8183, MT8188, and MT8195. The local
  ASoC maintainer entry names Liam Girdwood and Mark Brown. Brown signed
  this commit as committer. [ASoC maintainer entry](/home/sasha/linux-
  cve/MAINTAINERS:25662)
- **3.5 Record:** The one prerequisite is `b71ace1a003e`, which
  introduced and exported `devm_of_reserved_mem_device_init()`. It is an
  ancestor of local `HEAD`. The caller, declaration, implementation, and
  disabled-configuration stub are present. No sibling conversion is
  required. [Local header](/home/sasha/linux-
  cve/include/linux/of_reserved_mem.h:43) · [Exported
  implementation](/home/sasha/linux-
  cve/drivers/of/of_reserved_mem.c:837)

### Phase 4 — Mailing-list investigation

- **4.1 Record:** `b4 dig` matched the patch by patch ID. It appeared as
  35/42 in July and v2 7/12 in September. The one-line MT8186 change is
  the same in both postings. The v2 cover letter describes a rebase and
  carried review credit. V2 was the latest revision found. The retrieved
  thread contains no objection or stable nomination specific to 7/12.
  [July posting](https://marc.info/?l=openbmc&m=178329459904456&w=4) ·
  [September posting](https://patch.msgid.link/20260902194712.2003414-8-
  mukesh.ojha@oss.qualcomm.com)
- **4.2 Record:** `b4 dig -w` confirmed that Girdwood, Brown, the
  MediaTek maintainers, `linux-sound`, and `linux-mediatek` were
  included. **Dudau’s public review explicitly named the HDLCD, Komeda,
  and Mali-DP display drivers.** The committed trailer is genuine, but I
  could not verify a personal MT8186 review from him. Brown’s maintainer
  response expressly lists patch 7/12. [Dudau’s
  review](https://lists.infradead.org/pipermail/linux-
  mediatek/2026-July/109417.html) · [Brown’s
  response](https://lists.infradead.org/pipermail/linux-
  mediatek/2026-September/113608.html)
- **4.3 Record:** The commit link leads to the patch submission. The
  MediaTek archive search found series discussion and no separate MT8186
  incident report. User count, field frequency, and reporter-assessed
  severity are unverified.
- **4.4 Record:** The v2 series contains twelve driver conversions.
  Patch 10/12 touches the separate MT8186 SOF driver. Brown’s request to
  update an error message concerned that patch. Patch 7/12 can stand
  alone. [Series thread](https://lore-kernel.gnuweeb.org/linux-
  sound/df541310-cc36-497e-b3c9-5ad4f15ebfce%40sirena.org.uk/T/)
- **4.5 Record:** Direct lore requests returned HTTP 403 or 503. The
  stable-list mirror returned no results for the exact subject or for
  MT8186 with the helper name. I found no stable-specific technical
  objection or nomination and give that search result no weight in the
  verdict.

### Phase 5 — Call paths and reachability

- **5.1 Record:** `mt8186_afe_pcm_dev_probe()` is the sole modified
  function. The patch adds no function.
- **5.2 Record:** The only local reference to the function outside its
  definition is the platform driver’s `.probe` initializer. Platform
  matching recognizes `mediatek,mt8186-sound`, and `platform_probe()`
  invokes the callback during binding. [Driver
  registration](/home/sasha/linux-
  cve/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c:2982) · [Platform
  probe](/home/sasha/linux-cve/drivers/base/platform.c:1481)
- **5.3 Record:** After assigning the pool, probe can still fail during
  register mapping, clock setup, IRQ setup, or component registration.
  Driver core calls `device_unbind_cleanup()` after a failed probe and
  during normal detach. Both paths therefore execute the new devres
  callback. [Probe error paths](/home/sasha/linux-
  cve/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c:2845) · [Driver-core
  cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594)
- **5.4 Record:** Automatic platform binding reaches the probe.
  Userspace can also request driver bind and unbind through owner-write-
  only sysfs attributes, mode `0200`. The affected function is a device-
  lifecycle callback. I found no direct unprivileged PCM operation that
  invokes it. [Bind and unbind handlers](/home/sasha/linux-
  cve/drivers/base/bus.c:235)
- **5.5 Record:** Local MT8183 and MT8192 drivers already pair the same
  assignment with an explicit devres cleanup action. Commits
  `bee65e00c092` and `965e17ae6751` fixed those drivers and both
  identify `ec4a10ca4a68` as the origin. They provide a direct
  comparison for the intended MT8186 lifetime. [MT8183
  cleanup](/home/sasha/linux-cve/sound/soc/mediatek/mt8183/mt8183-afe-
  pcm.c:798) · [MT8192 cleanup](/home/sasha/linux-
  cve/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c:2192)

### Phase 6 — Applicability to the checkout

- **6.1 Record:** `git describe HEAD` reports `v7.3.6`, at
  `1a0388846138`. The local driver calls the unmanaged initializer at
  line 2839 and has no reserved-memory release action or `.remove`
  callback. [Local call site](/home/sasha/linux-
  cve/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c:2839)
- **6.2 Record:** The entire driver file at local `HEAD` has the same
  Git blob as the candidate’s parent, `44a521c3a610`. `git apply
  --check` passed without adjustments. In a disposable checkout of this
  exact `HEAD`, the patched arm64 AFE object and OF helper object
  compiled, and the complete AFE relocatable object linked.
- **6.3 Record:** Path-limited history and a search of the MT8186 driver
  found no equivalent local fix. The sibling cleanups operate on their
  own devices.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in the requested classification. The
  change is confined to the MediaTek MT8186 ASoC audio front end.
  `CONFIG_SND_SOC_MT8186` controls the driver.
  [Kconfig](/home/sasha/linux-cve/sound/soc/mediatek/Kconfig:187)
- **7.2 Record:** The last 20 local MediaTek ASoC commits show active
  work on probe, clock, IRQ, and runtime-PM error handling. The MT8186
  file’s own history establishes the age of this particular bug.

### Phase 8 — Impact and risk

- **8.1 Record:** The affected population is MT8186 systems whose audio
  front end successfully attaches a reserved-memory pool. I built the
  Google Starmie SKU0 device tree and checked the compiled phandles. Its
  enabled audio controller points to the 1 MiB `shared-dma-pool`
  declared by Corsola. [Board pool](/home/sasha/linux-
  cve/arch/arm64/boot/dts/mediatek/mt8186-corsola.dtsi:169) · [AFE
  connection](/home/sasha/linux-
  cve/arch/arm64/boot/dts/mediatek/mt8186-corsola.dtsi:324)
- **8.2 Record:** The trigger is a successful pool assignment followed
  by unbind or a later probe failure. On rebind of the same device,
  `dma_assign_coherent_memory()` sees the surviving `dev->dma_mem` and
  returns `-EBUSY`. The driver then enables preallocation, and
  `mtk_afe_pcm_new()` requests the maximum buffer size up front. This
  follows directly from the code and requires no timing race. [DMA
  assignment check](/home/sasha/linux-cve/kernel/dma/coherent.c:87) ·
  [PCM preallocation](/home/sasha/linux-
  cve/sound/soc/mediatek/common/mtk-afe-platform-driver.c:136)
- **8.3 Record:** **MEDIUM.** The confirmed consequences are a retained
  assignment record, stale device attachment, and incorrect buffer
  policy on reprobe. A crash, security impact, or loss of playback on
  MT8186 remains unverified.
- **8.4 Record:** **Moderate benefit, low regression risk.** The fix
  restores correct behavior for both teardown paths on a board
  configuration present in this tree. It changes one call, uses the
  existing release order, and preserves the driver’s fallback. The
  additional devres allocation is the identifiable cost.

### Phase 9 — Stable decision

- **9.1 Record:** Evidence for backporting is the demonstrated lifetime
  mismatch, concrete reprobe consequence, matching sibling fixes,
  existing prerequisite, clean application, and successful arm64 build.
  The limitations are platform-specific impact, unknown field frequency,
  and lack of a hardware runtime test. None changes the verified
  ownership error.
- **9.2 Record:** Applying the requested checklist to this checkout
  gives the following results. [Local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:8)

| Criterion | Result | Basis |
|---|---|---|
| 1. Obviously correct and tested | PASS | Acquisition and release match
on both teardown paths. Patched arm64 code build-tested. Hardware
runtime testing is unverified. |
| 2. Fixes a real bug affecting users | PASS | A shipping-board device-
tree configuration reaches the unpaired assignment and the incorrect
reprobe fallback. |
| 3. Important issue | PASS | Persistent driver state survives teardown
and changes the next probe’s DMA-buffer policy. Severity is medium. |
| 4. Small and contained | PASS | One call replacement, `+1/−1`, in one
driver. |
| 5. No new feature or API | PASS | Uses an existing exported helper. |
| 6. Applies to the local tree | PASS | Identical preimage, successful
apply check, and successful patched build. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  resource-lifetime fix.
- **9.4 Record:** Recommend backporting this commit by itself to the
  checked-out tree.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Located the exact upstream subject by path-limited `git log`. `git
show --format=fuller` confirmed the hash, author, committer, body, and
four trailers. |
| 2 | `git show --numstat --patch` confirmed the single replacement.
Read the full probe, OF initializer and release routine, coherent-pool
callbacks, ASoC component release, and reverse-order devres walk. |
| 3 | Scoped `git blame`, `git show`, file and author logs, symbol
history, and `git merge-base --is-ancestor` identified the introduction
and prerequisite. The introducing commit is outside v6.16, present in
v6.17-rc1 and v6.17, and ancestral to local `HEAD`. Checked
`MAINTAINERS` and the intervening file changes. |
| 4 | Ran `b4 dig` by hash, `-a`, `-w`, and `-m`. The revision lookup
initially hit HTTP 503 and succeeded on retry. Read the saved v2 thread,
July review, and archive searches. Direct lore access was intermittent.
The stable mirror returned no exact match. |
| 5 | Semcode was unavailable. `git grep`, `rg`, and source inspection
verified the platform callback, probe failures, driver-core cleanup,
sysfs permissions, PCM policy, and sibling cleanup actions. |
| 6 | `git describe`, Makefile version fields, and `git rev-parse`
verified v7.3.6 and the matching file blobs. `git apply --check` passed.
Cross-compiled with `CONFIG_SND_SOC_MT8186=m` and
`CONFIG_OF_RESERVED_MEM=y`. `nm` confirmed the driver references the
symbol defined by the OF object. Temporary-space and sparse-checkout
build issues were resolved before the successful builds. The reviewed
checkout’s driver file still matches `HEAD`. |
| 7 | Read the driver Kconfig and Makefile, ASoC maintainer entry, and
the last 20 path-limited subsystem commits. |
| 8 | Built and decompiled the Starmie SKU0 DTB. The enabled audio
controller’s `memory-region` phandle matched the coherent pool. Traced
attachment, `-EBUSY`, preallocation, and release in local source.
**Unverified:** hardware bind/unbind execution, field frequency,
affected-user count, and playback failure. |
| 9 | Read the checkout’s stable rules, confirmed the commit is in
upstream history, and assessed the six criteria using the local code and
build results. |

**YES**

 sound/soc/mediatek/mt8186/mt8186-afe-pcm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c b/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c
index 44a521c3a6104..60576f885acdb 100644
--- a/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c
+++ b/sound/soc/mediatek/mt8186/mt8186-afe-pcm.c
@@ -2836,7 +2836,7 @@ static int mt8186_afe_pcm_dev_probe(struct platform_device *pdev)
 	afe_priv = afe->platform_priv;
 	afe->dev = &pdev->dev;
 
-	ret = of_reserved_mem_device_init(dev);
+	ret = devm_of_reserved_mem_device_init(dev);
 	if (ret) {
 		dev_info(dev, "no reserved memory found, pre-allocating buffers instead\n");
 		afe->preallocate_buffers = true;
-- 
2.53.0

