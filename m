Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874886;
	b=ZTC+p6/QAmILCJ/V3oPL+aazY12hcwiZOe9ow1LRUSdpGfZ0rFlAv3cA67QhxlOFPYUb
	 LdY6meiotH23RGM6UdnAccVI2b3OugHUAmiwyckVq+4fDq03Ey/j/5P7mzZ9Yk8nyL67T
	 zQNfQXfvqTpEFGz45S2/vZPpn5y+oqwBtkXzdVxuQochIIt5x506pY722HqO8e6pI/8wZ
	 xQ5q5TJE0rf24Xq4wX98an42zg5ytpgf8ontVO76BW9ucbOqPB6XyM+5tmqFpBApktl8T
	 VVnt6RXn/UuFENMPYsVZyMBjDAufExdioc75btDehISUYFpwD/lsEiOmu4Q4DzF0LzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874886;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=p106KcpDHY99ve6DTmJyoezsPKltYocSte0nhiG50Z8=;
	b=AoM5N1y4Elb2cMhkqaoE30/8PRGae/lZH8LtDdgnDbCiEqzPuMkl8rsls0hSGNm9DNCV
	 mEJcDLb4MsVZBlmHL+oXtja0xHnFEXyUAEcmUt30L3NIoeHkQxmh+qKW7ReDIpcp8kWEV
	 WKZMAfD4oYKWbvse4e00t6KZwzCQPFlojsv5GyHusnfoB0+Vp8DBHUOq/CcaigTaGBrEW
	 oS6xvgJZvME2fBA9wczvzvuDFatOqZi31n2AOgM9sIXVa/tPi+ddJ8LzbvodoQOjjyQme
	 FXnB22vPRhYJMtAkrua7CouLRsmnFXjUo58c6gUNOyp4AjEZYLyRpMlLskwzlZnph+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cwl1rgxW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B58615AEAD;
	Mon, 21 Dec 2026 17:41:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cwl1rgxW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9421F000D9;
	Mon, 21 Dec 2026 17:41:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874886;
	bh=p106KcpDHY99ve6DTmJyoezsPKltYocSte0nhiG50Z8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Cwl1rgxW9PXr1epA7JCzJNuy8y34fCR2rkYujUpMoJBsEtS0WVb2koMdG9CuxRSFb
	 t9hxTuaMWIoqxfDGF+jxV3dHjEM2nV6cEND5S4xajUSL2jJjmuHKB0vw8MmFIKYZWq
	 +tNgxTC8FOpmvVw1EoBGd0OzElFbddjUcBjGQ9x08IV7vG5JgmS+85DxpPrQePYujr
	 Q4TjtUpPU7DZU7LIbhyOk3Oqrvo3PDbRXX1NYHfKlyi46kvXgTeKg9Yte4P8tIQ2lB
	 q1vA1tT3V4fhWEtbeaJ5J1PWFR2POmarehCXtXgyuo/aeFXltqdTX25EnlXMe2cUne
	 Ti/Y3JH8JIClQ==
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
Subject: [PATCH AUTOSEL 7.3] ASoC: mediatek: mt8188: Use devm_of_reserved_mem_device_init()
Date: Mon, 21 Dec 2026 12:03:53 -0500
Message-ID: <20261221171316.1184659-918-sashal@kernel.org>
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

[ Upstream commit 3167f3ca6c77f51c4e9debc301fd59d1b88df276 ]

Use the devres-managed devm_of_reserved_mem_device_init() to ensure
the reserved memory region is released on device removal, fixing a
missing cleanup in the original code.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Link: https://patch.msgid.link/20260902194712.2003414-9-mukesh.ojha@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `3167f3ca6c77` to the checked-out **v7.3.6** tree. The MT8188
audio driver acquires a reserved-memory assignment during probe and
leaves it attached after unbind or a later probe failure. On Geralt,
which assigns a coherent DMA pool to this driver, a subsequent probe of
the same device can receive `-EBUSY` when it tries to attach the pool
again. The one-line fix applies cleanly, and both the patched driver
object and the existing helper compiled for arm64. Hardware runtime
testing remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | `ASoC: mediatek: mt8188:` · **Use** · Switch the audio
front-end probe to managed reserved-memory initialization. |
| 1.2 Tags | `Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>`
· `Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>` · `Signed-off-by:
Mark Brown <broonie@kernel.org>` · `Link:` [original submission](https:/
/patch.msgid.link/20260902194712.2003414-9-
mukesh.ojha@oss.qualcomm.com). The commit has no `Fixes`, `Reported-by`,
`Tested-by`, `Acked-by`, or stable `Cc` trailer. |
| 1.3 Body | The author identifies missing cleanup on device removal.
The message gives no affected version, crash trace, reproducer, or
observed audio failure. |
| 1.4 Hidden fix | The subject reads like an API conversion, but the
original driver has no release operation. The replacement adds teardown
behavior. |

