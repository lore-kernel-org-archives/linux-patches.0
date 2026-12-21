Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797875283;
	b=0sNBNlcmHXGIasvX9Eze23NK+C6OicAR+phCUUZT/mPcncaDxiiLN3HU3dzBygGtoL5Q
	 WQiFeR/a0alo7c2VhhxM4mMQ0+Zng+QapnNsEdvrMqb8YUkAtNYKXSn7k5NweXBFe86OA
	 DZBDuYz3L9JJlbKdRlgRDho/OgEVo0NWFuC7lz6NLpCOY4z1HtVI8sCksrqFIhA7Fah0w
	 A7QOuo9yrwexUoYkdopDwq8tG+rsps5kuBE9Hq5bK8FOJgKTtVeVjM/CehI+ReImIYC22
	 usnyJjpP30Tb7afR9VXAAKDi4b0Dbw5RfumqNAbkjViV7m9QIiOUTymuZOCxyQfxlfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797875283;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-stable:
	 X-Patchwork-Hint:X-stable-base:Content-Transfer-Encoding;
	bh=RfctOxao90nu/tWuvog51JyjcbHh2LnhY/MxLQ3YVfE=;
	b=wPhW5xdE+TwPfr+uBYQTP2VQEcp2wfeOF2Ioxs7lLFikPklbUA+HfvUeDSpGw1Pf2C9B
	 GTJkXSIFKe9WsxRtbPYjj3UcHUIJ9DpJfaQMS7gI7l3YR64qv9gc/u77tc7bvBH6THEuN
	 oOgG/71p5LW2tRDa2xs9mgieyaTYa+aPcTyePElEJ8Y3LHtoTVZ64w7KbDLvYfjNX+f4W
	 cfJiwikYFBhgx9CjPkSEzBjPtxo2vTuWXEQVy+QmNir7oT9cB3O25OZ8Zt+XssTgeOxAa
	 jEw6ZEIxstPhYlfpqBXMsUBQJodd4KI8UbK/anjaon8NOekakG51VjJBytKF0twZ5eg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i035GeCY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94F5C60D467F;
	Mon, 21 Dec 2026 17:48:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i035GeCY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB6251F000E8;
	Mon, 21 Dec 2026 17:48:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797875283;
	bh=RfctOxao90nu/tWuvog51JyjcbHh2LnhY/MxLQ3YVfE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i035GeCYAl41jNhyo1dyyI1hUA9GEIRNQpmegFHKvTDP3yZqVfJogbnm8idK1eJbK
	 Bld403EJDubd6/iTqi6jL8NI9xz6/DRjFOx6CZR+GXxGIEkW7Xnb/78FRglhW50cNY
	 dn7QbqvUSqG9DNpiCWAPtFOmpPSFhDCPapMATeYHjO4xYyOjMkVVj0o0LXOhSMY2BK
	 GrVlcU+5wYUsehVJVktSFSDJ/Jeh0MKO6wZbp/rhiqETb9CHdCbgKsxNmfEhHkibk3
	 nS4y55+dgSedWEHDebDUnz+pMuugvB4apkNDWcn8Ze0QWfQGZ0f0PqEqt38WpilQH7
	 SIeOA6hCRwo4A==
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
	orsonzhai@gmail.com,
	zhang.lyra@gmail.com,
	alsa-devel@alsa-project.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] ASoC: sprd: Use devm_of_reserved_mem_device_init()
Date: Mon, 21 Dec 2026 12:07:30 -0500
Message-ID: <20261221171316.1184659-1135-sashal@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
X-stable: review
X-Patchwork-Hint: Ignore
X-stable-base: Linux 7.3.10
Content-Transfer-Encoding: 8bit

From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>

[ Upstream commit e88fd9fe81d729992e270c055bf108a48ec52dea ]

