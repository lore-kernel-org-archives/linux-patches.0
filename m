Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874736;
	b=N+w7JPcB8+CJSVYbG1gh8hLTMU8b0vbigcjDqxXWs6xLT+8To0V/Lf1ZL57QuKiV+Gq+
	 ttSUjRBkMm130Np1ccsON0azQ8B6fw2ROIVDMdgRfopaKhUKG+0qukYCFnCnE2Z95jBPO
	 3OEurkwchQFF8gWItHcFun6GQApNP0QFzUlGjoltohBQbTjRe43RFnK856/gTth5SE8Ey
	 igtTidIl5WdvFoTOe8k4lkVs8EqFBVlxW+mbEo+qvBal+bBso9R78enzi6gbyymfkpkaO
	 FCKwsiMFCfm8GZ2uExLHuaK0UE2C/txs66BCpxFElcrMfGtCp0Grk8QM16hZWJUZQCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874736;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Transfer-Encoding;
	bh=+92yLoWO6rFZ3JIaCalny2nPgKkIufWXzvzUF/fjtyk=;
	b=vnI6NVW/G9Qub1N3qT1U57y6xo19j/rf91q+hUFq2jXHWOmt+qGzZU2DKLQnzIvYUMn0
	 BDApXgP/BsTXxKivXoiB4C6/hlLC29W4/j2bTUt0faDUWrkket8XPdZujBNt4hUNtZp5l
	 niGRHhTMmps5CuoU8iwytVvZ2x8lypgfUWyfZLT55AxjR+4e63YyIlKkJnUUWrN7wb7NJ
	 56Ji8wXM4ZPYRSDzJBIDnSq6vBggTdOJ96jdxMbAUZzu+UO54Jl+I3q19ECZs+miCIp1Z
	 8wYmfFoujVYNQP7Z2g8wdmlW3ztVifpWVGpDByglzB+qAx5w28M2wwtdqFH4gCAZE2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjIqzPFK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA60360B8300;
	Mon, 21 Dec 2026 17:38:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JjIqzPFK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E2B31F000DA;
	Mon, 21 Dec 2026 17:38:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874736;
	bh=+92yLoWO6rFZ3JIaCalny2nPgKkIufWXzvzUF/fjtyk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JjIqzPFKUbxLk8BSY39kEwu7AKAe22U1/2X14ELnTFd7yYokGsmrgwNDbQpmw1Ogv
	 VyTZqecFSn3OCoRJQhE/oHbyUx/pzpe3/WAivYbm7BFs12M+W+sTtqV8IK80gET4Eg
	 qUu1IEIi1V12kEZ/zF3okWJAkd/R/RzYRrvz0DhYZdw3oKQ4P8Rj3chgWxV7oqgX5v
	 8ktWHZSByxHY8qdkcyYz1bc1CqSPrQjBrFNMzOviKQcYUxWfKkBawn/mCbVkTYpFeS
	 SoXBCVxx0GKja2e3m5kEfWMKwhdbZ1Nn9ES+hS12FMd0IcrmcZBuHnoGDVew5ryhqO
	 H/CWReSmDbVhw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>,
	Xu Yilun <yilun.xu@intel.com>,
	Xu Yilun <yilun.xu@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>,
	mdf@kernel.org,
	hao.wu@intel.com,
	linux-fpga@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] fpga: altera-cvp: Add helper to disable CvP mode
Date: Mon, 21 Dec 2026 12:02:27 -0500
Message-ID: <20261221171316.1184659-832-sashal@kernel.org>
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

From: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>

[ Upstream commit 0dcfad56e527a0816f77b94d17ebf98130f1ae21 ]

Factor out the clearing of CVP_MODE and HIP_CLK_SEL in
VSE_CVP_MODE_CTRL into altera_cvp_disable_cvp_mode() and use it for
STEP 17 in altera_cvp_write_complete().

