Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874232;
	b=vj2sKFP5CQYWtkIJ6vxUAqEpo2EsVdifLBrpaV4PfNtYRiDW8dyt7snmIJqpQB4a2iDB
	 9TXtiibcxiK1E86DEjOzWZB6zZL7hovNx66E6ap7mx1jTe5yNkQydrQEb38KY5+JWVMot
	 Es3rzZ0mEIlC8k8fsSq5/N2HT9IMFN28U4zNTFmUAf2MUQzoAnNcJllyThjKKAE0Q+PoJ
	 4ShMfZ/MNwxM1Pqzi/wxwqV6aJ2cLYjHAs1HcaL4TQwv6cUsR31n7H83XP8clSweeeT06
	 zkVZfu+vARX5xcMGV0GD6VXXIAzZXWUdQX+VIwdqiWhPMxeVEY3OS8A7UstqNNQ9peQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Gm2iitmJzAs6tXRBdPLpqNEbRaVWcNhd9z8NSgoj2OA=;
	b=mBbVU+1WK0ZkZXGKTwK4gBfB56XJ9YV6VJvTmekYE60iyP3xrDNSDkD9NiKgQvvk/W6r
	 izXSwgPUqPkXN4z2FHEbZtEDv9Mjmplg9nIcqLpZEmJ8zHb5yliFLpCKT3FGPjwgqzWtf
	 rgbdD0K6SO4GcDB+LN6c9xPZm1t83TEmEQ9E9/HocAF+KoabIY/OAhV0h9AAYI/1B2Brr
	 nkRISgdsWz+2WmuEF8LB5xldWc8vx6C2iDS9QbZ1qq/merOFMwKPaSlv0iT8JLeXb7JHl
	 AhqomZdMBem4Jr5DnO9hWkQUQHLVHD+Jt0pbjczD+kh+5Xy6EUl2XxRXhZxF8DTAuew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ElTyKjw/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 941636097B0A;
	Mon, 21 Dec 2026 17:30:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ElTyKjw/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAB801F000DA;
	Mon, 21 Dec 2026 17:30:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874232;
	bh=Gm2iitmJzAs6tXRBdPLpqNEbRaVWcNhd9z8NSgoj2OA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ElTyKjw/lFGBb3l4rJGQ0WBzEdTMfTvoWXIGQ64EfflfpXFfrTG0ZaB1kwGoPiVON
	 43T9skMDk95T2IrAREKQ3ICKgzshDXFarPKSmoBzAzQ6xvXeYGhAklZfuo0KoMHu6y
	 +z888XrTRJLPA0m9322eCIp7+2No1mzVuFK+tbvGqtDrHYyQgPGMIoNv8WfLXY2q9p
	 oVzmT/Q6iWr0qb0sGBUY+72eNyF//CQTbT/bF1hwD+ZgUTx5saEvKNTQ7IjdXxmY52
	 oAppIumRD6uucj0vi1r/Ey4oO5CiB4Z3pQAoLt7tQ22+hXWOvLOQrCMK3z09UDDBrd
	 Ds0UeTW9qIV7g==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Ching-Te Ku <ku920601@realtek.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: coex: fix out-of-bounds read of report gnt_val
Date: Mon, 21 Dec 2026 11:57:47 -0500
Message-ID: <20261221171316.1184659-552-sashal@kernel.org>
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

From: Ching-Te Ku <ku920601@realtek.com>

[ Upstream commit 0a53612e780cd4f8b2d5196805c50168629562a5 ]

The firmware report control structures store gnt_val as either
struct rtw89_mac_ax_gnt or a u8[4] array, so each element is four
bytes wide. The destination dm->gnt_val[] uses struct
rtw89_btc_gnt_ctrl, which is eight bytes. Copying
sizeof(dm->gnt_val[i]) therefore read four bytes past the end of
every source element on each loop iteration, across all affected
report versions.

Bound the copy by the size of the source element instead, so the
memcpy never reads beyond the report field.

Signed-off-by: Ching-Te Ku <ku920601@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260916072238.62574-3-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

**Backport `0a53612e780c` to the checked-out v7.3.6 tree.** All six
affected report handlers copy eight bytes from a four-byte firmware
field. The upstream patch applies cleanly, the patched driver object
builds, and a focused test passed for both PHYs in all six report
formats. The verified consequence is incorrect data copied into driver
state. A crash or information disclosure remains unverified.

