Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797873811;
	b=CSd8NnGh+qX8u0i97yTqaVSJxraO4swan6qOigJLs6vSdPD3TRYL24N9/vSI13NBA9AO
	 vjoyZYsi0wGxXQWEJqsdrbwy8/ncsPWWTmiiCPdOvELRp4Rdokj4ShLFJgnHwd0ETT4mP
	 WkxnUIavfIJ8sA+4dBwuNI0VsMrZxYNEf87GjNalJnj+PnRIvvQlMErpZzxeI0ift8+5y
	 ha2pqzRLnWub7Gzj++eLxlJC0n7nMhoAKJOaqsUIo34Kvgj65A9IBnVNS3mxfFseCJ7eH
	 /Jomkcw83Op3AB96SDHmJU6iJDQ9s37vNyZvjyWLjZTayYYlermxLNUQ7BFUD4OBt+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797873811;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=5NaeowHEUsn4DRoGbJBWUruDeqbGofV9dJcnQ7nymRM=;
	b=O2X4Vb+hfpjdkOqV/Y8Exb+cRrs6wmNxOJnFGNr5+CVz8z9584S1l+pRa4gtVfSqqzlO
	 WXnbdE9gvpzbvkIJFhSl1qTOExxTIFoJuIHcmMVRbc921wCxCNiFtCBtqYBNESeMdVVvf
	 TpZB/V0xfQT0SRKWJuaM2XtNOAIx6QsTyIApUAFPzSD9GLBhH8mPrZt6GmU2UbquBc44M
	 GDafv3bi2awYqbwHtMBO8J8A9Ucvwel0fIloyoYq2HsE8DBHK1S0EZxNNjBruasTcNvHu
	 twKDda1i9PGr8+Khagk2ibqPL8POplMfzCg5RRDF2LHZA2Enn9kxBpxVHt/wZUzlYqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0g5FI87;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0845F60839CB;
	Mon, 21 Dec 2026 17:23:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V0g5FI87
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1AAB21F000DB;
	Mon, 21 Dec 2026 17:23:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797873810;
	bh=5NaeowHEUsn4DRoGbJBWUruDeqbGofV9dJcnQ7nymRM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V0g5FI87lqA2M1Xw+oGbA4IqwaugR2TxpFC1HIQAPM+6/msz9aTUmVsLlnmEtj5CJ
	 Tp+QC/9iAh7dgIoa7Gsy3El91foRo10HGvW5uEo7KPkZS0NUU2QB9LgtnxSVnuPWYt
	 irbvVScZ2kE/Ytzy74t9awMVBrIAyfBoUUAEm8ed0vDcFjd+34oRkMZdZILiGW3DJU
	 a6aPUy/oC4H+yTdL+IMNL/aK6FHAbLuw8n/02AzvUmsOTs0nHfb+07XF2HcucO0IgO
	 U61WjCCccmRou6DsJvo4xptW36tNCZzY35L0sxNNGHjFKfbAVBXWg3EcOwSNHKwlpN
	 zCYghXm3t0WVg==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Breno Rodrigues Alves <breno3011alves@gmail.com>,
	Georgi Djakov <djakov@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] interconnect: mediatek: fix Makefile typo for mt8196
Date: Mon, 21 Dec 2026 11:54:09 -0500
Message-ID: <20261221171316.1184659-334-sashal@kernel.org>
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

From: Breno Rodrigues Alves <breno3011alves@gmail.com>

[ Upstream commit 0fd42eec3e7f8cbb94eee72879c5dc56f8c3504e ]

Correct a copy-paste typo in the MediaTek interconnect Makefile that
mapped mt8196.o to CONFIG_INTERCONNECT_MTK_MT8195 instead of MT8196.

Assisted-by: OpenCode AI
Signed-off-by: Breno Rodrigues Alves <breno3011alves@gmail.com>
Link: https://patch.msgid.link/20260905140113.21638-1-breno3011alves@gmail.com
Signed-off-by: Georgi Djakov <djakov@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

The checks are done. This is a one-line build fix, it applies cleanly to
v7.3.6, and the verdict is YES.

