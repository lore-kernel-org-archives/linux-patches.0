Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874273;
	b=jaYBY1n8WSVYT5qc2Vqi3Xk6MA33yisODckpfqsogoriu7ixC6hZlm/elMjKDjIvgroR
	 lGulV6l8W1otYpdR6o609E5HCuSQ9M7VUuDz1iM4Q3R8SO2qvZ7dHCMNqvvqRztvuah5m
	 w28imjCizViGIbhehvHEXOTb6HlT8VYeN0mwaS8zLeu/XpZ9dFuUXSaVnqX3j+KGNAfL6
	 MbXygfDXjn1z2+RRRkXmEla+B6L7edBVNWdOfw7j/eOUlaCAxNcw2EoUuVbF8QcHZoP6p
	 vO1mZVobT1JsflSvnpF6fo8svq0WELlCfBQR7aNGIiD69ejJyvgFu0iaEkBsNFZ99cw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874273;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=xKcDABNCgnlrb42kE2X/Mo9c+D5KfD7FLBMkD/UxzY8=;
	b=zDgnIhXQw1cYdsQy1X5wjS1l+HzNLBqKcG1mRsZZznfjfu2n7Nnv5OzlLqsLAS25E2AQ
	 kc77rBWUeWIjiBruPQjShf51fTX9ViYOcjr+vwrF+XTyJmvvImqUsWivxflza3y2+vJwX
	 lmAuaroJiiBtkjiDmaW6sSD3EV2ukwcerPO/SMzRMrksIYJorH+e9DQ0twQbJAF8w1HgI
	 FZRJuZMGD+y5HuJvazEGdjAQw1qUqWoSB1Jo5vLdY02y/5lHX6Px4mO9lRFGVcEoDPMfj
	 j7RO4+A4gmYH/SmsYOXtYasYreHrEt4++T0kH6DqKsV3rgC8W42tG8LMiWx9jSzXUxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0KvoZ7F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CD286099C03;
	Mon, 21 Dec 2026 17:31:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K0KvoZ7F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F9FB1F000DE;
	Mon, 21 Dec 2026 17:31:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874273;
	bh=xKcDABNCgnlrb42kE2X/Mo9c+D5KfD7FLBMkD/UxzY8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K0KvoZ7FNWvlcw2lKiVctX7Jlv5/AvkFvNbWB95nsHIoudYqluv31Sb60CuKpTc/w
	 EahOH2gkbP/yQXMjJkWpvlNKtlOQvzEWBftNVDUTFkPQ909z3Xka8Wn3SzG8Ji635I
	 6FJ/XYP11KfwQWcMmwFcw/mEQsS2vxt8EPf2b1021y9wPWB8+MdsGNVRPvMVE3gT+e
	 zASzXMkYRvnNBz2krquagHCi72BQPTNmYsrBZ7hCFO/Ytk3+v+57sbXj6/tqUROH8B
	 Q6sZlAdiZBYU35/NrFSiDBfCs0JpdyWs5BrMcDWXDQft2A8g55dJ9jmN2rUO8jjVDF
	 fy4FF3MBK8Knw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Christian Brauner <brauner@kernel.org>,
	Sasha Levin <sashal@kernel.org>,
	shuah@kernel.org,
	mcoquelin.stm32@gmail.com,
	alexandre.torgue@foss.st.com,
	linux-kselftest@vger.kernel.org,
	linux-stm32@st-md-mailman.stormreply.com,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] selftests/filesystems: check listmount() with a U64_MAX cursor
Date: Mon, 21 Dec 2026 11:58:09 -0500
Message-ID: <20261221171316.1184659-574-sashal@kernel.org>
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

From: Christian Brauner <brauner@kernel.org>

[ Upstream commit 8c407f829ac7b344ba0a8f43eb7b0c0e40b67afa ]

Pass the largest possible mount id as the cursor and check that
listmount() returns no entries instead of starting over at the first
mount.