### Phase 1 — Commit message

- **1.1 Record:** The subsystem prefix is `wifi: rtw89: coex`. The
  action is `fix`. The subject identifies an out-of-bounds read of the
  firmware grant report.
- **1.2 Record:** The complete trailers are `Signed-off-by: Ching-Te Ku
  <ku920601@realtek.com>`, `Signed-off-by: Ping-Ke Shih
  <pkshih@realtek.com>`, and the `Link` to the original submission.
  There are no reporter, tester, reviewer, acknowledgment, `Fixes`, or
  stable trailers. [Original submission](https://patch.msgid.link/202609
  16072238.62574-3-pkshih@realtek.com)
- **1.3 Record:** The author identifies the root cause as using the
  destination element’s size for `memcpy`. The message describes four
  excess bytes per iteration. It gives no affected kernel release, crash
  trace, sanitizer finding, or observed user symptom.
- **1.4 Record:** This is an explicit memory-safety fix. The source and
  destination declarations substantiate the claim. [Grant
  types](</home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.h:1320>)

### Phase 2 — Diff and fix quality

- **2.1 Record:** The patch changes one function, `_chk_btc_report()`,
  in `drivers/net/wireless/realtek/rtw89/coex.c`. The diff is six
  insertions and six deletions.
- **2.2 Record:** Each replacement changes the copy length from
  `sizeof(dm->gnt_val[i])` to `sizeof(prpt->vN.gnt_val[i])` during
  normal control-report processing. The six branches have two distinct
  layouts. [Local copy sites](</home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:2045>) · [Report
  layouts](</home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.h:2907>)

  | Report format | Source per PHY | Where the old copy gets its extra
  four bytes |
  |---|---|---|
  | v4 | Packed four-byte `rtw89_mac_ax_gnt` | PHY 0 reads PHY 1’s
  grant. PHY 1 reads past the end of the active v4 report, within the
  larger report union. |
  | v5, v105, v7, v8, v9 | `u8[4]` | PHY 0 reads PHY 1’s grant. PHY 1
  reads the first four bytes of the following `bt_cnt` array. |

- **2.3 Record:** This is a source-field over-read. The driver first
  validates the incoming report length and copies it into its report
  union. The incorrect length is used in a subsequent copy *from that
  union*. A correctly sized firmware report therefore reaches the
  defect. [Length check and report copy](</home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:1995>)
- **2.4 Record:** The source expression gives the correct width in every
  changed branch. The corrected loops copy the four supplied bytes and
  leave the upper four destination bytes untouched. I found no explicit
  reader of `dm->gnt_val` in the driver. The distinct eight-byte v11
  format retains its full-width copy. [v11 handler](</home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:2247>)

### Phase 3 — Git history

- **3.1 Record:** `git blame` attributes the first five current copy
  sites to `b5bfb43844e1b` and the v9 site to `4bedf26e132c7`. The
  mismatch began earlier in `a20edfbc15a50`, which switched the first
  five copies from a four-byte grant destination to eight-byte `gnt_set`
  entries. `b5bfb43844e1b` subsequently redirected them to the equally
  wide `gnt_val`. All three commits entered mainline by v7.3-rc1 and are
  ancestors of this checkout. The first affected release series was
  v7.3.
- **3.2 Record:** There is no `Fixes` trailer to follow. The introducing
  diffs and ancestry checks above independently establish applicability.
- **3.3 Record:** Recent `coex.c` history includes `ffb7d6a1c62fa` for
  TDMA report parsing and `9c749a763bee0` for a GPIO check. Inspection
  of the current file confirms that all six grant copies still use the
  oversized length.
- **3.4 Record:** Ching-Te Ku is a regular coexistence contributor and
  authored the earlier grant-assignment change. Ping-Ke Shih, the second
  signatory, is the listed rtw89 maintainer.
  [MAINTAINERS](</home/sasha/linux-cve/MAINTAINERS:23044>)
- **3.5 Record:** The preceding series patch, `a4eb406f1705b`, changes
  `_send_fw_cmd()`. This candidate uses types and branches already
  present locally and applies and compiles independently.

### Phase 4 — Mailing-list evidence

