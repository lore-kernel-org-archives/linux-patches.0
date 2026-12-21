Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873235;
	b=vqaXzBE2oWA7dZ3y8V0mP5B3fN35q/vykDp8hHKid10Ma4RxbTDuT7gOSchXBxjSvuwX
	 IJo3j+cFjuyI7FE59toVSfTlT+5HyAE8oz9lkHQ+fSBwxSjQbQcmBNQbAhM6zv4eoWNAI
	 fmh1ZWd5/F4BghfHz9KjSPYs4LJgz02AVEi6vd32zMGae3O/AOPSll110yf4pRbC3CZBW
	 iKnddYewXgNBrN/UeRsx3kriHt/7H/vYfoTyV/00UTZZszmeb//aZfOjbzaKZZ0/4b6Ku
	 dIKKNDZbT426hb/Zo2vstPeqritvmRDtz9xy/ZY15Q5pKBg8DbDvFKJMSD+GfZIOJxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=T4s5CV7ZHWS3ZciffCl3XBC5OvIsne0zAPraxuy3Kl8=;
	b=zaIMWoveot4li5wlFDHag4T2sEawyOx7vmES1zb3/qez45RYzovQussIfC3Dnqro/SUB
	 W7e7TT+rJFcVQEhYjeDd2jmkRZkQwgZs3zW5Y8uIyadPSzhu6qG/QlJdu+glQNbG9tzoM
	 Ff0QHoEVrDiDhiPVZdPGoLF5VgIkhS4mt5aQ3jpcD5DtSZZmvJuwwqCDyuVKzLqyeK7ey
	 IL2g1MS8gRwJjVajT+fI5ayxFv/VJprn56ibz1A3BIhvcItyjim/RNQWilP3bppjtmsP8
	 v87OLU/XD5k5uvgfypjEvgFgeCL2AeDLKblvbam0tcZtZM+babyEd8X+c7ilzN1AKOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqIwhZ9S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A80606A6BA;
	Mon, 21 Dec 2026 17:13:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LqIwhZ9S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 91F471F000DD;
	Mon, 21 Dec 2026 17:13:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873235;
	bh=T4s5CV7ZHWS3ZciffCl3XBC5OvIsne0zAPraxuy3Kl8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LqIwhZ9SZRZ6uEt8GCh5qjUEbwKgezaE5jsJO5lbkFH/trq0k4YRBZ0pr728N4xqv
	 45xFE51r0sLo6G7eGTeva5GTzqdxG78H3XmvFly76IE9WDBUOK6K5ozazksAgGQ+qu
	 WJ25Qyck5JyaYAUbyzKXqy4DNBbLQhZvG/XM73cHJRbIRdAeT44K4ZUOTwy3WG9ORw
	 6KZdOK0Wlx0+BJai7L14PgGbM44KUVMLAqmjZ2LVRLjxCd2rRlSz5AKOPZzETMxIfJ
	 HoUphX/g6dLozy7Wm97pOny5CA2pPFGWGPPetk7ZRA1422W5e8LYin2MtEgFL3OX0W
	 +xP9fOr0FQ13Q==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: jiawen <1298662399@qq.com>,
	Inki Dae <inki.dae@samsung.com>,
	Sasha Levin <sashal@kernel.org>,
	sw0312.kim@samsung.com,
	kyungmin.park@samsung.com,
	airlied@gmail.com,
	daniel@ffwll.ch,
	krzysztof.kozlowski@linaro.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] drm/exynos: fimd: fix clock leak on resume error path
Date: Mon, 21 Dec 2026 11:48:56 -0500
Message-ID: <20261221171316.1184659-21-sashal@kernel.org>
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
Content-Transfer-Encoding: 8bit

From: jiawen <1298662399@qq.com>

[ Upstream commit d04392ce52d33bce4d532bd8b965151ed4ce8670 ]

exynos_fimd_resume() can fail when clk_prepare_enable() succeeds for
bus_clk but fails for lcd_clk. The function returns the error without
disabling bus_clk, leaving it prepared and enabled.

Disable bus_clk before returning the error to keep the clock state
balanced.

Signed-off-by: jiawen <1298662399@qq.com>
Signed-off-by: Inki Dae <inki.dae@samsung.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Two things decide this. The fix is a one-line error-path unwind that the
exynos DRM maintainer explicitly confirmed. The bug itself is real but
minor: one clock is left enabled after a failure that rarely happens. I
recommend YES.