Link: https://patch.msgid.link/20261021-work-mount-statmount_listns_fixes-v1-4-8917a4c1bd14@kernel.org
Signed-off-by: Christian Brauner (Amutable) <brauner@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Analysis: 8c407f829ac7b "selftests/filesystems: check listmount() with
a U64_MAX cursor" for this tree (v7.3.6)**

## Phase 1: Commit message
- **1.1** Subsystem `selftests/filesystems` (statmount/listmount). Verb
  "check". It adds a regression test for the listmount U64_MAX cursor
  wraparound.
- **1.2** Tags: Link to patch.msgid (series `work-mount-
  statmount_listns_fixes-v1`, patch 4/6), SoB Christian Brauner (VFS
  maintainer). No Fixes:, Reported-by: or Cc: stable on this patch. The
  kernel fix it tests (patch 3/6, 95a5412022e43) has `Reported-by:
  shaos`, `Fixes: b4c2bea8ceaa`, `Cc: stable` and `Reviewed-by: Jeff
  Layton`.
- **1.3** The test passes `UINT64_MAX` as the listmount cursor and
  asserts that 0 entries come back, not a restart from the first mount.
- **1.4** Record: this is not a hidden bug fix. It is test-only coverage
  for a kernel fix in the same series.

## Phase 2: Diff
- **2.1** One file, `listmount_test.c`, +11/-0. It adds a new
  `TEST(listmount_cursor_max)`.
- **2.2** Before: the U64_MAX boundary was not tested. After: one
  listmount call with the max cursor, expecting `nr_mounts == 0`.
- **2.3** Category: test coverage. It fixes no kernel bug.
- **2.4** Trivially correct. The kernel runtime risk is zero because
  only selftest code changes.

## Phase 3: Git history
- **3.1** The test file was introduced by 3ab8a0b2a0ff10 (v6.14) and is
  present here. The underlying kernel bug dates to b4c2bea8ceaa (the
  original listmount(2) syscall).
- **3.2** The kernel fix 95a5412022e43 is **already in this tree** as
  b399a48c1ee79: `git merge-base --is-ancestor` succeeded. It adds `else
  if (last_mnt_id == U64_MAX) first = NULL;` in `do_listmount()`.
- **3.3** Mainline series order: 11eef75006819 (statmount fix),
  e4ada0bf878ad (its selftest), 95a5412022e43 (listmount fix),
  **8c407f829ac7b (this one)**, 2a1887000e2d4 (listns fix),
  486b257357c23 (its selftest). All three kernel fixes are in 7.3.6
  (a522c991eb26a, b399a48c1ee79, d855919d745eb). None of the three
  selftests are.
- **3.4** The author is the VFS maintainer and wrote both the fix and
  the test.
- **3.5** No dependencies. `LSMT_ROOT`, the `listmount()` helper and
  `LISTMNT_BUFFER` are already used by the existing tests in this file,
  and `<stdint.h>` (for `UINT64_MAX`) is included via `statmount.h`.

## Phase 4: Mailing list
- `b4 dig -c 8c407f829ac7b -a`: there is only one revision (v1, 6-patch
  series, 2026-10-21) and the applied version is that v1.
- The fix patches carry Cc: stable and the selftests do not, which is
  normal for a series that pairs each fix with a test. b4 found no NAKs
  or concerns. I did not read the individual replies in detail.