## Phase 1: Commit message

- **1.1 Subject:** subsystem `interconnect: mediatek`; verb "fix"; it
  corrects which Kconfig symbol builds `mt8196.o`.
- **1.2 Tags:** `Assisted-by: OpenCode AI`, author's SoB (Breno
  Rodrigues Alves), `Link:` to the patch, and the maintainer's SoB
  (Georgi Djakov). There is no Reported-by, Tested-by, Reviewed-by,
  Fixes: or Cc: stable.
- **1.3 Body:** a copy-paste typo tied `mt8196.o` to
  `CONFIG_INTERCONNECT_MTK_MT8195`. No crash or other symptom is
  described.
- **1.4 Hidden fix?** No. It openly calls itself a build/Kconfig fix.

## Phase 2: Diff

- **2.1** One line changed in `drivers/interconnect/mediatek/Makefile`.
  No C code changes.
- **2.2** Before: `mt8196.o` is built only when
  `CONFIG_INTERCONNECT_MTK_MT8195` is set. After: it is built only when
  `CONFIG_INTERCONNECT_MTK_MT8196` is set.
- **2.3** This is a build-system logic error with two effects:
  - Setting `INTERCONNECT_MTK_MT8196=y/m` alone silently builds nothing.
    MT8196 boards then have no EMI interconnect provider, so their
    interconnect consumers can't probe.
  - Setting MT8195 builds the MT8196 driver even when the user didn't
    select it.
- **2.4** The fix is obviously correct: the Kconfig defines `config
  INTERCONNECT_MTK_MT8196` (Kconfig:31), which nothing used until now.
  One possible regression: a stable config that sets MT8195 but not
  MT8196 would stop getting `mt8196.ko`. That only affects configs that
  were relying on the bug.

## Phase 3: Git history