## Phase 1: Commit message forensics
- **1.1** Subsystem `drm/exynos: fimd`; verb "fix"; intent: drop the
  `bus_clk` enable when enabling `lcd_clk` fails in
  `exynos_fimd_resume()`.
  Record: [drm/exynos fimd] [fix] [clock refcount leak on the resume
  error path]
- **1.2** Tags: the author's SoB (jiawen) and the maintainer's SoB (Inki
  Dae). There is no Fixes:, Reported-by:, Tested-by:, Reviewed-by: or
  Link: tag.
  Record: the maintainer's SoB is the only endorsement tag.
- **1.3** The message says that if `clk_prepare_enable(bus_clk)`
  succeeds and `clk_prepare_enable(lcd_clk)` fails, the function returns
  with `bus_clk` still prepared and enabled. No crash trace and no
  affected versions are given.
  Record: [unbalanced clock enable/prepare count] [clock left on] [no
  version info]
- **1.4** This is an explicit fix, not one hidden behind cleanup
  wording.
  Record: an error-path resource-leak fix.

## Phase 2: Diff analysis
- **2.1** One file, `drivers/gpu/drm/exynos/exynos_drm_fimd.c`, gains
  one line (+1/-0) inside `exynos_fimd_resume()`.
  Record: a surgical, single-function change.
- **2.2** Before: when `lcd_clk` fails to enable, the function returns
  the error and `bus_clk` stays enabled. After: it calls
  `clk_disable_unprepare(bus_clk)` first, then returns.
- **2.3** Category (a), an error-path resource leak. The current tree's
  `rpm_resume()` (`drivers/base/power/runtime.c:943-947`) puts the
  device back to `RPM_SUSPENDED` when resume fails. It does not set
  `runtime_error`; that only happens on the suspend failure path at line
  756. A later `pm_runtime_resume_and_get()` therefore calls
  `exynos_fimd_resume()` again, and `bus_clk`'s enable count becomes 2.
  `exynos_fimd_suspend()` (lines 1304-1305) disables it only once, so
  the clock stays on for good.
  Record: a clock enable/prepare refcount leak that leaves `bus_clk`
  permanently on.
- **2.4** The fix mirrors exactly what the suspend callback does. The
  sibling `exynos7_decon_resume()` already unwinds its clocks with
  gotos.
  Record: obviously correct; regression risk is close to zero.

## Phase 3: Git history
- **3.1** `git blame`: the function body comes from `415719768fdb0`
  ("drm/exynos: add pm_runtime to FIMD", 2015). `git describe
  --contains` places it in the v4.4/v4.5 merge window. The only later
  change is the `DRM_DEV_ERROR` reformat (`6f83d20838c09`, 2019).
  Record: the bug has been present since about v4.4 and is in this tree.
- **3.2** There is no Fixes: tag. The logical origin, `415719768fdb0`,
  is an ancestor of HEAD (verified).
- **3.3** The upstream commit is `d04392ce52d33`, contained in `drm-
  next-2026-10-21`. Its neighbours in the exynos history are unrelated
  (a vidi `memdup_user` change and a `fimd_trigger` offset type fix).
  Record: standalone; no prerequisites.
- **3.4** The author appears to be a first-time contributor. Inki Dae,
  the exynos DRM maintainer, applied the patch.
