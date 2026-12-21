Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873404;
	b=AVecoYTV4V0UMZ57TvztymmgoW08uuosz3cSzX5rTymMEwYZsHLPRNy37gzSJsCrUcwP
	 vTejEgnrJ+9D+V1sTWGD3mltAtSdID8Jcc9u3rwa7qsWzyZp/zfuhpUjzFV9o2woPwOT4
	 NCtxsgQFa/NqyX+UJaDnO+HJTF9vnBmtJ8Bs2NbyTgBFhpFWavORvWK6EctGT3du4k7pA
	 9/DgvKZh2cxy0oKpRysDPAeNDCJ4UydrQILSfeqRWIMJg95P4/QXUFBIFL3M0W01uChDn
	 Sp2XSr5Ov0+TuW9ywWL/82km0w4Zm3MLzgg6KY1c8wMOVsNazpoKVt1RNuNkJafJ9VQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=ClSHGNUvhKT47IL6Mzy10MAeVc3tD+p0Ag1+oz2646E=;
	b=ty65bn3dguJYyiu0t8l8xpDgTzYz+pAUj+/K/8PRI/zz0l/hCE4sp57xABlV5U0973qP
	 iwP1z/B5Oqfq+7DyixXYniDe4KD6+FLzhIW3bbQ6EIbaip3BkrVmbjxg0g/rEs4R3aaSG
	 oA95jzoTCiJv9ldzj1UX3c/zemDiAVzo1mzZF47m2b7QRkZswgnQl4NO+4q3akF/ecr47
	 f1EV3Gpf4wPs7uCiIRKvfNv8t4sSValEaCMI59Pq0SahnVf8ossf0hMFhxx0VTFMpoXBZ
	 rFAanqfSUrT9Zmh+xNsJ2pQME3TZhxojhu++fBGlCyfzConT5/ZeOCZC6SS/6WJ080A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NzL/s+Kq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E98DB606E13C;
	Mon, 21 Dec 2026 17:16:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NzL/s+Kq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 411A91F008B5;
	Mon, 21 Dec 2026 17:16:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873403;
	bh=ClSHGNUvhKT47IL6Mzy10MAeVc3tD+p0Ag1+oz2646E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NzL/s+KqNaEE0e5t/KAlYQFq6u41kTg6YyadBAnFYvj3kAMF/ABTSSzXw9EPcs2rs
	 p/MtyiSSLZbGQZbYv/wk0cqzQIXNQHaC3g3q5oFjemy7M+9aN8gxPxB2vc5A5Nc3M+
	 v0SqDXmhdB3zJD/nxgFyWOUxcmLSqww0O6kzih679t2jdLG3FIPPW6wmeT5MxP+WV4
	 8kMfeaOPRZ0mTpv6jPX52FVTJEQRkVC5uwHogSzCAkytEHrRM3bobdKizfH7CVmjUb
	 SzPcQbuJcjRKdMmuSthXvSJ0sVYXtfWZ7sFs3nFaFVPxSoMwSjoiv2r+++ba+4nQbI
	 KFbHaTczjPmFA==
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
Subject: [PATCH AUTOSEL 7.3] ASoC: mediatek: mt8195: Use devm_of_reserved_mem_device_init()
Date: Mon, 21 Dec 2026 11:50:26 -0500
Message-ID: <20261221171316.1184659-111-sashal@kernel.org>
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

[ Upstream commit 4169b6a5cdd350a6ad47525ec117eb887234b5f5 ]

