Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874027;
	b=qh9I8M8WdvRO2sHeDNU1dV0JNhxQ6+d46ojFMNai2f7p/OM3dF70zHbyAq67YAzwtytP
	 tOectsPaM67iu7mrrfLPeisIO7Oo7hfyuM2QZcsMnGG6DIx/AIDTaNwNn0U9z1c7Z6+Vi
	 O410RKoacHOHafvSAFvmGSMsI2thILQBAZFlfFRkozTRsM+4m4qLNB0xBPe3gs5ffscC7
	 yApOFElwaUOU4lZ8ZFkMHGKfOy5LwDUsjVlMdeYckldZ8z8AbEhh/87/1aa6ITzh6PHHV
	 LJ739qWylHnDASoQHNg+j8kBND+t4dISMmUJ/EcHg6Eo/D0Yc1amwwufxWTpXvtSzpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874027;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=9IaON3P3DyaXkZ0wlVixr68hdMeBFb6FviszyId7d+Y=;
	b=o69bTc5JUa5CeHQ+foRFqj0NEC5VESNbZSKZVIdujTKhLmMJgbpPbLyKzCiIMTqIhoUc
	 TH6abLv72axhpdT+SgSivHwQ3+5Utjd23hiO/NLVUGRnOb9Zh6tHzcpsKDhLoRNAKKGXM
	 ghIq4F/LlEjZFSWhWIsuBKARkuPsy+ooIHhkPiMBR+y7Nxgl99tMf2A6zVJHYK7foZ9wa
	 Cc6xMCvwSBSoe8jlyUZ39vDeH1nqPfEXF9QgeAbSdcYKq5XOPMdFHWxnz1wy5xSNOdEVm
	 ocsxGF4nFV7gnrOre4K/F+SYLHP3jZ5mcsypsPjZ4lbmlGt900QkgHVXBdWgMSTYsNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QelrRy6t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B36608EA82;
	Mon, 21 Dec 2026 17:27:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QelrRy6t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D24CC1F000D9;
	Mon, 21 Dec 2026 17:27:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874027;
	bh=9IaON3P3DyaXkZ0wlVixr68hdMeBFb6FviszyId7d+Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QelrRy6t5GJDbB4B1SAMMU7Vz7yqGRMNZDPyA+n8bwOa7YMmxO3tC28b5wfbtxS09
	 boM/Al9yZ4anhQulVyMPqOzxaAMXNMEkIUHzdMrWZ4r95Gg3AtRyTsu87aMNekNsm2
	 t0TXUmCIHIBt4Q0h79b2307jB8oPKhNmS76mzwYQ5suTYjmgwgS0P6yOTjc9VDUF4J
	 IoQceva851xcxglmtu9bw0MXUgveHvTAt9lgqFpguY0uHVgNPPp+K8G1SCxuMca7nL
	 hFQrsony4ZgGj9DPUfw5f1YkadYeKWdLsQjcKeDpuJIUK6DgYgBFjxNJDvcN1QuvRv
	 NbEOFbAeH6Imw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
	Maxime Ripard <mripard@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Sasha Levin <sashal@kernel.org>,
	hjc@rock-chips.com,
	heiko@sntech.de,
	airlied@gmail.com,
	daniel@ffwll.ch,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] drm/rockchip: rk3066_hdmi: Convert to devm_drm_bridge_alloc() API
Date: Mon, 21 Dec 2026 11:55:54 -0500
Message-ID: <20261221171316.1184659-439-sashal@kernel.org>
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

From: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>

[ Upstream commit 5c0cdbee4fa4a621f871d6dc825e759db08a1a4a ]

Bridge drivers are expected to use devm_drm_bridge_alloc() instead of
devm_kzalloc() for allocating and partially initializing a private
driver struct embedding a struct drm_bridge.