- **3.1 Blame:** line 6 comes from ce69a970390ce ("interconnect:
  mediatek: Add support for MediaTek MT8196 EMI ICC"). That commit is in
  v7.0 (`merge-base --is-ancestor` passed), so the typo has been in
  every release since then, including this tree.
- **3.2** No Fixes: tag. The implicit target is ce69a970390ce, which is
  present here.
- **3.3** Recent history of `drivers/interconnect/mediatek/` is
  995832b2cebe6, 6ffd02b82243d, 510f8214440c5 and ce69a970390ce. None of
  them touch the Makefile line, and the fix needs no prerequisites.
- **3.4** The author is an outside contributor. The patch went in
  through the interconnect maintainer's tree.
- **3.5** The fix stands alone. The other two patches in its series
  touch different files.

## Phase 4: Mailing list

- **4.1** `b4 dig -a` shows many revisions on 2026-09-05; v11 1/3
  (`20260905140113.21638-1-breno3011alves@gmail.com`) is the one that
  was applied.
- **4.2** The only reply in the thread is from sashiko-bot ("found no
  issues"). There were no NAKs and no human review comments.
- **4.3** No bug report exists.
- **4.4** The series is v11 1/3. Patch 2/3 fixes the same kind of typo
  in regulator mtk-spmi; patch 3/3 is an unrelated dvb-core change. This
  patch doesn't depend on either.
- **4.5** I didn't search for any stable-list discussion; the thread
  itself has no stable nomination.

## Phase 5: Semantics

- **5.1–5.3** No functions are modified. The object being gated,
  `mt8196.c`, registers the platform driver `emi-icc-mt8196` (compatible
  `mediatek,mt8196-emi`), which probes through `mtk_emi_icc_probe`.
- **5.4** The EMI node is a DT child of the DVFSRC node, which `mtk-
  dvfsrc.c` populates with `devm_of_platform_populate` (line 690).
  Neither this tree nor mainline has an MT8196 board DTS (only
  `mt8196-gce.h` and `mt8196-pinfunc.h`), so the affected users are
  those booting downstream DTs.
- **5.5** The sibling patch 2/3 shows the same copy-paste mistake
  elsewhere.

## Phase 6: Local tree

- **6.1** The tree is v7.3.6, and the typo is present verbatim in its
  Makefile.
- **6.2** `git apply --check` of upstream 0fd42eec3e7f8 succeeds
  cleanly.
- **6.3** No fix for this is in the tree yet.

## Phase 7: Subsystem

- **7.1** MediaTek interconnect driver: peripheral, SoC-specific.
- **7.2** Moderately active.

## Phase 8: Impact and risk

- **8.1** Affects anyone building for MT8196 (ARM64 MediaTek, for
  example downstream Chromebook kernels).
- **8.2** Triggered by configuration alone: anyone who sets the MT8196
  option without the MT8195 one is hit every time.
- **8.3** The driver is missing, so DVFSRC bandwidth voting is
  unavailable and interconnect consumers may defer probing. Severity is
  MEDIUM, a functional/build correctness problem rather than a crash.
- **8.4** Benefit is moderate, risk is minimal: one Makefile line and no
  code. The only downside is the config corner case described in 2.4.

## Phase 9: Synthesis

**For:** it's a real build/Kconfig bug in code present since v7.0, the
fix is trivially verifiable, it's one line, and it applies cleanly.
Makefile and Kconfig build fixes are an accepted stable exception.

**Against:** there is no in-tree MT8196 board DTS, there is no human
review beyond the maintainer applying it, and a config that only enabled
MT8195 would lose `mt8196.ko`.

**Stable rules checklist:**
1. Obviously correct: PASS. Symbol name is fixed to match the Kconfig
   entry.
2. Real bug: PASS. The Kconfig option has no effect in this tree.
3. Important: PASS, borderline. A broken config option prevents driver
   use.
4. Small: PASS. One line.
5. No new features: PASS.
6. Applies to this tree: PASS. Clean apply confirmed.

**Exception category:** build fix (Kconfig/Makefile).

## Verification
- [Phase 1] Read the upstream commit 0fd42eec3e7f8 message: the tags are
  as listed above.
- [Phase 2] Read the local Makefile and Kconfig: `mt8196.o` is gated by
  MT8195, and `INTERCONNECT_MTK_MT8196` is defined at Kconfig:31.
- [Phase 3] `git blame -L 6,6`: the line comes from ce69a970390ce, which
  is an ancestor of v7.0.
- [Phase 3] `git log -- drivers/interconnect/mediatek/`: no intervening
  change to the Makefile line.
- [Phase 4] `b4 dig -a`: v11 1/3 is the applied version. The thread mbox
  has only a sashiko-bot "no issues" reply and no NAKs.
- [Phase 5] Read `mt8196.c`: driver `emi-icc-mt8196` with compatible
  `mediatek,mt8196-emi`; `mtk-dvfsrc.c:690` populates children.
- [Phase 5] `git ls-tree` on local and origin/master DTS: no MT8196
  board `.dts`.
- [Phase 6] `git describe HEAD`: v7.3.6. `git apply --check` of the
  upstream patch: clean.
- UNVERIFIED: whether any distro config sets MT8195 without MT8196 and
  so relies on the bug.

The fix is a one-line build fix to a Kconfig symbol that has had no
effect in this tree since v7.0, with essentially no regression risk.

**YES**

 drivers/interconnect/mediatek/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/interconnect/mediatek/Makefile b/drivers/interconnect/mediatek/Makefile
index 6bd656668f5d8..64170ab163ff7 100644
--- a/drivers/interconnect/mediatek/Makefile
+++ b/drivers/interconnect/mediatek/Makefile
@@ -3,4 +3,4 @@
 obj-$(CONFIG_INTERCONNECT_MTK_DVFSRC_EMI) += icc-emi.o
 obj-$(CONFIG_INTERCONNECT_MTK_MT8183) += mt8183.o
 obj-$(CONFIG_INTERCONNECT_MTK_MT8195) += mt8195.o
-obj-$(CONFIG_INTERCONNECT_MTK_MT8195) += mt8196.o
+obj-$(CONFIG_INTERCONNECT_MTK_MT8196) += mt8196.o
-- 
2.53.0