- **4.1 Record:** `b4 dig` matched the exact patch ID to `[PATCH rtw-
  next 02/15]` dated September 16, 2026. `b4 dig -a` found v1 only. The
  retrieved 17-message thread contains a maintainer reply confirming
  series application to `rtw-next`. It contains no patch-specific
  objection, test report, or stable nomination. [Patch](https://patch.ms
  gid.link/20260916072238.62574-3-pkshih@realtek.com) · [Maintainer
  reply](https://lore.kernel.org/linux-wireless/4170fedf-
  ee05-496e-8b9a-f67fb367d33e@RTKEXHMBS05.realtek.com.tw/)
- **4.2 Record:** `b4 dig -w` and the saved message headers identify
  Ping-Ke Shih as sender, `linux-wireless@vger.kernel.org` as recipient,
  and `ku920601@realtek.com` on Cc. Maintainer sign-off is documented.
  Independent review or hardware testing is unverified.
- **4.3 Record:** The commit link leads to the patch submission. No
  separate bug report, affected-user count, or reporter-described
  severity was found in the retrieved thread.
- **4.4 Record:** The series covers RTL8922DE coexistence work,
  including host-to-firmware commands and additional report formats.
  Patch 02 corrects existing report paths and was verified in isolation.
  [Series cover letter](https://lore.kernel.org/linux-
  wireless/20260916072238.62574-1-pkshih@realtek.com/)
- **4.5 Record:** Broader stable-list discussion is **unverified**.
  Direct archive queries returned HTTP 403, and alternate web searches
  yielded no verifiable stable-list discussion.

### Phase 5 — Call paths and related code

- **5.1 Record:** `_chk_btc_report()` is the only changed function.
- **5.2 Record:** Its sole direct caller is `_parse_btc_report()`, which
  walks firmware reports. The receive path queues this coexistence event
  for wiphy work. [Parser call](</home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:2679>) · [Work
  dispatch](</home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/fw.c:9154>)
- **5.3 Record:** The relevant operations are report-type decoding,
  expected-length validation, `memcpy` into the report union, the per-
  PHY grant copy, and `_chk_btc_err()` accounting. The candidate changes
  only the grant copy length.
- **5.4 Record:** The verified path is device C2H receive →
  `rtw89_fw_c2h_work()` → `rtw89_fw_c2h_cmd_handle()` →
  `rtw89_btc_c2h_handle()` → `btc_fw_event()` → `_parse_btc_report()` →
  `_chk_btc_report()`. The event is `BTF_EVNT_RPT`. I found no direct
  unprivileged userspace entry point to submit this report. [Device
  receive](</home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/core.c:4088>) · [Report
  event](</home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:9798>)
- **5.5 Record:** The sibling v11 handler copies eight bytes from an
  eight-byte source. The v1 branch has no corresponding grant copy. The
  six patched branches account for all undersized `gnt_val` sources
  found in the driver.

### Phase 6 — Local applicability

- **6.1 Record:** `git describe HEAD` returned `v7.3.6` at
  `1a0388846138`. The Makefile agrees. All six buggy expressions are
  present in this checkout. [Local Makefile](</home/sasha/linux-
  cve/Makefile:2>)
- **6.2 Record:** `git apply --check --verbose` accepted all six hunks
  with a seven-line offset. No edit or prerequisite was needed. The
  patched `coex.o` built against the local kernel headers in a temporary
  directory.
- **6.3 Record:** Path-limited history and inspection of the current
  expressions found no equivalent local correction. The checked-out
  driver matches `HEAD`.

### Phase 7 — Subsystem context

- **7.1 Record:** **Peripheral, hardware-specific.** The affected
  subsystem is Realtek rtw89 Wi-Fi/Bluetooth coexistence. Its chip and
  firmware table selects all six affected report formats. [Version
  table](</home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:134>) · [Selection
  logic](</home/sasha/linux-
  cve/drivers/net/wireless/realtek/rtw89/coex.c:13320>)
- **7.2 Record:** The last 20 path-limited commits show active driver
  development, including report parsing, firmware compatibility, and
  coexistence fixes.

### Phase 8 — Impact and risk