Use the devres-managed devm_of_reserved_mem_device_init() to ensure
the reserved memory region is released on device removal, fixing a
missing cleanup in the original code.

Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Reviewed-by: Liviu Dudau <liviu.dudau@arm.com>
Link: https://patch.msgid.link/20260902194712.2003414-10-mukesh.ojha@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport commit `4169b6a5cdd3` to the checked-out Linux v7.3.6 tree.**
On MT8195 Cherry boards, unbinding the audio front end, or failing probe
after its DMA pool has been assigned, leaves `dev->dma_mem` set. The
next probe of the same device returns `-EBUSY` before the driver can
register the audio component. The one-line fix applies cleanly, and its
managed helper is already present in v7.3.6. [MT8195
probe](/home/sasha/linux-cve/sound/soc/mediatek/mt8195/mt8195-afe-
pcm.c:3066) · [Cherry board configuration](/home/sasha/linux-
cve/arch/arm64/boot/dts/mediatek/mt8195-cherry.dtsi:282) · [DMA
assignment check](/home/sasha/linux-cve/kernel/dma/coherent.c:87)

### Phase 1 — Commit message

- **1.1 Record:** Subsystem `ASoC: mediatek: mt8195`. The action verb is
  *Use*. The claimed intent is to release the device’s reserved-memory
  assignment on removal by using managed initialization.
- **1.2 Record:** The complete trailers are `Signed-off-by: Mukesh Ojha
  <mukesh.ojha@oss.qualcomm.com>`, `Reviewed-by: Liviu Dudau
  <liviu.dudau@arm.com>`, the `Link` below, and `Signed-off-by: Mark
  Brown <broonie@kernel.org>`. There is no `Fixes`, `Reported-by`,
  `Tested-by`, `Acked-by`, or stable `Cc` trailer. The scope of the
  review is addressed in phase 4. [Commit’s Link trailer](https://patch.
  msgid.link/20260902194712.2003414-10-mukesh.ojha@oss.qualcomm.com)
- **1.3 Record:** The author identifies a missing release on removal.
  The message gives no affected version, user report, stack trace, or
  observed symptom. The failed-reprobe consequence comes from the local
  code.
- **1.4 Record:** This is a resource-lifetime fix under a helper-
  conversion subject. The original probe acquires an assignment that
  neither its error exits nor its remove callback release.

### Phase 2 — Diff and correctness

- **2.1 Record:** One file, `sound/soc/mediatek/mt8195/mt8195-afe-
  pcm.c`, changes by `+1/−1`. The only modified function is
  `mt8195_afe_pcm_dev_probe()`.
- **2.2 Record:** The single hunk changes
  `of_reserved_mem_device_init(dev)` to
  `devm_of_reserved_mem_device_init(dev)`. Both use `memory-region`
  index zero. The managed helper allocates a cleanup record, performs
  the assignment, and registers the record on success. The probe keeps
  its existing error check. [Managed helper](/home/sasha/linux-
  cve/drivers/of/of_reserved_mem.c:804)
- **2.3 Record:** Successful attachment to an active region allocates an
  `rmem_assigned_device` and puts it on the OF assignment list. Release
  removes the entry, invokes the backend’s release callback, and frees
  the entry. For the coherent pool used on Cherry, the callback clears
  `dev->dma_mem`. The physical carveout remains reserved for reuse. [OF
  assignment](/home/sasha/linux-cve/drivers/of/of_reserved_mem.c:730) ·
  [OF release](/home/sasha/linux-cve/drivers/of/of_reserved_mem.c:778) ·
  [Coherent-pool release](/home/sasha/linux-
  cve/kernel/dma/coherent.c:358)
- **2.4 Record:** The cleanup covers both unbind and later probe
  failure. Devres releases resources in reverse registration order, so
  the pool stays attached while subsequently registered audio resources
  unwind. The additional allocation can return `-ENOMEM` before
  assignment. With `CONFIG_OF_RESERVED_MEM` disabled, the stub’s error
  changes from `-ENOSYS` to `-EOPNOTSUPP`. Both errors terminate probe.
  [Devres release order](/home/sasha/linux-
  cve/drivers/base/devres.c:540) · [Configuration
  stubs](/home/sasha/linux-cve/include/linux/of_reserved_mem.h:58)

### Phase 3 — Git history