Perform the API conversion and drop the now redundant manual
initialization of the drm_bridge funcs pointer, following the pattern
established by commit 9c399719cfb9 ("drm: convert many bridge drivers
from devm_kzalloc() to devm_drm_bridge_alloc() API").

Signed-off-by: Cristian Ciocaltea <cristian.ciocaltea@collabora.com>
Acked-by: Maxime Ripard <mripard@kernel.org>
Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Link: https://patch.msgid.link/20261001-bridge-alloc-conv-v1-1-f0a1fe040a86@collabora.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I've finished the investigation and am writing up the verdict. In v7.3.6
this "conversion" is really the fix for a crash when the RK3066 HDMI
driver binds.

## Phase 1: Commit message forensics

**Step 1.1.** Record: subsystem `drm/rockchip: rk3066_hdmi`; verb
"Convert"; it moves the driver from devm_kzalloc() to
devm_drm_bridge_alloc().

**Step 1.2.** Record: Acked-by Maxime Ripard (DRM misc maintainer);
Reviewed-by Luca Ceresoli, who wrote the bridge refcounting code and
committed the patch; Link to patch.msgid.link 20261001-bridge-alloc-
conv-v1-1. It has no Fixes:, Reported-by: or Cc: stable tag.

**Step 1.3.** Record: the message presents this as API hygiene only. The
cover letter says "Both changes are trivial and have no functional
impact." No symptom is described.

**Step 1.4.** Record: it is a hidden bug fix. The series comes out of a
review thread (lore 743283af-753a-40bb-96f3-d05b1e38e186@collabora.com)
about "[PATCH v11 13/74] drm/bridge: Fix NULL deref in drm_bridge_add()
for legacy bridges". That patch said a zeroed `bridge->list` makes
`drm_bridge_add()` call `list_del_init()` on NULL pointers, "panicking
the kernel during probe. Only builds with CONFIG_DEBUG_LIST survive". It
also said "This affects rk3066_hdmi". It carried `Fixes: 17805a15d175`.
Maxime and Luca rejected the core workaround and asked for rk3066_hdmi
to be converted instead. This commit is that conversion. So the "no
functional impact" line in the cover letter is wrong for any tree that
contains 17805a15d175.

## Phase 2: Diff analysis

**Step 2.1.** Record: one file, +4/-4. Functions changed:
`rk3066_hdmi_register()` (drops the `bridge.funcs` assignment) and
`rk3066_hdmi_bind()` (changes the allocator). It is a single-file
surgical change.

**Step 2.2.** Record:
- **Before:** the struct is zeroed by devm_kzalloc. The bridge's `list`
  is {NULL, NULL}, `refcount` is 0 and `container` is NULL.
- **After:** `__devm_drm_bridge_alloc()` runs `INIT_LIST_HEAD`, sets
  `container` and `funcs`, runs `kref_init`, and registers a devm put
  action.
- The funcs assignment becomes redundant because the allocator sets it.

**Step 2.3.** Record: this is an initialization bug that leads to a NULL
dereference. In this tree, `drm_bridge_add()` does the following:
- It prints a DRM_WARN because `container` is NULL.
- `drm_bridge_get()` calls `kref_get()` on a refcount of 0.
  `__refcount_add()` sees `old == 0` and fires
  `refcount_warn_saturate(REFCOUNT_ADD_UAF)`, a full WARN.
- `list_empty(&bridge->list)` compares `next` (NULL) with the head, so
  it returns false, and `list_del_init()` runs.
  - Without CONFIG_DEBUG_LIST, `__list_del(NULL, NULL)` or the hardened
    `prev->next` check dereferences NULL, which oopses during bind.
  - With DEBUG_LIST, the kernel reports list corruption instead.
- `drm_bridge_attach()` prints the same DRM_WARN again.

**Step 2.4.** Record: the fix is obviously correct. It uses the same
pattern as dozens of drivers converted by 9c399719cfb9. Two people wrote
it independently: Johan Jonker / Hüseyin BIYIK posted v1–v3 with an
identical diff. Regression risk is minimal because bridge lifetime now
follows the core's documented requirement.

## Phase 3: Git history

**Step 3.1.** Record: the driver became a bridge in 57d6811e8a6d1 (drm-
next-2025-05-28, v6.16 cycle). That landed in parallel with the refcount
work (30d1b37d4c022, same window), so the mass conversion 9c399719cfb9
missed it.

**Step 3.2.** Record: there is no Fixes: tag. The effective culprit is
17805a15d1751 ("drm/bridge: add list of removed refcounted bridges",
drm-next-2025-12-03). Its own message says it "requires adding
INIT_LIST_HEAD(&bridge->list) in the bridge initialization code". `git
merge-base --is-ancestor` shows it is in v7.3.6, along with
30d1b37d4c022 and e6565e76e9774.

**Step 3.3.** Record: recent history of the file in this tree includes
640c55fc147f0 and eb79c9fa3c205. Upstream, the next commit on the file
is 9283faedfc5fa ("Advertise HDMI 1.4 capabilities"), which is an
unrelated feature. The fix is standalone.

**Step 3.4.** Record: the author (Collabora) is active in Rockchip HDMI.
The committer, Luca Ceresoli, owns the bridge refcount infrastructure.

**Step 3.5.** Record: no dependencies. The `devm_drm_bridge_alloc()`
macro exists here (include/drm/drm_bridge.h:1214), and `git apply
--check` succeeds cleanly.

## Phase 4: Mailing list

**Step 4.1.** Record: `b4 dig -a` found two submissions:
- **Johan Jonker's v1 (2026-08-23), plus v2 and v3:** same diff, never
  applied.
- **Cristian's [PATCH 1/2] (2026-10-01):** applied on 2026-10-16 as
  5c0cdbee4fa4a (drm-next-2026-10-21, v7.4 merge window).

There were no objections to the change itself. The only friction was
over credit between the two submitters.

**Step 4.2.** Record: the right people were involved. Heiko Stübner
(Rockchip maintainer), Maxime, Luca and the dri-devel and linux-rockchip
lists were all on Cc.

**Step 4.3.** Record: the bug was reported by the Sashiko AI review
(Closes: lore 20260731175016.C5D591F00AC4@smtp.kernel.org, cited in the
rejected core-fix patch). That patch describes a kernel panic during
probe for rk3066_hdmi. Maxime's reply: "it's now *required* that bridges
use devm_drm_bridge_alloc() … So I don't think we should merge this
patch". Luca's reply: "rk3066_hdmi is actually still using kzalloc, it
should be fixed to use devm_drm_bridge_alloc()".

**Step 4.4.** Record: patch 2/2 (lontium-lt8713sx, a redundant funcs
assignment) is an unrelated cleanup and is not needed.

**Step 4.5.** Record: I did not search lore/stable for a stable request
(UNVERIFIED). Nothing in the threads I read mentions stable.

## Phase 5: Semantic analysis

**Step 5.1.** Record: the modified functions are `rk3066_hdmi_bind()`
and `rk3066_hdmi_register()`.

**Steps 5.2–5.4.** Record: the call chain is: platform probe →
`component_add()` → rockchip DRM master bind → `rk3066_hdmi_bind()` →
`rk3066_hdmi_register()` → `devm_drm_bridge_add()` → `drm_bridge_add()`.
This runs on every boot of an RK3066 board with HDMI enabled
(`rockchip,rk3066-hdmi` in rk3066a.dtsi:138). Userspace does not trigger
it; boot does, every time.

**Step 5.5.** Record: per the upstream discussion, the i.MX8 LDB drivers
that were also suspected turned out to be already converted. rk3066_hdmi
was the only remaining case.

## Phase 6: Local tree

**Step 6.1.** Record: the tree is v7.3.6. The buggy allocation is
present (rk3066_hdmi.c, `rk3066_hdmi_bind`), and so is the
`list_del_init` path that crashes (drm_bridge.c:458-459).

**Step 6.2.** Record: the patch applies cleanly; the index blob
f28d6a883e099 matches.

**Step 6.3.** Record: the alternative core workaround was rejected and
is not in this tree.

## Phase 7: Subsystem

**Step 7.1.** Record: DRM / Rockchip display driver. PERIPHERAL: only
RK3066 (32-bit ARM) boards are affected.

**Step 7.2.** Record: the subsystem is actively developed; the bridge
core gained lifetime rework in the 6.16–6.19 cycles.

## Phase 8: Impact and risk

**Step 8.1.** Record: users of RK3066 SoCs with HDMI, such as
MK808-class boards. Johan Jonker and Hüseyin BIYIK are among them, which
is why they submitted it.

**Step 8.2.** Record: it triggers deterministically on every HDMI bind
at boot. No race and no special setup are needed.

**Step 8.3.** Record: a NULL pointer oops in probe/bind on default
configs, preceded by a refcount use-after-free WARN. Severity is
CRITICAL for affected hardware: the display stack (and possibly the
boot) breaks.

**Step 8.4.** Record: high benefit for affected users at very low risk.
It is an 8-line change using the standard API that all other bridge
drivers already use.

## Phase 9: Synthesis

**Step 9.1.**

*For backporting:*
- A deterministic NULL dereference on every bind in this tree, caused by
  17805a15d175, which v7.3.6 contains.
- The DRM maintainers explicitly picked this conversion as the fix and
  rejected a core workaround.
- Tiny diff, applies cleanly, the same change was written independently
  twice, and it has a maintainer Ack plus a review.

*Against:*
- It is described as a cleanup with "no functional impact" and has no
  Fixes: tag.
- The hardware population is niche.

*Unresolved:*
- No hardware test log of the oops on 7.3 was found. The crash mechanism
  is confirmed by reading the code here (list.h:417-419, 239-243;
  drm_bridge.c:445-460) and by the upstream author's own description.

**Step 9.2.**

| # | Criterion | Result | Evidence |
|---|---|---|---|
| 1 | Obviously correct and tested | PASS | Standard pattern; Ack and
review; in mainline since v7.4-rc1 |
| 2 | Fixes a real bug | PASS | NULL deref in `drm_bridge_add()` on this
tree |
| 3 | Important issue | PASS | Kernel oops at probe/bind |
| 4 | Small and contained | PASS | +4/-4, one file |
| 5 | No new features or APIs | PASS | |
| 6 | Applies to the local tree | PASS | `git apply --check` succeeds |

**Step 9.3.** Record: no exception category applies. It is a plain bug
fix.

**Step 9.4.** Decision: YES. The commit message understates it, but in
any tree with 17805a15d175 this conversion is what stops the RK3066 HDMI
driver from oopsing at bind.

## Verification
- [Phase 1] Parsed the tags: Acked-by Ripard, Reviewed-by Ceresoli,
  Link. No Fixes:, Reported-by: or Cc: stable.
- [Phase 2] Read `drm_bridge_add()` in this tree (drm_bridge.c:445-472).
  The DRM_WARN fires on NULL `container`; `drm_bridge_get()` then runs
  `kref_get` on a refcount of 0; `list_del_init` runs on a list that is
  not empty because its `next` is NULL.
- [Phase 2] Read include/linux/list.h: `list_empty()` compares `next`
  against the head (line 419); `__list_del()` writes through `next` and
  `prev` (lines 239-243); with DEBUG_LIST off there is no NULL check
  before the dereference. This confirms the oops.
- [Phase 2] Read refcount.h:281-292: an add on 0 fires
  `refcount_warn_saturate(REFCOUNT_ADD_UAF)`.
- [Phase 3] `git merge-base --is-ancestor`: 17805a15d1751 and
  30d1b37d4c022 are in v7.3.6; 5c0cdbee4fa4a (the upstream fix) is not.
- [Phase 3] `git describe --contains`: 57d6811e8a6d1 is in drm-
  next-2025-05-28, 17805a15d1751 in drm-next-2025-12-03, and
  5c0cdbee4fa4a in drm-next-2026-10-21.
- [Phase 3] `git show 17805a15d1751`: its message confirms it needs
  INIT_LIST_HEAD-initialized bridges and added `list_del_init` to
  `drm_bridge_add()`.
- [Phase 4] `b4 dig -a`: two submission lines, Johan Jonker v1 (plus v2
  and v3 on lore) and Cristian's 1/2 (applied).
- [Phase 4] Read the mbox threads: Maxime's Ack, Luca's R-b and
  "Applied" with sha 5c0cdbee4fa4a, the credit dispute, and no technical
  objections.
- [Phase 4] Read the 743283af thread: the core-fix patch describes the
  panic and names rk3066_hdmi; Maxime and Luca rejected it in favour of
  converting rk3066_hdmi.
- [Phase 5] Read `rk3066_hdmi_bind()`, `rk3066_hdmi_register()` and
  `rk3066_hdmi_unbind()` locally; the component bind path reaches
  `devm_drm_bridge_add()`. The DT node exists in rk3066a.dtsi:138.
- [Phase 6] `git apply --check` of 5c0cdbee4fa4a on v7.3.6 succeeds;
  `devm_drm_bridge_alloc` is defined at include/drm/drm_bridge.h:1214.
- UNVERIFIED: no actual boot log from RK3066 hardware on 7.3 was found.
  The crash is established from code reading plus the upstream author's
  description.
- UNVERIFIED: I did not search the stable list for prior requests about
  this commit.

**YES**

 drivers/gpu/drm/rockchip/rk3066_hdmi.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/rockchip/rk3066_hdmi.c b/drivers/gpu/drm/rockchip/rk3066_hdmi.c
index f28d6a883e099..39c65ee07caac 100644
--- a/drivers/gpu/drm/rockchip/rk3066_hdmi.c
+++ b/drivers/gpu/drm/rockchip/rk3066_hdmi.c
@@ -703,7 +703,6 @@ rk3066_hdmi_register(struct drm_device *drm, struct rk3066_hdmi *hdmi)
 			 DRM_MODE_ENCODER_TMDS, NULL);
 
 	hdmi->bridge.driver_private = hdmi;
-	hdmi->bridge.funcs = &rk3066_hdmi_bridge_funcs;
 	hdmi->bridge.ops = DRM_BRIDGE_OP_DETECT |
 			   DRM_BRIDGE_OP_EDID |
 			   DRM_BRIDGE_OP_HDMI |
@@ -747,9 +746,10 @@ static int rk3066_hdmi_bind(struct device *dev, struct device *master,
 	int irq;
 	int ret;
 
-	hdmi = devm_kzalloc(dev, sizeof(*hdmi), GFP_KERNEL);
-	if (!hdmi)
-		return -ENOMEM;
+	hdmi = devm_drm_bridge_alloc(dev, struct rk3066_hdmi, bridge,
+				     &rk3066_hdmi_bridge_funcs);
+	if (IS_ERR(hdmi))
+		return PTR_ERR(hdmi);
 
 	hdmi->dev = dev;
 	hdmi->drm_dev = drm;
-- 
2.53.0