### Phase 2 — Diff and fix quality

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, one function, one insertion and one deletion
in [mt8188_afe_pcm_dev_probe()](/home/sasha/linux-
cve/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c:3207). |
| 2.2 Before and after | The old call assigns DT memory region index
zero. The new call assigns the same region and registers a devres
release action on success. Both paths log an assignment error at debug
level and continue probing. |
| 2.3 Mechanism | Successful assignment allocates an
`rmem_assigned_device` and links it into the OF global list. Release
removes the entry, invokes the provider’s release callback, and frees
the entry. For Geralt’s coherent pool, the callback clears
`dev->dma_mem`. The physical carveout stays reserved. [OF assignment and
release](/home/sasha/linux-cve/drivers/of/of_reserved_mem.c:704) ·
[Coherent DMA provider](/home/sasha/linux-cve/kernel/dma/coherent.c:338)
|
| 2.4 Quality and risk | The driver acquires the assignment before its
other managed resources, so reverse-order teardown releases those
resources first. The helper adds one small allocation that can fail with
`-ENOMEM`. With reserved-memory support disabled, the debug errno
changes from `-ENOSYS` to `-EOPNOTSUPP`. Neither error aborts this
probe. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `fd9965235099` added the unmanaged call for audio DMA. It
is an ancestor of `v6.6-rc1` and local `HEAD`, and is absent from
`v6.5`. Its first mainline release was v6.6. |
| 3.2 Introducing commit | There is no `Fixes` trailer to follow. I
inspected the blame-identified commit directly. It introduced DT
`memory-region` support without adding a matching release. |
| 3.3 File history | `fd67a7a1a22c`, an earlier MT8188 removal fix,
corrected **clock** teardown order. More recent runtime-resume and PCM
startup changes also leave reserved-memory ownership untouched. |
| 3.4 Author | Mukesh Ojha contributed the related MediaTek driver
conversions and signed off the OF helper. The local `MAINTAINERS` entry
lists Liam Girdwood and Mark Brown for ASoC. Brown committed this patch.
|
| 3.5 Prerequisites | `b71ace1a003e` introduced
`devm_of_reserved_mem_device_init()` and is an ancestor of local `HEAD`.
The declaration, GPL export, implementation, and disabled-config stub
are present. No sibling driver conversion is required. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and revisions | `b4` identified the July v1 conversion,
patch 36/42, and the September v2 ASoC submission, patch 8/12. The v2
cover reports a rebase. The retrieved thread contains no direct
objection to 8/12. Brown’s requested changes concerned patches 5 and 10.
[v1 thread](https://lore-kernel.gnuweeb.org/openbmc/20260703193855.11061
9-1-mukesh.ojha%40oss.qualcomm.com/T/) · [v2 thread](https://lore-
kernel.gnuweeb.org/linux-
sound/df541310-cc36-497e-b3c9-5ad4f15ebfce%40sirena.org.uk/T/) |
| 4.2 Review | `b4 dig -w` confirmed that the recipients included Brown,
Girdwood, the MediaTek maintainers, `linux-sound`, and `linux-mediatek`.
Although the commit credits Liviu Dudau, his archived review explicitly
covers three DRM drivers. I could not verify a separate MT8188
endorsement from him. [Dudau’s
review](https://lists.infradead.org/pipermail/linux-
mediatek/2026-July/109417.html) |
| 4.3 Bug report | The commit links to the patch submission. I found no
separate MT8188 incident report, reproducer, affected-user count, or
hardware test result. |
| 4.4 Series | Brown’s upstream reply identifies 8/12 by commit
`3167f3ca6c77`. The other patches convert separate drivers. [Maintainer
reply](https://lists.infradead.org/pipermail/linux-
mediatek/2026-September/113608.html) |
| 4.5 Stable discussion | Direct lore searches returned access errors.
The stable archive mirror returned no match for MT8188 plus the helper
name. A broader query found unrelated SCP memory-region changes. I found
no stable-specific nomination or technical objection for this fix. |