- **8.1 Record:** Exposure is limited to kernels running rtw89 with a
  matching chip and firmware. Examples in the local table include
  RTL8852C using v4 and RTL8852B using v5, v105, v8, or v9 depending on
  firmware. The workspace `.config` disables `CONFIG_RTW89`, so the
  build verification explicitly targeted the driver object.
- **8.2 Record:** Every accepted control report in an affected format
  takes the faulty copy path for both PHYs. It requires neither
  malformed input nor a timing window. Field frequency and a direct
  unprivileged trigger are unverified.
- **8.3 Record:** **Medium severity on verified evidence.** The driver
  repeatedly copies unrelated bytes into its grant snapshot. The
  enclosing union bounds, lack of an identified reader, and absence of a
  reported crash limit the demonstrated impact. No allocation-boundary
  violation, disclosure, or hardware malfunction was established.
- **8.4 Record:** **Moderate benefit, low regression risk.** The patch
  removes a deterministic kernel over-read with six size-expression
  changes. The focused test verified that each PHY receives its own four
  bytes and that the destination tail is preserved.

### Phase 9 — Synthesis

- **9.1 Record:** The local defect, normal firmware trigger, clean
  application, successful object build, and six-format test favor
  backporting. The main limitation is the absence of a demonstrated
  downstream user symptom. Hardware behavior and broader stable-list
  discussion remain unverified.
- **9.2 Record:** The six requested criteria evaluate as follows. [Local
  stable rules](</home/sasha/linux-cve/Documentation/process/stable-
  kernel-rules.rst:9>)

  | Criterion | Result | Evidence |
  |---|---|---|
  | Obviously correct and tested | PASS | Source widths verified by
  compile-time assertions. Patched object built. All six corrected loops
  passed a focused execution test. |
  | Fixes a real bug affecting users | PASS | Matching hardware and
  firmware select a parser that over-reads on valid reports. |
  | Important issue | PASS | Repeatable kernel source-field over-read
  and incorrect driver state. Demonstrated severity is medium. |
  | Small and contained | PASS | Six replacements in one function. The
  standard-context patch is 58 lines including diff headers. |
  | No new feature or API | PASS | Only existing `memcpy` length
  expressions change. |
  | Applies to this tree | PASS | All six upstream hunks apply directly
  to v7.3.6. |

- **9.3 Record:** No exception category is needed. This qualifies as a
  driver bug fix.
- **9.4 Record:** Backport the single commit to this checkout. Its
  benefit follows from the verified source-field violation and the
  narrow, tested correction.

### Verification

| Phase | Actions and results |
|---|---|
| 1 | Checked the repository root, `git describe HEAD`, Makefile, and
project-memory location. The matching project had no memory directory. A
path-limited subject search found the commit on `origin/master`. `git
show` confirmed its message, author, and trailers. |
| 2 | Compared the supplied before/after blobs and the upstream commit
diff. `--numstat` gave `+6/−6`, and `git diff --check` passed. Inspected
`core.h` for field ordering and the enclosing union. |
| 3 | Ran line-limited blame on the six sites and grant declarations.
Inspected the introducing diffs, tested release and `HEAD` ancestry with
`git merge-base --is-ancestor`, and searched path-limited file, author,
and function history. |
| 4 | Ran `b4 dig -c`, `-a`, `-w`, and `-m`. Read the saved cover
letter, patch, recipients, and maintainer reply. `b4` reported an HTTP
503 on an auxiliary lookup but recovered the 17-message thread. Direct
web and stable-archive checks did not establish broader discussion. |
| 5 | Semcode was unavailable. Used `git grep`, `rg`, and source
inspection to trace callers, firmware-event dispatch, atomic-context
selection, report validation, grant-field references, and sibling
handlers. |
| 6 | Ran `git apply --check --verbose` against the checkout, applied
the exact diff to a temporary copy, built `coex.o`, and confirmed the
tracked driver still matches `HEAD`. |
| 7 | Checked `MAINTAINERS`, driver Kconfig and Makefile, the firmware-
version selection table, and the last 20 driver commits. |
| 8 | Compiled assertions for all six source widths, the destination
width, v11, the PHY count, and v4 union bounds. Executed the exact six
patched loops with distinct per-PHY data and sentinel destination tails.
An initial harness build used a conflicting `noinline` spelling. After
correction, every check passed. No hardware or full-kernel runtime test
was performed. |
| 9 | Compared the verified scope, behavior, application, and test
results with the rules in the checked-out tree. The verdict does not
rely on an inferred crash, disclosure, or stable nomination. |