- **3.1 Record:** Blame identifies Trevor Wu’s `4d408ea0282c`, *ASoC:
  mediatek: mt8195: support reserved memory assignment*. Its diff added
  initialization without teardown. Ancestry checks place it after v5.16,
  in v5.17-rc1 and v5.17, and in the checked-out HEAD.
- **3.2 Record:** There is no `Fixes` trailer to follow. I inspected the
  blame-identified commit and the subsequent history of this file.
  `863da1c17616` changed probe error reporting. Later remove-path fixes
  addressed clock or runtime-PM cleanup.
- **3.3 Record:** Recent local changes include IRQ lookup error
  propagation (`ab550348af9d`) and runtime-resume error handling
  (`7f031d2077ff`). Neither supplies the missing release. The candidate
  was posted in a series and works independently of the sibling driver
  conversions.
- **3.4 Record:** Mukesh Ojha authored the corresponding MT8186 and
  MT8188 conversions, among others. The path-limited author search
  establishes that contribution. `MAINTAINERS` identifies Liam Girdwood
  and Mark Brown for ASoC. [ASoC maintainers](/home/sasha/linux-
  cve/MAINTAINERS:25662)
- **3.5 Record:** The prerequisite is `b71ace1a003e`, which introduced
  the managed OF helper. It is an ancestor of HEAD. The local header
  declares it, the core exports it, and the patched driver object
  references that symbol.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the patch by patch ID. It found v1
  patch **37/42** and v2 patch **9/12**. The v2 cover letter records a
  rebase and carried review credit. Mark Brown’s v1 feedback concerned
  splitting the cross-subsystem submission. The saved 16-message v2
  thread contains no objection or stable nomination specific to patch 9.
  V2 was the latest matching revision found. [V1 patch](https://patch.ms
  gid.link/20260705194019.2565498-5-mukesh.ojha@oss.qualcomm.com) · [V2
  patch](https://lists.infradead.org/pipermail/linux-
  mediatek/2026-September/112572.html) · [V2 cover
  letter](https://lore.kernel.org/linux-
  sound/20260902194712.2003414-1-mukesh.ojha@oss.qualcomm.com/)
- **4.2 Record:** `b4 dig -w` confirmed that Girdwood, Brown, MediaTek
  maintainers Matthias Brugger and AngeloGioacchino Del Regno, and the
  sound and MediaTek lists were included. Brown committed the patch. **I
  did not count Dudau’s trailer as independent MT8195 review evidence.**
  His archived review explicitly covers the HDLCD, Komeda, and Mali-DP
  display drivers. [Dudau’s
  review](https://lists.infradead.org/pipermail/linux-
  mediatek/2026-July/109417.html)
- **4.3 Record:** The commit links to the patch submission. I found no
  MT8195 hardware failure report, affected-user count, or hardware test
  result. Two targeted lore bug-report queries returned HTTP 404.
- **4.4 Record:** V2 contains 12 conversions. The MT8195 AFE patch uses
  the existing core helper and changes one driver. The separately posted
  MT8195 SOF patch is for a different driver. [Series cover
  letter](https://lore.kernel.org/linux-
  sound/20260902194712.2003414-1-mukesh.ojha@oss.qualcomm.com/)
- **4.5 Record:** I found no stable-specific nomination, objection, or
  rationale for this fix. Direct archive access was incomplete. A
  broader stable-inbox query returned 379 messages, with no matching
  MT8195 audio fix in the filtered results. This search result carries
  no weight in the verdict.

### Phase 5 — Call paths and reachability

- **5.1 Record:** The sole modified function is
  `mt8195_afe_pcm_dev_probe()`. The corresponding local remove callback
  conditionally suspends the AFE and returns. [Remove
  callback](/home/sasha/linux-cve/sound/soc/mediatek/mt8195/mt8195-afe-
  pcm.c:3225)
- **5.2 Record:** The driver registers the function as its platform
  `.probe` callback for `mediatek,mt8195-audio`. The driver core reaches
  it through `really_probe()` → `call_driver_probe()` →
  `platform_probe()`. This is a binding operation, outside the PCM
  streaming and IRQ paths. [Driver registration](/home/sasha/linux-
  cve/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c:3242) · [Platform
  dispatch](/home/sasha/linux-cve/drivers/base/platform.c:1481)