### Phase 5 — Call paths and reachability

| Step | Record: |
|---|---|
| 5.1 Changed function | `mt8188_afe_pcm_dev_probe()` is the sole
modified function. |
| 5.2 Callers | The driver registers it as its platform `.probe`
callback for `mediatek,mt8188-afe`. The driver core reaches it through
`really_probe()` → `call_driver_probe()` → `platform_probe()`. [Driver
registration](/home/sasha/linux-
cve/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c:3400) |
| 5.3 Callees | The managed helper calls the existing OF initializer and
registers the release with `devres_add()`. Probe failure and driver
detach both reach `device_unbind_cleanup()` → `devres_release_all()`.
[Managed helper](/home/sasha/linux-cve/drivers/of/of_reserved_mem.c:799)
· [Driver-core cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594) |
| 5.4 Reachability | A successful assignment followed by a DMA-mask,
allocation, reset, or other later probe failure reaches the affected
unwind. Normal driver unbind also reaches it. An administrator can
initiate detach and rebind through owner-writable sysfs attributes.
[Bind and unbind handlers](/home/sasha/linux-cve/drivers/base/bus.c:235)
|
| 5.5 Sibling patterns | The local MT8192 driver already pairs
successful initialization with a devres release action. The MT8188
driver has no equivalent action or `.remove` callback. [MT8192
cleanup](/home/sasha/linux-cve/sound/soc/mediatek/mt8192/mt8192-afe-
pcm.c:2192) |

### Phase 6 — Applicability to this checkout

| Step | Record: |
|---|---|
| 6.1 Local bug | `git describe HEAD` returned `v7.3.6` at
`1a0388846138`. The unmanaged call is present at [line
3216](/home/sasha/linux-cve/sound/soc/mediatek/mt8188/mt8188-afe-
pcm.c:3216). |
| 6.2 Backport difficulty | `git apply --check --verbose` succeeded with
a 14-line offset. An isolated arm64 build of the patched MT8188 object
and the local OF object succeeded. `nm` confirmed the driver references
the symbol defined by the OF object. No adjustment is needed. |
| 6.3 Alternative fix | Path-limited history, the probe error paths,
driver registration, and platform DMA cleanup showed no existing release
of this assignment. |

### Phase 7 — Subsystem

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by affected population. This change
is confined to the MediaTek MT8188 ASoC audio front end. |
| 7.2 Activity | The latest 20 local MediaTek ASoC changes include
active work on probe, runtime PM, and error handling. Blame dates this
particular omission to 2023. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Population | Systems using `CONFIG_SND_SOC_MT8188` with a
successfully assigned reserved region. Geralt is a concrete in-tree
example. Its DT enables the AFE and assigns a 1 MiB `shared-dma-pool`
marked `no-map`. [Geralt pool](/home/sasha/linux-
cve/arch/arm64/boot/dts/mediatek/mt8188-geralt.dtsi:189) · [AFE
assignment](/home/sasha/linux-
cve/arch/arm64/boot/dts/mediatek/mt8188-geralt.dtsi:210) |
| 8.2 Trigger | The assignment must succeed, followed by unbind or a
later probe failure. This is a lifecycle event outside the PCM playback
path. The verified manual trigger requires owner write access. Field
frequency and an unprivileged trigger are unverified. |
| 8.3 Severity | **MEDIUM.** The OF bookkeeping entry survives teardown,
and Geralt’s coherent pool stays attached to the device. On a subsequent
probe of that device, `dma_assign_coherent_memory()` returns `-EBUSY`
while `dev->dma_mem` is set. The AFE logs the error and continues. Audio
loss, a crash, and exhaustion of the 1 MiB pool were not demonstrated.
[Coherent assignment check](/home/sasha/linux-
cve/kernel/dma/coherent.c:87) |
| 8.4 Trade-off | **Moderate benefit for affected systems, low
regression risk.** One call-site change restores cleanup on both exit
paths, using an existing helper. The main added risk is the devres
allocation during probe. |