Use the devres-managed devm_of_reserved_mem_device_init() to ensure
the reserved memory region is released on device removal, fixing a
missing cleanup — the driver has no remove function. Also drop the
now-unused local variable np.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Link: https://patch.msgid.link/20260902194712.2003414-13-mukesh.ojha@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `e88fd9fe81d7` to the checked-out Linux v7.3.6 tree.** A
successful Spreadtrum audio probe creates a reserved-memory assignment
that survives driver unbind. The same assignment leaks if audio
component registration fails later in probe. With a coherent DMA pool,
the stale assignment can make the next probe warn because the pool is
still attached. The patch applies cleanly, and v7.3.6 already provides
the managed helper it needs.

## Phase 1 — Commit message

- **1.1 Record:** `ASoC: sprd` is the subsystem prefix. The verb is
  “Use.” The stated intent is to release the audio platform device’s
  reserved-memory assignment on removal.
- **1.2 Record:** The complete trailers are `Signed-off-by: Mukesh Ojha
  <mukesh.ojha@oss.qualcomm.com>`, `Reviewed-by: Liviu Dudau
  <liviu.dudau@arm.com>`, `Link: https://patch.msgid.link/20260902194712
  .2003414-13-mukesh.ojha@oss.qualcomm.com`, and `Signed-off-by: Mark
  Brown <broonie@kernel.org>`. There is no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or stable `Cc` trailer. The scope of Dudau’s
  public review is qualified in phase 4.
- **1.3 Record:** The author identifies an unmatched initialization call
  and the absence of a remove callback. The message gives no affected
  version, user report, crash trace, or reproduction procedure.
  [Original submission](https://patch.msgid.link/20260902194712.2003414-
  13-mukesh.ojha@oss.qualcomm.com)
- **1.4 Record:** The API-conversion subject understates the change. The
  body explicitly identifies a cleanup bug, and the local code confirms
  that a successful assignment allocates persistent bookkeeping.

## Phase 2 — Diff

- **2.1 Record:** One hunk changes `sprd_soc_platform_probe()` in
  `sound/soc/sprd/sprd-pcm-dma.c`, with **1 insertion and 2 deletions**.
- **2.2 Record:** The old probe passes `pdev->dev.of_node` and index `0`
  to `of_reserved_mem_device_init_by_idx()`. The new probe calls
  `devm_of_reserved_mem_device_init()`, which uses the same node and
  index and registers a release callback on success. The local `np`
  becomes unnecessary. Both versions warn on initialization failure,
  continue to component registration, and return its result. [Local
  probe](/home/sasha/linux-cve/sound/soc/sprd/sprd-pcm-dma.c:460) ·
  [Managed helper](/home/sasha/linux-
  cve/drivers/of/of_reserved_mem.c:804)
- **2.3 Record:** This is a resource-lifetime bug. Successful assignment
  allocates an `rmem_assigned_device` and puts it on a global list.
  Release removes the device’s entries, calls each provider’s release
  operation when present, and frees the records. The established leak is
  the assignment record and attached provider state.
  [Assignment](/home/sasha/linux-cve/drivers/of/of_reserved_mem.c:704) ·
  [Release](/home/sasha/linux-cve/drivers/of/of_reserved_mem.c:778)
- **2.4 Record:** Cleanup order is correct. The probe registers the
  audio component after the memory assignment, and devres runs callbacks
  in reverse order. The component therefore unregisters before the pool
  detaches. The helper adds one small allocation that can fail with
  `-ENOMEM`, in which case the driver takes its existing warning-and-
  continue path. [Component registration](/home/sasha/linux-
  cve/sound/soc/soc-devres.c:29) · [Devres release
  order](/home/sasha/linux-cve/drivers/base/devres.c:540)

## Phase 3 — Git history

- **3.1 Record:** Blame identifies Baolin Wang’s `1587a061ef56` (“ASoC:
  sprd: Add reserved DMA memory support”) as the introduction of the
  unmatched call. Ancestry checks place it after v5.1 and in v5.2-rc1,
  v5.2, and local `HEAD`. Its first mainline release was **v5.2**.