No functional change. This prepares for reusing the helper in the
teardown recovery path.

Signed-off-by: Nazim Amirul <muhammad.nazim.amirul.nazle.asmade@altera.com>
Reviewed-by: Xu Yilun <yilun.xu@intel.com>
Link: https://lore.kernel.org/r/20260923053233.10890-2-muhammad.nazim.amirul.nazle.asmade@altera.com
Signed-off-by: Xu Yilun <yilun.xu@linux.intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Verdict: YES, but only together with its follow-up 093da48782df3.** On
its own this commit changes nothing. Its only purpose is to provide the
helper that the next patch in the series calls.

## Phase 1: Commit message

- **1.1 Subject:** `fpga: altera-cvp:`, verb "Add helper". It moves
  existing code into a function that later code can reuse.
- **1.2 Tags:**
  - Author: Nazim Amirul (Altera).
  - Reviewed-by and committed by Xu Yilun, the FPGA maintainer.
  - Link: `20260923053233.10890-2-...@altera.com`.
  - No Reported-by, Tested-by, Fixes: or Cc: stable.
- **1.3 Body:** It says outright "No functional change. This prepares
  for reusing the helper in the teardown recovery path."
- **1.4 Hidden fix?** No. This is a pure preparatory refactor.

## Phase 2: Diff

- **2.1 Scope:** one file, `drivers/fpga/altera-cvp.c`, +11/-4.
  - Adds `altera_cvp_disable_cvp_mode()`.
  - Changes `altera_cvp_write_complete()` to call it.
- **2.2 STEP 17:** before, it did an inline read of `VSE_CVP_MODE_CTRL`,
  cleared `HIP_CLK_SEL` and `CVP_MODE`, and wrote it back. After, the
  helper does the same read, the same two clears and the same write. The
  register access sequence is identical.
- **2.3 Bug mechanism:** none. It is a refactor.
- **2.4 Risk:** essentially zero. The helper is defined before its only
  caller, so it cannot be flagged as an unused static function.

## Phase 3: Git history