- **5.3 Record:** DMA-mask setup, allocations, clock acquisition, IRQ
  setup, and component registration follow reserved-memory assignment.
  Errors at these stages can unwind probe. Both failed probe and unbind
  reach `device_unbind_cleanup()`, which runs `devres_release_all()`.
  [Probe body](/home/sasha/linux-
  cve/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c:3066) · [Core
  cleanup](/home/sasha/linux-cve/drivers/base/dd.c:594)
- **5.4 Record:** On Cherry, the enabled AFE references `afe_mem`, a
  non-reusable `shared-dma-pool` with `no-map`. Its coherent backend
  rejects a second assignment to the same device while `dev->dma_mem` is
  set. Administrative sysfs unbind and bind can reach that path. [Pool
  description](/home/sasha/linux-
  cve/arch/arm64/boot/dts/mediatek/mt8195-cherry.dtsi:182) · [DMA
  backend](/home/sasha/linux-cve/kernel/dma/coherent.c:338) · [Sysfs
  handlers](/home/sasha/linux-cve/drivers/base/bus.c:235)
- **5.5 Record:** The local MT8192 driver pairs its unmanaged
  initialization with `devm_add_action_or_reset()` and a reserved-memory
  release callback. This provides an in-tree example of the same
  lifetime requirement. [MT8192 probe](/home/sasha/linux-
  cve/sound/soc/mediatek/mt8192/mt8192-afe-pcm.c:2192)

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned **v7.3.6**, commit
  `1a0388846138`. The unmanaged call is present at line 3066, and the
  driver file matches HEAD.
- **6.2 Record:** `git apply --check --verbose` succeeded with a 50-line
  offset and no edits. In a temporary export of HEAD, I applied the
  exact upstream diff and cross-built the ARM64 AFE composite object,
  the OF reserved-memory object, and the coherent DMA object.
- **6.3 Record:** Driver inspection, platform cleanup inspection, and
  path-limited history found no equivalent release in this tree. The
  prerequisite helper is present, but the local MT8195 driver still
  calls the unmanaged initializer.

### Phase 7 — Subsystem context

- **7.1 Record:** **PERIPHERAL** in kernel-wide scope. This is the
  MediaTek MT8195 ASoC audio front end, selected by
  `CONFIG_SND_SOC_MT8195`. [Driver Kconfig](/home/sasha/linux-
  cve/sound/soc/mediatek/Kconfig:316)
- **7.2 Record:** The last 20 local commits under `sound/soc/mediatek`
  show active maintenance, including MT8195 clock, IRQ, startup, and
  probe-error fixes. Blame separately establishes the age of this
  particular omission.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is platform- and configuration-specific. The
  in-tree Acer Tomato and HP Dojo descriptions include the affected
  Cherry configuration.
- **8.2 Record:** The trigger is a successful pool assignment followed
  by unbind or a later probe failure, then another probe of the same
  device. The sysfs bind controls are mode `0200`. I verified an
  administrative path. Field frequency and an unprivileged trigger
  remain unverified.
- **8.3 Record:** **HIGH functional impact on an affected device:** the
  second assignment returns `-EBUSY`, the AFE probe exits, and audio
  component registration cannot complete. The OF assignment entry also
  remains allocated. I found no evidence of a kernel crash, data
  corruption, or security impact.
- **8.4 Record:** The benefit is restoring audio-driver recovery after a
  failed probe or rebind. Regression risk is low. The patch changes one
  initialization call, uses an existing helper, and leaves the streaming
  path untouched. The additional allocation and disabled-config errno
  difference are the identified costs.

### Phase 9 — Decision