- **3.2 Record:** There is no `Fixes` trailer to follow. I inspected the
  blame-identified commit directly. It added the assignment to provide a
  shared pool for audio DMA buffers. The subsequent local file history
  contains no matching release.
- **3.3 Record:** The relevant intervening changes include
  `ba447289fd06`, which converted PCM buffer allocation, and
  `595201d39108`, which removed redundant error messages. Neither
  releases the OF assignment. The candidate was submitted in a series
  but is independently applicable.
- **3.4 Record:** Mukesh Ojha authored parallel conversions in MediaTek
  and SOF audio drivers and signed off on the OF helper. The local ASoC
  maintainer entry names Liam Girdwood and Mark Brown. Brown signed off
  on this commit. [MAINTAINERS](/home/sasha/linux-cve/MAINTAINERS:25662)
- **3.5 Record:** The prerequisite is `b71ace1a003e` (“of: reserved_mem:
  Introduce devres-managed initialization function”). It is an ancestor
  of local `HEAD`. The tree contains the declaration, GPL export, and
  configuration-disabled stub. No other series patch is required.

## Phase 4 — Mailing lists

- **4.1 Record:** `b4 dig` matched the upstream patch by patch ID. It
  found v1 as patch 42/42 and v2 as patch 12/12. Mark Brown’s v1
  feedback concerned splitting the broad conversion series and landing
  the helper first. V2 was rebased. Brown’s v2 reply identifies the
  exact Spreadtrum commit. I found no later revision or Spreadtrum-
  specific objection in the retrieved discussion. [V1
  patch](https://marc.info/?l=openbmc&m=178329450504389&w=2) · [V1 feedb
  ack](https://lore.kernel.org/all/ceeca378-3c76-4b2c-81b4-
  0ff1bb1e99be@sirena.org.uk/) · [V2 cover
  letter](https://lists.openwall.net/linux-kernel/2026/09/02/2774)
- **4.2 Record:** `b4 dig -w` confirmed that both ASoC maintainers,
  Spreadtrum binding maintainers Orson Zhai, Baolin Wang and Chunyan
  Zhang, and `linux-sound` were included. **Dudau’s archived review
  explicitly names HDLCD, Komeda and Mali-DP.** I found no separate
  Spreadtrum review from him and give that trailer no driver-specific
  weight. [Dudau’s
  reply](https://lore.kernel.org/all/akzliqtjZVwNw594@e142607/) ·
  [Spreadtrum binding maintainers](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/sound/sprd,pcm-platform.yaml:9)
- **4.3 Record:** The commit link leads to the patch submission. The
  thread and targeted archive searches supplied no affected-user count,
  hardware test, or independent bug report.
- **4.4 Record:** The other eleven v2 patches change other audio
  drivers. Review comments on two sibling patches concerned an error
  message and subject wording. Neither requires a change to the
  Spreadtrum patch. [Series and file
  inventory](https://lists.openwall.net/linux-kernel/2026/09/02/2774)
- **4.5 Record:** Stable-list searches returned no matching discussion
  of this conversion or the underlying cleanup bug. Direct archive
  access was intermittent, so this establishes only what the searches
  found.

## Phase 5 — Code semantics and reachability

- **5.1 Record:** `sprd_soc_platform_probe()` is the only modified
  function. The patch adds no function.
- **5.2 Record:** The sole driver reference installs it as
  `sprd_pcm_driver.probe`. The platform bus invokes it for a matching
  device. Its execution context is driver binding, outside the PCM
  playback and interrupt paths. [Driver registration](/home/sasha/linux-
  cve/sound/soc/sprd/sprd-pcm-dma.c:476) · [Platform
  probe](/home/sasha/linux-cve/drivers/base/platform.c:1481)
- **5.3 Record:** The probe calls reserved-memory initialization,
  conditionally warns, then calls `devm_snd_soc_register_component()`.
  That last call can fail after the memory assignment succeeds. The
  driver core reaches `device_unbind_cleanup()` on both probe failure
  and detach, and that function runs devres. [Probe
  failure](/home/sasha/linux-cve/drivers/base/dd.c:764) ·
  [Detach](/home/sasha/linux-cve/drivers/base/dd.c:1357) · [Common
  cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594)
- **5.4 Record:** Userspace can request detach through the owner-write-
  only sysfs `unbind` attribute. Its handler calls
  `device_driver_detach()`. The platform remove wrapper invokes a driver
  callback only if one exists, and this driver supplies none. No
  ordinary PCM operation or unprivileged trigger was established. [Sysfs
  handler and mode](/home/sasha/linux-cve/drivers/base/bus.c:235) ·
  [Platform remove](/home/sasha/linux-cve/drivers/base/platform.c:1519)
- **5.5 Record:** Spreadtrum has no second cleanup site. A local sibling
  driver, MediaTek MT8183, explicitly registers
  `of_reserved_mem_device_release()` as a devres action after successful
  initialization. [MT8183 implementation](/home/sasha/linux-
  cve/sound/soc/mediatek/mt8183/mt8183-afe-pcm.c:798)

## Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, at
  `1a0388846138`. The unmatched call is present at [sprd-pcm-
  dma.c:465](/home/sasha/linux-cve/sound/soc/sprd/sprd-pcm-dma.c:465).
- **6.2 Record:** `git apply --check` succeeded. The local driver file
  is byte-identical to the candidate’s parent blob. Applying the patch
  to an isolated copy produced the exact upstream result blob,
  `2d5ffbe17e814`. The patched driver and OF implementation both
  compiled for arm64 with `CONFIG_ARCH_SPRD=y`, `CONFIG_SND_SOC_SPRD=m`,
  and `CONFIG_OF_RESERVED_MEM=y`.
- **6.3 Record:** The local probe, driver callbacks, platform DMA
  cleanup, and path-limited history show no equivalent repair. The
  earlier managed PCM-buffer conversion handles a different allocation.

## Phase 7 — Subsystem

- **7.1 Record:** **PERIPHERAL**, in the requested classification. The
  changed code belongs to the Spreadtrum ASoC PCM DMA platform driver.
  Its Kconfig option is `CONFIG_SND_SOC_SPRD`.
  [Kconfig](/home/sasha/linux-cve/sound/soc/sprd/Kconfig:4)
- **7.2 Record:** The driver directory receives periodic maintenance.
  Its local history includes 2026 fixes for compressed-buffer sizing and
  probe diagnostics. Blame still attributes this assignment to its
  original 2019 commit.

## Phase 8 — Impact and risk

- **8.1 Record:** The affected population is systems using this driver
  that successfully attach a reserved-memory region. I found no
  `sprd,pcm-platform` node in the in-tree board DTS/DTSI files. The
  binding example omits `memory-region`, so it cannot establish which
  shipping boards exercise this path. [Binding
  example](/home/sasha/linux-
  cve/Documentation/devicetree/bindings/sound/sprd,pcm-platform.yaml:41)
- **8.2 Record:** The trigger is successful assignment followed by
  unbind or later probe failure. It requires no race. A missing region
  takes the warning path before an assignment record is created.
- **8.3 Record:** **MEDIUM severity.** The old code leaves kernel
  bookkeeping and provider state attached. With a coherent pool, rebind
  of the same device can get `-EBUSY` because `dev->dma_mem` is still
  set, producing the driver’s warning. With a CMA pool, another
  successful initialization can add another record. A crash, loss of
  audio, or exhaustion of the entire reserved region was not verified.
  [Coherent-pool busy check](/home/sasha/linux-
  cve/kernel/dma/coherent.c:87) · [Coherent-pool
  release](/home/sasha/linux-cve/kernel/dma/coherent.c:358) · [CMA
  callbacks](/home/sasha/linux-cve/kernel/dma/contiguous.c:493)
- **8.4 Record:** **Moderate benefit, low regression risk.** The patch
  restores the resource lifetime on two concrete paths. It changes one
  call in probe, preserves the region selection and warning policy, and
  has the prerequisite already available locally.

## Phase 9 — Synthesis

- **9.1 Record:** The evidence for backporting is the unmatched
  allocation, the provider-specific rebind consequence, correct teardown
  order, clean application, and successful targeted tests. The
  limitations are narrow hardware exposure, one additional devres
  allocation, and lack of a hardware runtime result. The deployed-board
  population remains unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](/home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:10)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Verified callback order, arm64
  compilation, and six mocked probe/teardown cases. |
  | Fixes a real bug | PASS | A successful assignment creates a list
  entry that the old teardown leaves behind. |
  | Important issue | PASS | Persistent resource leak and a concrete
  coherent-pool reassignment failure. |
  | Small and contained | PASS | One function, one insertion, two
  deletions. |
  | No new feature or API | PASS | The driver adopts an existing
  exported helper. |
  | Applies to this tree | PASS | Exact preimage match, clean apply
  check, and successful compilation. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver resource-leak fix.
- **9.4 Record:** Backport the commit unchanged to the checked-out tree.

## Verification

- **Phase 1:** Located the upstream object on `origin/master`, confirmed
  ancestry there, and compared its subject, body, and trailers with the
  supplied candidate.
- **Phase 2:** Inspected `git show --numstat --patch`, both OF
  initialization APIs, the assignment list, the release routine, the
  ASoC devres wrapper, and reverse-order callback execution.
- **Phase 3:** Ran bounded blame, inspected `1587a061ef56` and
  `b71ace1a003e`, checked ancestry with `git merge-base --is-ancestor`,
  and reviewed file-, directory-, and author-limited history.
- **Phase 4:** Ran `b4 dig` in match, revision, recipient, and mbox
  modes. The initial lookup returned HTTP 503. A retry found the patch.
  I read the 16-message v2 thread and relevant v1 replies. Direct web
  requests also encountered access errors. Mailing-list mirrors and
  `lei` searches supplied the additional results reported above.
- **Phase 5:** Semcode was unavailable. Source searches and direct reads
  traced the platform callback, sysfs detach, probe-failure cleanup,
  devres release, provider callbacks, and MT8183 comparison.
- **Phase 6:** Checked the release tag and Makefile version, compared
  Git blobs, ran `git apply --check`, cross-compiled both objects, and
  used `nm` to confirm that the driver references the symbol defined by
  the OF object.
- **Phase 7:** Checked the driver Kconfig, Makefile, maintainer entry,
  binding, and last 20 directory commits.
- **Phase 8:** Checked the coherent and CMA provider implementations,
  sysfs permissions, and board DTS/DTSI files. A host harness using the
  patched probe and actual managed-wrapper bodies passed normal
  teardown, rebind, component-registration failure, absent region, and
  both devres-allocation failure cases. The harness mocked the providers
  and devres machinery.
- **Phase 9:** Compared those results with the local stable rules.
  **Unverified:** execution on Spreadtrum hardware, field incidence, and
  any separate driver-specific test or review by Dudau. The decision
  rests on the local code and verified backport behavior.

**YES**

 sound/soc/sprd/sprd-pcm-dma.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/sound/soc/sprd/sprd-pcm-dma.c b/sound/soc/sprd/sprd-pcm-dma.c
index f509a4601de25..2d5ffbe17e814 100644
--- a/sound/soc/sprd/sprd-pcm-dma.c
+++ b/sound/soc/sprd/sprd-pcm-dma.c
@@ -459,10 +459,9 @@ static const struct snd_soc_component_driver sprd_soc_component = {
 
 static int sprd_soc_platform_probe(struct platform_device *pdev)
 {
-	struct device_node *np = pdev->dev.of_node;
 	int ret;
 
-	ret = of_reserved_mem_device_init_by_idx(&pdev->dev, np, 0);
+	ret = devm_of_reserved_mem_device_init(&pdev->dev);
 	if (ret)
 		dev_warn(&pdev->dev,
 			 "no reserved DMA memory for audio platform device\n");
-- 
2.53.0

