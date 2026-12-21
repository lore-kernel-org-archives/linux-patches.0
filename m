Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873453;
	b=d+atK5AiM52iUwoPFAoWTqPgsu7iM2NoUJZJY/zqbjgtoB1cDujGLSuPg5lgtBxIWsWz
	 V6h4PlvYnSvLDUeYcJBO7eYpMXazLrGFviN09/7hRFC/QzOHeVdbo4OPCIRySAzAwTbki
	 cVfcg/blnfuqLgfMUa/uA3vtfuqARb2F7Ee4vA0z/bp6FL/r0WyjdynfI47Bg3tloCgD2
	 6Tlg/1Yps1dt66GhdE+7Csrg5wmzqt5zb3l66RyAipMrf3o76NtsXFeWc4/I3YM38L8W0
	 UuC+Czs7B7w2jjdpQSpQobNlhQEGRxy9AAeIjfyXmbzglm61esax76GpzbUbJ2JsqxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873453;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=bZre7xDBODlPyUfN6by2H7X3QWv272oEp1aOpxEU6e8=;
	b=48CRtu1aQD/c1vXpiIhI1Cav4W1XIcj2+hUUmPtjdFXFCji05tNsixKWSVMnSQp0O4sL
	 LmgzqhF2ZaREX5Wy9k0Cj55FmrG9xCwCyS7hHrEBrosow3FT3D79vAWJEhnVLvDmamLIv
	 WUHraDGIga3AjdhAN8ggs7N73HTk90kkFNdA9OZakH5WX5AEwdLLPqZpVHrkZe6+EGUvo
	 TEXWQXClkM9KelTuccFpbzNe3PVc0UKrxMCz5dS4wADVz9es1ptYZViMCPf9P2stqx0C3
	 sxGFHN89um1Rxxl9BLvruUprxnL1IfzcRSDKZTFe0+v9O/evQJ/9auxQX9XQ1CGXlrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iggFGCCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9274606F662;
	Mon, 21 Dec 2026 17:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iggFGCCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EDBAD1F000E8;
	Mon, 21 Dec 2026 17:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873453;
	bh=bZre7xDBODlPyUfN6by2H7X3QWv272oEp1aOpxEU6e8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iggFGCCdN7xjqtEE7OXVaBf+2MwuTKs7xTovGXcB4EYwkmqBOQAt2hMX/kjwqq+7c
	 34f2VdVUux3AuhAkCMCXTg1rLyUmZy10cfh5P1MfHP5VQEuVwmr4OKk2/hTdswOrq3
	 4EVBBt7OnXYcvX1LQut6RTbAY/4A3LRHZgsWgEBnu6xTS08DpRl246jxO7/SsNPlr4
	 6P7+LeMUuc1gGoXvcy3j5xo/SsyNZLOB2lqnrvYb95IDHkx901hHrorxQsQK3FiFhf
	 LcV8+pQRsmiR7dvOQQk4/dVUw4/pOiGBHrZPS5SLLjOtF3BZ0hSwB+dTGZHDzoX4eL
	 LviCyB0OFRWFA==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Greg Ungerer <gerg@linux-m68k.org>,
	Sasha Levin <sashal@kernel.org>,
	geert@linux-m68k.org,
	linux-m68k@lists.linux-m68k.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] m68knommu: fix compile breakage for 5407 cleopatra board
Date: Mon, 21 Dec 2026 11:50:52 -0500
Message-ID: <20261221171316.1184659-137-sashal@kernel.org>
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

From: Greg Ungerer <gerg@linux-m68k.org>

[ Upstream commit 8b08200528431dbe4fce3ff2351ee2bc7830a357 ]

Compiling for the Cleopatra target and specifying the ColdFire 5407 SoC
will fail with the following errors:

  m68k-linux-ld: arch/m68k/coldfire/nettel.o: in function `init_nettel':
  nettel.c:(.init.text+0x74): undefined reference to `ppdata'
  m68k-linux-ld: nettel.c:(.init.text+0x9c): undefined reference to `ppdata'
  m68k-linux-ld: nettel.c:(.init.text+0x6a): undefined reference to `ppdata'
  m68k-linux-ld: nettel.c:(.init.text+0x7a): undefined reference to `ppdata'
  m68k-linux-ld: nettel.c:(.init.text+0x92): undefined reference to `ppdata'