- **9.1 Record:** The evidence for backporting is the verified stale
  assignment, the resulting `-EBUSY` on a board configuration present in
  this tree, the available prerequisite, clean application, and
  successful targeted tests. The limits are lack of an on-board run,
  unknown field incidence, and unverified driver-specific independent
  review.
- **9.2 Record:** The six requested criteria are assessed below against
  the [local stable rules](/home/sasha/linux-
  cve/Documentation/process/stable-kernel-rules.rst:7).

| Criterion | Result | Evidence |
|---|---|---|
| Obviously correct and tested | PASS | Release ordering checked,
patched ARM64 objects built, isolated assignment and managed-release
test passed. Hardware testing remains unverified. |
| Fixes a real bug affecting users | PASS | A stale pool attachment
prevents the AFE from rebinding on the identified board configuration. |
| Important issue | PASS | The affected device loses audio-driver
availability on reprobe. |
| Small and contained | PASS | One function, one file, `+1/−1`. |
| No new feature or API | PASS | Calls a helper already declared and
exported by v7.3.6. |
| Applies to this tree | PASS | Exact diff applied and compiled without
adjustment. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver resource-cleanup and recovery fix.
- **9.4 Record:** Backport the upstream change as written to v7.3.6.

### Verification

| Phase | Verification actions and results |
|---|---|
| 1 | Located the exact commit by a file-limited subject search. `git
show` confirmed the author, committer, body, four trailers, and blob
IDs. |
| 2 | Read the full patch, local probe and remove functions, both header
configurations, OF bookkeeping, and devres implementation. Confirmed the
one-line scope, allocation failure behavior, and cleanup order. |
| 3 | Ran line-limited blame, inspected the introducing and helper
commits, checked release and HEAD ancestry, and searched path-limited
file, author, and helper history. Confirmed introduction in v5.17 and
helper availability in HEAD. |
| 4 | Ran `b4 dig -c` and its `-a`, `-w`, and `-m` variants. Read the
saved thread, cover letters, and review replies. Direct web and mailbox
requests encountered 403/503 responses. `b4` recovered the submission
and thread. The narrow stable query returned 404, and the broader
archive search yielded no relevant discussion. |
| 5 | Traced platform dispatch, driver-core unwind, sysfs permissions,
OF attachment and release, coherent and CMA backend selection, Cherry
board references, and sibling-driver cleanup. Confirmed the `-EBUSY`
return and its propagation before audio registration. |
| 6 | Checked the release tag, Makefile, worktree-to-HEAD match, patch
application, ARM64 configuration, object architecture, and helper
reference/definition with `nm`. The first scratch build lacked an
internal scheduler include dependency. After exporting the missing HEAD
headers, all targeted objects built successfully. The checkout’s driver
file remained unchanged. |
| 7 | Read the driver Kconfig and Makefile, ASoC and MediaTek
`MAINTAINERS` entries, and the last 20 path-limited subsystem commits. |
| 8 | Ran an isolated AArch64 userspace test under QEMU using the tree’s
coherent assignment/release functions and managed-wrapper code, with
mocked OF lookup and devres plumbing. It confirmed `-EBUSY` on duplicate
assignment and successful reuse across two managed release cycles. An
actual MT8195 bind/unbind run and real-world incidence remain
**unverified**. |
| 9 | Compared the verified failure, prerequisite, patch scope, build,
and test results with the local stable rules. The decision rests on the
local code and verified recovery behavior. |

**YES**

 sound/soc/mediatek/mt8195/mt8195-afe-pcm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c b/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c
index 8e38c50a8bd44..5bbac0e6ccf87 100644
--- a/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c
+++ b/sound/soc/mediatek/mt8195/mt8195-afe-pcm.c
@@ -3063,7 +3063,7 @@ static int mt8195_afe_pcm_dev_probe(struct platform_device *pdev)
 	struct reset_control *rstc;
 	int i, irq_id, ret;
 
-	ret = of_reserved_mem_device_init(dev);
+	ret = devm_of_reserved_mem_device_init(dev);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to assign memory region\n");
 
-- 
2.53.0