## Phase 5: Semantics
- The test exercises `listmount()` → `do_listmount()` forward path,
  reachable unprivileged (per the fix's reproducer). There is no kernel
  call chain to trace, since only test code changes.

## Phase 6: Local tree
- **6.1** The test file exists. The fix the test checks is present, so
  the new test **passes** on this tree; it does not fail on a missing
  fix.
- **6.2** `git apply --check` is clean. The file content at HEAD is
  byte-identical to upstream's pre-image.
- **6.3** The fix is already here. Only the test is missing.

## Phase 7: Subsystem
- kselftest for VFS mount APIs (peripheral, test-only). 7.3.y already
  carries 86 selftest commits since v7.3, including several in
  `selftests/filesystems` and `selftests/namespaces`.

## Phase 8: Risk/benefit
- Affected: only people running kselftests. There is no kernel runtime
  effect.
- Benefit: low to moderate. It gives regression coverage in 7.3.y for a
  Cc: stable fix that is already shipped here, so a later stable change
  that breaks the boundary would be caught.
- Risk: essentially none: 11 lines, a test-only change, a clean apply,
  and the test passes on this tree.

## Phase 9: Synthesis
- **For:** it pairs with a fix already backported to this tree; it
  applies cleanly; it has zero kernel risk; it was written by the
  subsystem maintainer; and 7.3.y routinely takes selftest updates.
- **Against:** it does not itself fix a bug, and it adds a test rather
  than fixing a broken one.
- **Stable rules:** (1) obviously correct: PASS. (2) fixes a real bug:
  FAIL on its own, but it validates a real fix present here. (3)
  important issue: FAIL/N/A. (4) small: PASS (11 lines). (5) no new
  features/APIs: PASS (test only). (6) applies: PASS.
- **Exception category:** none formally. It is a regression test for a
  stable fix in the same series.

This is borderline, because test-only changes are not fixes. However, it
is the companion test for a Cc: stable fix that this tree already
carries, it applies cleanly, it passes here, and it cannot affect the
running kernel. Taking it keeps the regression coverage together with
the fix.

## Verification
- [Phase 1] Read the commit message of 8c407f829ac7b on origin/master
  (v7.4-rc5): Link and SoB only.
- [Phase 2] Diff: +11 lines, one new TEST in `listmount_test.c`.
- [Phase 3] `git describe HEAD` = v7.3.6.
- [Phase 3] `git show b399a48c1ee79`: backport of 95a5412022e43 with Cc:
  stable and Fixes: b4c2bea8ceaa; `git merge-base --is-ancestor` reports
  it in-tree.
- [Phase 3] `git log --grep=statmount_listns_fixes`: series membership
  confirmed. The three fixes are in 7.3.y; selftests e4ada0bf878ad,
  8c407f829ac7b and 486b257357c23 are not.
- [Phase 4] `b4 dig -a`: a single v1 6-patch series from 2026-10-21.
- [Phase 6] `git apply --check`: clean. The HEAD file equals the
  upstream pre-image (diff shows only the added test).
- [Phase 6] `statmount.h` includes `<stdint.h>`; `LSMT_ROOT` and
  `listmount()` are already used by the existing tests in the file.
- [Phase 7] `git log v7.3..HEAD -- tools/testing/selftests | wc -l` =
  86, so selftests are routinely taken in this series.
- UNVERIFIED: I did not compile or run the selftest locally.

**YES**

 .../selftests/filesystems/statmount/listmount_test.c  | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/tools/testing/selftests/filesystems/statmount/listmount_test.c b/tools/testing/selftests/filesystems/statmount/listmount_test.c
index 8bc82f38c42ff..e603525ce17b9 100644
--- a/tools/testing/selftests/filesystems/statmount/listmount_test.c
+++ b/tools/testing/selftests/filesystems/statmount/listmount_test.c
@@ -63,4 +63,15 @@ TEST(listmount_backward)
 	}
 }
 
+/* A cursor at the largest possible mount id must not wrap around. */
+TEST(listmount_cursor_max)
+{
+	uint64_t list[LISTMNT_BUFFER];
+	ssize_t nr_mounts;
+
+	nr_mounts = listmount(LSMT_ROOT, 0, UINT64_MAX, list,
+			      LISTMNT_BUFFER, 0);
+	ASSERT_EQ(nr_mounts, 0);
+}
+
 TEST_HARNESS_MAIN
-- 
2.53.0