The fix is to define "ppdata" in the same way as is done for the 5307 and
5272 - it is the same register setup in the 5407 as those other SoC parts.

Signed-off-by: Greg Ungerer <gerg@linux-m68k.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Recommendation: **YES** for the local tree, v7.3.6. This is a real link
failure fixed by five added lines, and the patch applies cleanly here.
The fix is upstream as 8b08200528431, first released in v7.4, and is not
in this tree.

## Phase 1: Commit message
- **1.1 Subject:** `m68knommu:`, verb "fix". It fixes a build break for
  the Cleopatra board on the 5407 SoC.
- **1.2 Tags:** only `Signed-off-by: Greg Ungerer`, who is the m68knommu
  maintainer. There is no Reported-by, Tested-by, Reviewed-by or Link
  tag.
- **1.3 Body:** the commit quotes the linker errors: `undefined
  reference to 'ppdata'` from `init_nettel` in `nettel.o`. The fix
  defines `ppdata` in `m5407.c` the same way `m5307.c` and `m5272.c`
  already do.
- **1.4 Hidden fix?** No. It openly says it fixes a build break.

## Phase 2: The diff
- **2.1 Scope:** one file, `arch/m68k/coldfire/m5407.c`. Five lines
  added: one global `unsigned short ppdata;` and a comment.
- **2.2 Before and after:** before, the 5407 had no definition of
  `ppdata`, so the link failed. After, the symbol exists and the link
  succeeds.
- **2.3 Bug type:** build fix (missing symbol definition).
  - `CLEOPATRA` depends on `M5307 || M5407`
    (`arch/m68k/Kconfig.machine:299`).
  - `obj-$(CONFIG_CLEOPATRA) += nettel.o`
    (`arch/m68k/coldfire/Makefile:39`).
  - `nettel_smc91x_init()` calls `mcf_setppdata()` (`nettel.c:126,129`).
  - Under `CONFIG_M5307 || CONFIG_M5407`, that inline uses `extern
    volatile unsigned short ppdata` (`asm/nettel.h:43,60`).
  - Only `m5272.c:30` and `m5307.c:29` define it.
- **2.4 Risk:** essentially none.
  - `m5407.o` is only built with `CONFIG_M5407`, and M5407 is an
    exclusive entry in the SoC choice block (`Kconfig.cpu`, lines
    135–310), so the new definition cannot clash with the 5307 or 5272
    ones.
  - The extern says `volatile` but the definition does not. That
    mismatch already exists for the 5307 and 5272.