- **3.5** The patch uses only `clk_disable_unprepare()`, which already
  exists here.
  Record: no dependencies.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` found the submission
  (`tencent_989057BAD94EB58027BF7E9528F59A458608@qq.com`, 2026-08-18, v1
  only). It also found an earlier, unapplied 2024 patch with the same
  fix from Gaosheng Cui: "[PATCH -next 1/3] drm/exynos: Add missing
  clk_disable_unprepare in exynos_fimd_resume".
- **4.2** I fetched the thread with `lei`. Inki Dae replied: "The
  analysis and the fix are correct. exynos_fimd_suspend() disables both
  clocks, so leaving bus_clk enabled on this error path does leave the
  refcount unbalanced... Merged."
- **4.3** There is no bug report; the problem was found by code
  inspection.
- **4.4** The 2026 patch is not part of a series.
- **4.5** Markus Elfring suggested adding Fixes:/Cc: stable tags, which
  were not added. There are no NAKs.

## Phase 5: Semantic analysis
- **5.1** The only function modified is `exynos_fimd_resume()`.
- **5.2** It is the runtime-resume callback, registered through
  `DEFINE_RUNTIME_DEV_PM_OPS`. That macro also uses it on system resume
  via `pm_runtime_force_resume`. Runtime-PM callers in the driver:
  `fimd_atomic_enable` (line 950),
  `fimd_enable_vblank`/`fimd_disable_vblank` and nearby paths (lines 372
  and 1057).
- **5.3** It calls `clk_prepare_enable()` on two clocks.
- **5.4** The path is reachable from display enable and from system
  resume. The failure needs `clk_prepare_enable(lcd_clk)` to fail, which
  is uncommon.
- **5.5** The sibling `exynos7_drm_decon.c` already unwinds correctly.

## Phase 6: Local tree
- **6.1** The tree is v7.3.6 (`git describe` plus the Makefile). The
  buggy code is present at lines 1310-1332.
- **6.2** `git apply --check` of the upstream patch succeeds cleanly.
- **6.3** No equivalent fix is already in the tree.

## Phase 7: Subsystem
- **7.1** A DRM driver for the Exynos display controller (FIMD), found
  on Exynos4/5 SoCs and boards.
  Record: PERIPHERAL.
- **7.2** The driver is mature and receives low-volume maintenance.

## Phase 8: Impact and risk
- **8.1** Only Exynos FIMD hardware is affected.
- **8.2** The failure requires `lcd_clk` to fail to enable during
  resume, which is rare. Users cannot trigger it at will.
- **8.3** When it happens, `bus_clk` stays permanently enabled, which
  wastes power and leaves the clock refcount wrong.
  Record: severity LOW-MEDIUM.
- **8.4** Benefit is low-to-moderate. Risk is very low: one line, only
  on an error path.

## Phase 9: Synthesis
- **For:** a real leak that has existed since v4.4; a one-line fix that
  is obviously correct; the maintainer explicitly confirmed the
  analysis; applies cleanly; no dependencies; the same fix was found
  independently in 2024.
- **Against:** the trigger is rare, and the consequence is a clock left
  on, not a crash.
- **Stable rules:**
  1. Obviously correct: PASS.
  2. Real bug: PASS.
  3. Important: borderline PASS. A resource leak on an error path; the
     core keeps re-trying resume, so the clock can end up permanently
     on.
  4. Small: PASS (+1 line).
  5. No new features: PASS.
  6. Applies: PASS.
- **Exception category:** none.

## Verification
- [Phase 1] Read the commit message: two SoBs, no other tags.
- [Phase 2] The diff adds one `clk_disable_unprepare(ctx->bus_clk)` on
  the `lcd_clk` failure path. Confirmed that suspend (lines 1304-1305)
  disables both clocks.
- [Phase 2] Read `drivers/base/power/runtime.c`: a failed resume resets
  to `RPM_SUSPENDED` without setting `runtime_error` (line 756 is the
  suspend path only), so resume can be called again.
- [Phase 3] `git blame` points to `415719768fdb0` (2015, about v4.4), an
  ancestor of HEAD.
- [Phase 3] Upstream commit `d04392ce52d33` (`git describe --contains`:
  `drm-next-2026-10-21~9^2`).
- [Phase 4] `b4 dig -a` found the 2026 v1 patch and the earlier
  unapplied 2024 duplicate from Gaosheng Cui.
- [Phase 4] Read the thread via `lei`: Inki Dae confirmed the analysis
  and merged; Markus Elfring suggested Fixes:/Cc: tags.
- [Phase 5] `exynos7_decon_resume()` already unwinds its clocks
  correctly.
- [Phase 6] `git describe HEAD` gives v7.3.6; `git apply --check` is
  clean.
- UNVERIFIED: how often `clk_prepare_enable(lcd_clk)` actually fails on
  real Exynos boards (no reports found).

**YES**

 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 695d3515d4218..dead68b517db1 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -1325,6 +1325,7 @@ static int exynos_fimd_resume(struct device *dev)
 		DRM_DEV_ERROR(dev,
 			      "Failed to prepare_enable the lcd clk [%d]\n",
 			      ret);
+		clk_disable_unprepare(ctx->bus_clk);
 		return ret;
 	}
 
-- 
2.53.0