### Phase 9 — Stable rules and decision

| Step | Record: |
|---|---|
| 9.1 Evidence | **For:** a confirmed ownership leak, a board that uses
the affected path, a concrete rebind consequence, an existing
prerequisite, clean application, and a successful arm64 object build.
**Against:** limited trigger frequency in normal use and an extra
allocation. **Unverified:** hardware behavior, field incidence, and a
driver-specific independent test or review from Dudau. |
| 9.2.1 Correct and tested | **PASS** on source inspection and the
targeted arm64 compile test. Hardware unbind/rebind testing remains
unverified. |
| 9.2.2 Real bug | **PASS.** Successful assignment creates state that
survives driver teardown. |
| 9.2.3 Important issue | **PASS.** Persistent resource ownership can
prevent clean DMA-pool reassignment on supported hardware. Severity is
medium. |
| 9.2.4 Small and contained | **PASS.** One replaced line in one driver.
|
| 9.2.5 No new feature or API | **PASS.** The patch consumes a helper
already exported by this kernel. |
| 9.2.6 Applies locally | **PASS.** Both the patch application check and
targeted compilation succeeded. |
| 9.3 Exception | None needed. This qualifies as a resource-lifetime
fix. |
| 9.4 Decision basis | The verified teardown defect and low integration
risk justify backporting the standalone change to v7.3.6. |

### Verification

- **Phase 1** — Located the exact subject in path-limited upstream
  history. `git show` confirmed the commit ID, body, authorship, and all
  four trailers.
- **Phase 2** — Checked the diff and `--numstat`. Read the full local
  probe, OF assignment and release implementations, both configuration
  branches in the header, and reverse-order devres release.
- **Phase 3** — Ran line-limited blame on the driver and helper,
  inspected `fd9965235099`, `fd67a7a1a22c`, and `b71ace1a003e`, checked
  release ancestry with `merge-base --is-ancestor`, and searched file
  and author histories with path limits.
- **Phase 4** — Initial `b4 dig` requests returned HTTP 503. Subsequent
  `-a`, `-w`, and `-m` lookups recovered revisions, recipients, and the
  thread. Read the multipart replies, original review, and maintainer’s
  response. Used the stable archive mirror after direct access failed.
- **Phase 5** — Traced the platform callback, driver-core probe failure
  and detach, devres release order, sysfs permissions, and sibling
  cleanup using local source searches.
- **Phase 6** — Checked `HEAD`, Makefile version, local history, and
  patch applicability. The initial `/tmp` build setup exhausted
  available inodes. The isolated retry succeeded with `CONFIG_ARM64=y`,
  `CONFIG_OF_RESERVED_MEM=y`, `CONFIG_DMA_DECLARE_COHERENT=y`, and
  `CONFIG_SND_SOC_MT8188=m`. Checked both objects with `aarch64-linux-
  gnu-nm` and confirmed a clean tracked checkout.
- **Phase 7** — Checked MediaTek Kconfig, the ASoC `MAINTAINERS` entry,
  and the latest 20 path-limited subsystem commits.
- **Phase 8** — Cross-checked the Geralt DT, AFE binding, coherent
  provider assignment and release callbacks, and the driver’s handling
  of assignment errors. The severity assessment uses only consequences
  established by those paths.
- **Phase 9** — Compared the results with the [local stable-kernel
  rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
  rules.rst:6). The decision does not rely on a reported outage or a
  hardware test.

**YES**

 sound/soc/mediatek/mt8188/mt8188-afe-pcm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c b/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c
index 4174ddbb94078..25cd83b938709 100644
--- a/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c
+++ b/sound/soc/mediatek/mt8188/mt8188-afe-pcm.c
@@ -3213,7 +3213,7 @@ static int mt8188_afe_pcm_dev_probe(struct platform_device *pdev)
 	struct regmap *infra_ao;
 	int i, irq_id, ret;
 
-	ret = of_reserved_mem_device_init(dev);
+	ret = devm_of_reserved_mem_device_init(dev);
 	if (ret)
 		dev_dbg(dev, "failed to assign memory region: %d\n", ret);
 
-- 
2.53.0