## Phase 3: Git history
- **3.1 Blame:** 136f148f61fb7 ("m68knommu: move the 5307 platform code
  into the common ColdFire code directory", 2012, v3.5 merge window)
  added `obj-$(CONFIG_CLEOPATRA) += nettel.o` to the common Makefile.
  From then on, CLEOPATRA with M5407 builds `nettel.o` without a
  `ppdata` definition. Nothing related to `ppdata` has changed since the
  2011 directory merge.
- **3.2 Fixes tag:** none. The cause identified in 3.1 is in this tree.
- **3.3 File history:** the latest change to `m5407.c` here is
  e1f3a00670d13 (coldfire IO accessor conversion), which is the same as
  upstream right before the fix. No prerequisites; the fix is
  standalone.
- **3.4 Author:** Greg Ungerer, the m68knommu maintainer, who also wrote
  the surrounding coldfire IO series.
- **3.5 Dependencies:** none. `git apply --check` succeeds on this tree.

## Phase 4: Mailing list
- **4.1** `b4 dig`: v1 only, <20260923143538.2076420-1-gerg@kernel.org>,
  sent 2026-09-24. The thread mbox has a single message: no replies, no
  NAKs, no stable nomination.
- **4.2** Sent to linux-m68k@lists.linux-m68k.org.
- **4.3** No external bug report; the author found it.
- **4.4** Standalone single patch.
- **4.5** A lei search turned up no stable discussion. The query matched
  loosely, so this check is limited.

## Phase 5: Semantic impact
- **5.1–5.4** Affected path: `init_nettel()` (arch_initcall) →
  `nettel_smc91x_init()` → `mcf_setppdata()`. The problem shows up at
  link time, so the impact is "this kernel config cannot be built".
- **5.5** Same pattern already exists in `m5307.c` and `m5272.c`; the
  5407 was the only SoC missing it.

## Phase 6: Local tree
- **6.1** v7.3.6 has the build break: `m5407.c` has no `ppdata`, and the
  Kconfig and Makefile allow CLEOPATRA with M5407.
- **6.2** Applies cleanly (verified with `git apply --check`).
- **6.3** No other fix for this is present.

## Phase 7: Subsystem
- **7.1** arch/m68k ColdFire (nommu). Peripheral: one board/SoC
  combination.
- **7.2** Moderately active; the IO accessor rework landed recently.

## Phase 8: Impact and risk
- **8.1** Who is affected: anyone building m68knommu with M5407 +
  CLEOPATRA, including randconfig build bots.
- **8.2** The trigger is deterministic: every build of that config fails
  to link.
- **8.3** Severity is a build failure, so the config is unusable. It is
  not a runtime crash.
- **8.4** Benefit is low to medium (obscure board, but a real build
  break). Risk is close to zero: five lines that only compile into 5407
  builds. That ratio favours backporting.

## Phase 9: Synthesis
**For:**
- The link failure is real and confirmed by reading this tree.
- It has existed since about v3.5.
- Five lines, copying the existing 5307 and 5272 pattern.
- Written by the subsystem maintainer.
- Applies cleanly.
- Build fixes are an explicit stable exception.

**Against:**
- The board is obscure.
- There was no review on the list.

**Unresolved:** I could not run an m68k build because no cross toolchain
is installed.

Stable rules checklist:

| Rule | Result |
|---|---|
| Obviously correct | PASS (same as the 5307 and 5272 definitions) |
| Fixes a real bug | PASS (link failure) |
| Important issue | PASS under the build-fix exception |
| Small and contained | PASS (+5 lines, one file) |
| No new features or APIs | PASS |
| Applies to this tree | PASS (clean apply) |

**Exception category:** build fix.

## Verification
- [Phase 1] `git show 8b08200528431` on `origin/master`: message and
  tags match. The only tag is Greg Ungerer's Signed-off-by.
- [Phase 2] `asm/nettel.h:28-62`: `extern volatile unsigned short
  ppdata` is used by `mcf_setppdata()` under `CONFIG_M5307 ||
  CONFIG_M5407`.
- [Phase 2] grep: `ppdata` is defined only in `m5272.c:30` and
  `m5307.c:29`, not in `m5407.c`.
- [Phase 2] `Kconfig.machine:297-301`: `CLEOPATRA` depends on `(M5307 ||
  M5407)`. `coldfire/Makefile:30,39`: `m5407.o` is built for M5407 and
  `nettel.o` for CLEOPATRA.
- [Phase 2] `Kconfig.cpu`: M5407 sits in the SoC choice block (lines
  135–310), so there is no duplicate-symbol risk.
- [Phase 3] `git show 136f148f61fb7`: added `nettel.o` for CLEOPATRA to
  the common coldfire Makefile in 2012. `git describe --contains` gives
  for-linus-20120531~….
- [Phase 3] `git log -S ppdata`: only touched by the 2009 and 2011
  directory/header merges since then.
- [Phase 3] `git merge-base --is-ancestor 8b08200528431 HEAD`: not in
  this tree. `git describe --contains` places it in v7.4.
- [Phase 4] `b4 dig -a`: v1 only. `b4 dig -m`: one message, no replies.
- [Phase 4] lei search of lore: no stable discussion found (the query
  matched loosely).
- [Phase 6] `git describe HEAD` = v7.3.6. `git apply --check` of the
  upstream patch succeeds.
- UNVERIFIED: I did not reproduce the link error with a real build
  because no m68k cross toolchain is installed. The code reading above
  shows the undefined reference directly.

**YES**

 arch/m68k/coldfire/m5407.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/m68k/coldfire/m5407.c b/arch/m68k/coldfire/m5407.c
index 23a14416241c8..1f3e30b333982 100644
--- a/arch/m68k/coldfire/m5407.c
+++ b/arch/m68k/coldfire/m5407.c
@@ -22,6 +22,11 @@
 
 /***************************************************************************/
 
+/*
+ *	Some platforms need software versions of the GPIO data registers.
+ */
+unsigned short ppdata;
+
 DEFINE_CLK(pll, "pll.0", MCF_CLK);
 DEFINE_CLK(sys, "sys.0", MCF_BUSCLK);
 
-- 
2.53.0