**YES**

 drivers/net/wireless/realtek/rtw89/coex.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/coex.c b/drivers/net/wireless/realtek/rtw89/coex.c
index e4abb61c0bacf..d17c10d759ec5 100644
--- a/drivers/net/wireless/realtek/rtw89/coex.c
+++ b/drivers/net/wireless/realtek/rtw89/coex.c
@@ -2050,7 +2050,7 @@ static u32 _chk_btc_report(struct rtw89_dev *rtwdev,
 
 			for (i = RTW89_PHY_0; i < RTW89_PHY_NUM; i++)
 				memcpy(&dm->gnt_val[i], &prpt->v4.gnt_val[i],
-				       sizeof(dm->gnt_val[i]));
+				       sizeof(prpt->v4.gnt_val[i]));
 
 			bt->bcnt[BTC_BCNT_HIPRI_TX] =
 				le32_to_cpu(prpt->v4.bt_cnt[BTC_BCNT_HI_TX]);
@@ -2082,7 +2082,7 @@ static u32 _chk_btc_report(struct rtw89_dev *rtwdev,
 
 			for (i = RTW89_PHY_0; i < RTW89_PHY_NUM; i++)
 				memcpy(&dm->gnt_val[i], &prpt->v5.gnt_val[i],
-				       sizeof(dm->gnt_val[i]));
+				       sizeof(prpt->v5.gnt_val[i]));
 
 			bt->bcnt[BTC_BCNT_HIPRI_TX] =
 				le16_to_cpu(prpt->v5.bt_cnt[BTC_BCNT_HI_TX]);
@@ -2109,7 +2109,7 @@ static u32 _chk_btc_report(struct rtw89_dev *rtwdev,
 
 			for (i = RTW89_PHY_0; i < RTW89_PHY_NUM; i++)
 				memcpy(&dm->gnt_val[i], &prpt->v105.gnt_val[i],
-				       sizeof(dm->gnt_val[i]));
+				       sizeof(prpt->v105.gnt_val[i]));
 
 			bt->bcnt[BTC_BCNT_HIPRI_TX] =
 				le16_to_cpu(prpt->v105.bt_cnt[BTC_BCNT_HI_TX_V105]);
@@ -2135,7 +2135,7 @@ static u32 _chk_btc_report(struct rtw89_dev *rtwdev,
 
 			for (i = RTW89_PHY_0; i < RTW89_PHY_NUM; i++)
 				memcpy(&dm->gnt_val[i], &prpt->v7.gnt_val[i],
-				       sizeof(dm->gnt_val[i]));
+				       sizeof(prpt->v7.gnt_val[i]));
 
 			bt->bcnt[BTC_BCNT_HIPRI_TX] =
 				le16_to_cpu(prpt->v7.bt_cnt[BTC_BCNT_HI_TX_V105]);
@@ -2167,7 +2167,7 @@ static u32 _chk_btc_report(struct rtw89_dev *rtwdev,
 
 			for (i = RTW89_PHY_0; i < RTW89_PHY_NUM; i++)
 				memcpy(&dm->gnt_val[i], &prpt->v8.gnt_val[i],
-				       sizeof(dm->gnt_val[i]));
+				       sizeof(prpt->v8.gnt_val[i]));
 
 			bt->bcnt[BTC_BCNT_HIPRI_TX] =
 				le16_to_cpu(prpt->v8.bt_cnt[BTC_BCNT_HI_TX_V105]);
@@ -2212,7 +2212,7 @@ static u32 _chk_btc_report(struct rtw89_dev *rtwdev,
 
 			for (i = RTW89_PHY_0; i < RTW89_PHY_NUM; i++)
 				memcpy(&dm->gnt_val[i], &prpt->v9.gnt_val[i],
-				       sizeof(dm->gnt_val[i]));
+				       sizeof(prpt->v9.gnt_val[i]));
 
 			bt->bcnt[BTC_BCNT_HIPRI_TX] =
 				le16_to_cpu(prpt->v9.bt_cnt[BTC_BCNT_HI_TX_V105]);
-- 
2.53.0