- **3.1 Blame:** the STEP 17 lines come from 34d1dc17ce978 ("fpga
  manager: Add Altera CvP driver", 2017, first in v4.14). The read/write
  accessors came later via eb12511f0d47b. All of this is in v7.3.6.
- **3.2 Fixes: tag:** none to follow.
- **3.3 Series:** this is patch 1/2 of "[PATCH v3 0/2] fpga: altera-cvp:
  Retry teardown on CFG_RDY timeout". In linux-next, patch 2/2 is
  093da48782df3, "fpga: altera-cvp: Retry teardown and reset CVP state
  on failure".
  - That patch adds `altera_cvp_recovery()`, which calls
    `altera_cvp_disable_cvp_mode()`.
  - Both `altera_cvp_write_init()` and `altera_cvp_write_complete()` are
    switched over to use it.
- **3.4 Author:** an Altera (vendor) engineer. These two patches are the
  author's only commits under `drivers/fpga` in linux-next.
- **3.5 Dependency:** `git apply --check` of 093da48782df3 **succeeds on
  v7.3.6 without this commit**. The build would then fail on an
  undeclared function. So the follow-up's dependency on this commit is
  invisible at apply time, and the two must travel together.

## Phase 4: Mailing list

- **4.1 Revisions:** `b4 dig -a` finds the v3 series. v1 was posted
  2026-06-18 and v2 2026-09-15.
  - v3 split this helper out into its own preparatory patch.
  - v3 also replaced v2's retry loop with a single retry.
- **4.2 Review:** Xu Yilun replied to the cover letter on 2026-09-29
  with Reviewed-by and "Applied to for-next". Moritz Fischer, Tom Rix
  and linux-fpga were on Cc.
- **4.3 Bug report:** the cover letter says: "After a bad bitstream, the
  CFG_RDY poll at the end of teardown can time out because CVP_STATUS
  gets stuck." There is no separate public bug report.
- **4.4 / 4.5:** there were no NAKs and nobody proposed the series for
  stable.

## Phase 5: Code semantics

- **5.1 Functions:** `altera_cvp_disable_cvp_mode()` (new) and
  `altera_cvp_write_complete()`.
- **5.2 Callers:** `write_complete` and `write_init` are
  `fpga_manager_ops` callbacks. They are reached through the FPGA
  manager core when a CvP bitstream is loaded, for example via fpga-
  region or firmware loading.
- **5.3 What the helper touches:** `altera_read_config_dword()` and
  `altera_write_config_dword()`, which are PCI config-space accesses.
- **5.4 The failure the follow-up fixes, traced through the code:**
  1. A bad bitstream leaves `CFG_RDY` stuck.
  2. On the next attempt, `write_init` sees `CFG_RDY` already set (lines
     346-351) and calls `altera_cvp_teardown()`.
  3. The poll for `CFG_RDY == 0` times out and an error is returned.
  4. Every later reprogramming attempt fails the same way.
- **5.5 Safety of the follow-up's recovery:** `write_init` re-sets
  `HIP_CLK_SEL` and `CVP_MODE` at STEP 2 (lines 357-365) after teardown.
  So clearing them during recovery is safe.

## Phase 6: This tree (v7.3.6)

- **6.1:** all the affected code is present and unchanged since
  2019/2021.
- **6.2:** this commit applies cleanly, as checked with `git apply
  --check`. 9da70a43b5fea, the commit that comes before it upstream, is
  already in v7.3.6.
- **6.3:** neither this commit nor 093da48782df3 is in this tree.

## Phase 7: Subsystem

- **7.1:** FPGA manager driver for Altera/Intel CvP over PCIe. This is a
  peripheral driver, but it is used by deployed FPGA accelerator boards.
- **7.2:** activity on this file is low.

## Phase 8: Impact and risk

- **8.1 Who is affected:** users of Altera CvP-capable FPGA cards.
- **8.2 Trigger:** the follow-up's bug is hit by any failed or bad
  bitstream load. After that, every reprogram attempt fails.
- **8.3 Severity:** the device stays wedged for CvP reprogramming,
  presumably until a reboot or reset (not verified). That is medium-high
  for affected users. There is no crash or corruption.
- **8.4 Risk vs benefit:**
  - This commit: zero risk.
  - The follow-up: low risk. It is about 25 lines and only runs after a
    teardown timeout. In practice it repeats the STEP 17 clear and
    retries once.

## Phase 9: Synthesis

**For:**
- It is a required prerequisite for 093da48782df3.
- That follow-up is a small, vendor-written, maintainer-reviewed
  hardware-recovery workaround for a real failure: the FPGA cannot be
  reprogrammed after a bad bitstream.
- This commit is verifiably behaviour-neutral and applies cleanly.
- The follow-up applies cleanly without it but would not build. Shipping
  the follow-up alone would break the build.

**Against:**
- On its own it fixes nothing.
- Nobody nominated the series for stable, and the maintainer queued it
  for the next merge window rather than as an urgent fix.

**Stable rules checklist:**

| Rule | Result |
|---|---|
| 1. Obviously correct | PASS |
| 2. Fixes a real bug | FAIL alone; PASS together with 093da48782df3 |
| 3. Important issue | Through the follow-up: wedged hardware state,
medium |
| 4. Small and contained | PASS (+11/-4) |
| 5. No new features or APIs | PASS (static helper only) |
| 6. Applies to this tree | PASS |

**Exception category:** the pair falls under hardware workaround.

**Decision:** YES, but only as a prerequisite, backported in the same
batch as 093da48782df3 and ordered before it. If 093da48782df3 is not
taken, this commit has no value and should be dropped with it.

## Verification

- [Phase 1] Read the commit message: the author says "No functional
  change", and there are no Fixes:, Cc: stable or Reported-by tags.
- [Phase 2] Compared the diff line by line: the helper does the same
  read, the same two clears and the same write as the old inline STEP
  17.
- [Phase 3] `git blame`: STEP 17 comes from 34d1dc17ce978 (2017, v4.14)
  and eb12511f0d47b (2019), and the `CFG_RDY` teardown call in
  `write_init` from 34d1dc17ce978.
- [Phase 3] `git log linux-next/master -- drivers/fpga/altera-cvp.c`:
  this commit is 0dcfad56e527a, followed by 093da48782df3. `git show
  093da48782df3` confirms it calls `altera_cvp_disable_cvp_mode()`.
- [Phase 3] `git log --author="Nazim Amirul" linux-next/master --
  drivers/fpga`: only these two commits.
- [Phase 3] `git apply --check` of 093da48782df3 alone on v7.3.6: rc=0.
  That shows the dependency is not caught at apply time.
- [Phase 4] `b4 dig -c 0dcfad56e527a -a`: v3 0/2 series. The cover
  letter links v1 (2026-06-18) and v2 (2026-09-15).
- [Phase 4] `b4 mbox` of the thread: Xu Yilun gave Reviewed-by and
  "Applied to for-next" on 2026-09-29. Searched the mbox for "stable"
  and "Fixes:": no matches.
- [Phase 5] Read `altera_cvp_write_init()` in this tree: it re-sets
  `HIP_CLK_SEL` and `CVP_MODE` after teardown, so the recovery is safe.
- [Phase 6] `git describe HEAD` is v7.3.6. `git merge-base --is-ancestor
  9da70a43b5fea HEAD` succeeds. `git apply --check` of this commit
  succeeds.
- UNVERIFIED: whether a wedged CvP state needs a full reboot or just a
  PCIe reset to recover. No public bug report or user report was found.
- UNVERIFIED: no compile test of this commit on v7.3.6. It is a trivial
  static-function extraction.

**YES**

 drivers/fpga/altera-cvp.c | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/drivers/fpga/altera-cvp.c b/drivers/fpga/altera-cvp.c
index 070c025ee2154..99aa078e94cfe 100644
--- a/drivers/fpga/altera-cvp.c
+++ b/drivers/fpga/altera-cvp.c
@@ -280,6 +280,16 @@ static int altera_cvp_send_block(struct altera_cvp_conf *conf,
 	return 0;
 }
 
+static void altera_cvp_disable_cvp_mode(struct altera_cvp_conf *conf)
+{
+	u32 val;
+
+	altera_read_config_dword(conf, VSE_CVP_MODE_CTRL, &val);
+	val &= ~VSE_CVP_MODE_CTRL_HIP_CLK_SEL;
+	val &= ~VSE_CVP_MODE_CTRL_CVP_MODE;
+	altera_write_config_dword(conf, VSE_CVP_MODE_CTRL, val);
+}
+
 static int altera_cvp_teardown(struct fpga_manager *mgr,
 			       struct fpga_image_info *info)
 {
@@ -498,10 +508,7 @@ static int altera_cvp_write_complete(struct fpga_manager *mgr,
 	}
 
 	/* STEP 17 - reset CVP_MODE and HIP_CLK_SEL bit */
-	altera_read_config_dword(conf, VSE_CVP_MODE_CTRL, &val);
-	val &= ~VSE_CVP_MODE_CTRL_HIP_CLK_SEL;
-	val &= ~VSE_CVP_MODE_CTRL_CVP_MODE;
-	altera_write_config_dword(conf, VSE_CVP_MODE_CTRL, val);
+	altera_cvp_disable_cvp_mode(conf);
 
 	/* STEP 18 - poll PLD_CLK_IN_USE and USER_MODE bits */
 	mask = VSE_CVP_STATUS_PLD_CLK_IN_USE | VSE_CVP_STATUS_USERMODE;
-- 
2.53.0

