Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874416;
	b=xGc2cvpX6e4a+B148rJhk6Hzwfp8sP0RlMrKpwck7MwvYVjPcrJbKl89hqNjz7oDGLBq
	 kFBmNluVU3tXoc5Ee6CxiCXdOOW/zNp1bfPOKYUGwIXmqLzJ55A1hDMEp3/BkuGon4hoD
	 POGRzsajqHkvesxc80/7TpJpdyr8Kke4RogRLBT9tsnlSLtXMkQuWtCwsFH316KqmzxP5
	 nnTb1u4E7NVKPiFSUlUdijVbwRGq8AK2LMUA9hC8G4S3QTiqQ4aCfR/xtAqVHllM9uqsK
	 d95HNb47pHBfXdLs33vZbnnpJ/xunQf3/tfkkjgYEPZRby7WNIKmHg8oX+5aNkdAvcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874416;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=gh4Q8QHN8IHqcQTwtmjhgdwFSitQmqw4X69iW71Lbfc=;
	b=vKSQIihU1jwwxppfHhehX1WduX0cuFbDoBM7tG/zqZXwKz+y+ovC9KfWtywIX40oyyXQ
	 tRj61utAJ3caeD49OORkjXZ1IMq74y2mOAXz6wjWrZGPmZd0NDMIJu50Qp3cTZ+W8nMbL
	 /CzNdFwdj87FYYarMlK7K0UjJAObliPyltu8yjc7Xh/pWHTQsFY1PU+fWk0Pj+WWlJkB6
	 QRjccjy617ExyJEnluoEOuKaQEg4DOKJvEdzGSAs98Jk0+sBq/c3TqezqTGxJJm2BmzaD
	 neC1tj/8cR3CBkerVLvxCai2pHmL5+4Eo6o4ljqgJYI0YDF/Mnp8+rPRwSoZ4260NOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ms2U8qdL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8D1607C896;
	Mon, 21 Dec 2026 17:33:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ms2U8qdL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52B1F1F000DA;
	Mon, 21 Dec 2026 17:33:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874415;
	bh=gh4Q8QHN8IHqcQTwtmjhgdwFSitQmqw4X69iW71Lbfc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ms2U8qdLChn94mhhkkpibAgo7o5oevrp3uv3o4c3lC62cOpqXWlY68prcw3pLA3+Q
	 /IHxCXgRdVWpyebt8nabqe/KUKCXda9UMXXJtpiBbX69DU/y6KAEtxlc6djf95r489
	 zqfcErfWlcwny1qu93u7iacn6xq0KlNJyrKgWzd3QKCIW1va8QXrZR3dZn6oqWHTX8
	 kTDYC6oTtMhDyEhGCnlMW93F6oDh/bj6azCOzZ2zDcgkW1IuqmPc2yQSJry51rur0Y
	 z+ohZV2jE2rsIpZXMFS00SAMz0nWzbPLpZ1XJ2etpJbieP8aJUw2IpTEET/ccM63gM
	 Q/WKFlKk4DuNQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Zong-Zhe Yang <kevin_yang@realtek.com>,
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
Subject: [PATCH AUTOSEL 7.3] wifi: rtw89: fw: cmd_ofld_flush always reset counter
Date: Mon, 21 Dec 2026 11:59:24 -0500
Message-ID: <20261221171316.1184659-649-sashal@kernel.org>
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

From: Zong-Zhe Yang <kevin_yang@realtek.com>

[ Upstream commit a6e919d1473f4bdab0da5f67c7169e8f05871adb ]

Callers expect cmd offload counter is reset after flushing, and then
use counter++ with array index. Previously, it might cause OOB since
cmd_ofld_flush gets an error, e.g out of memory, and does not reset
the cmd offload counter. Fix cmd_ofld_flush to always reset it.

Resolve OVERRUN (Out-of-bounds write) reported by Coverity.
Pass info to cmd_ofld_flush to make Coverity aware the changes on
cmd offload counter.

Signed-off-by: Zong-Zhe Yang <kevin_yang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260909070004.35353-8-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

Backport `a6e919d1473f` to the checked-out **Linux v7.3.6** tree. Its
rtw89 driver can write past a 125-entry command array when flushing a
full batch fails. The patch fixes both error exits, applies without
edits, and passed 12 isolated tests of the patched helper. The tests
used mocked firmware operations. Hardware behavior remains unverified.

### Phase 1 — Commit message

| Step | Record: |
|---|---|
| 1.1 Subject | Subsystem `wifi: rtw89: fw`. The action is “reset.” The
stated intent is to reset the command-offload counter on every flush
exit. |
| 1.2 Tags | `Signed-off-by: Zong-Zhe Yang <kevin_yang@realtek.com>` and
`Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>`. The sole `Link:`
points to the [original patch](https://patch.msgid.link/20260909070004.3
5353-8-pkshih@realtek.com). There are no `Fixes:`, `Reported-by:`,
`Tested-by:`, `Reviewed-by:`, `Acked-by:`, or stable `Cc:` trailers. |
| 1.3 Body | The author attributes an `OVERRUN` finding to Coverity. A
flush error leaves the counter at capacity, and the caller uses it as
its next array index. The message gives allocation failure as an
example. It provides no affected version, crash trace, or hardware
incident. |
| 1.4 Hidden fix | The body explicitly identifies the out-of-bounds
write. Passing `info` helps static analysis follow the state change.
Routing the error exits through the reset is what fixes the bug. |

### Phase 2 — Diff and correctness

| Step | Record: |
|---|---|
| 2.1 Inventory | One file, `drivers/net/wireless/realtek/rtw89/fw.c`,
with **7 additions and 6 deletions**. The three changed functions are
`rtw89_fw_cmd_ofld_flush()`, `rtw89_fw_cmd_ofld_unpack()`, and
`rtw89_fw_cmd_ofld_enqueue()`. |
| 2.2 Five hunks | **1.** Flush takes the caller’s `info` pointer.
**2.** Failed skb allocation jumps to the reset. **3.** Failed
transmission still frees the skb, then jumps to the reset. Successful
transmission still honors the accumulated delay before resetting. **4.**
Unpack passes `info` when closing the outermost nonempty batch. **5.**
Enqueue passes `info` when flushing a full batch. |
| 2.3 Mechanism | The valid indices are 0–124. In v7.3.6, either error
returns with `cnt == 125` on a full batch. Enqueue then takes
`&info->cmds[info->cnt++]` and writes the command there. The array is
the last member of the allocated structure. Resetting `cnt` makes the
next write use index zero. [Enqueue](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:12685) · [Array
definition](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.h:3239) |
| 2.4 Quality | Both failure paths clear `cnt` and `accu_delay`
together. The behavioral trade-off is that a failed batch is discarded.
The existing flush interface returns `void`, and neither caller
implements error recovery. The change adds no lock, allocation, or
public interface. |

### Phase 3 — Git history

| Step | Record: |
|---|---|
| 3.1 Blame | `ae3d327515f2`, “wifi: rtw89: add IO offload support via
firmware,” introduced both early returns, the capacity check, and the
indexed write. Release ancestry places its first mainline release at
v7.2. It is an ancestor of local `HEAD`. |
| 3.2 Introducing commit | There is no `Fixes:` target. Inspecting the
blame-identified commit independently confirmed that it introduced
firmware batching and the faulty flush contract together. |
| 3.3 Related history | Local commit `730dbda6dc70` changes the firmware
source field for delay commands. Its diff touches neither flush cleanup
nor array indexing. The candidate was posted in a series and works
independently of its neighbors. |
| 3.4 Author | Path-limited history shows Zong-Zhe Yang repeatedly
contributed to rtw89, including firmware and bounds fixes. The local
`MAINTAINERS` entry names co-signatory Ping-Ke Shih as the rtw89
maintainer. [Maintainer entry](/home/sasha/linux-cve/MAINTAINERS:23044)
|
| 3.5 Prerequisites | The batching implementation, state fields, and
both callers exist locally. No preparatory patch is needed. |

### Phase 4 — Mailing-list evidence

| Step | Record: |
|---|---|
| 4.1 Submission and review | `b4 dig` matched the exact patch ID to
**07/15**, posted September 9, 2026. `b4 dig -a` found v1 only. The
retrieved thread contains a series-application reply and no patch-
specific objection, requested revision, test report, or stable
nomination. [Submission thread](https://lore.kernel.org/linux-
wireless/20260909070004.35353-8-pkshih@realtek.com/) |
| 4.2 Recipients | `b4 dig -w` listed Ping-Ke Shih, `linux-
wireless@vger.kernel.org`, and the Realtek addresses `dian_syuan0116`,
`echuang`, `phhuang`, and `kevin_yang`. Maintainer sign-off is
documented. Independent review is unverified. |
| 4.3 Bug report | The linked submission identifies Coverity as the
source. It contains no separate Coverity report, reproducer, or
affected-user count. |
| 4.4 Series | The cover letter groups patches 05–08 as Coverity fixes.
The adjacent patches address `ctrl_sco_cck` bounds and TX queue flag
storage. Neither supplies code used by this fix. [Series cover
letter](https://lore.kernel.org/linux-
wireless/20260909070004.35353-1-pkshih@realtek.com/) |
| 4.5 Stable discussion | Broader stable-list discussion is
**unverified**. Direct lore searches returned HTTP 403, a mirror timed
out, and indexed searches returned no results. The original wireless
thread was retrievable in mailbox format. |

### Phase 5 — Code semantics and reachability

| Step | Record: |
|---|---|
| 5.1 Functions | Flush, unpack, and enqueue change. The neighboring
pack function is diff context. |
| 5.2 Callers | Flush has two direct callers, enqueue at capacity and
unpack at the end of a batch. Nine helpers call enqueue: three MAC write
widths, three PHY write widths, RF write, microsecond delay, and
millisecond delay. Unpack is an I/O callback. Both direct flush callers
assert the wiphy lock. [Driver I/O operations](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:12912) |
| 5.3 Callees | Flush allocates an skb, copies the commands, sets the
firmware header, and calls `rtw89_h2c_tx()`. Allocation can return
`NULL`. Transmission can return an error. Flush frees the skb on
transmission failure and sleeps for the accumulated delay after success.
[Allocator](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:78) · [Transmit
helper](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:1373) |
| 5.4 Reachability | Ordinary interface bring-up can invoke the mac80211
start callback, `rtw89_core_start()`, and packed baseband register
initialization. The PHY write callback then reaches enqueue. This
establishes a device-operation path. Independent unprivileged control
over the failure is unverified. [Interface open](/home/sasha/linux-
cve/net/mac80211/iface.c:1472) · [Driver start](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/core.c:6691) · [Packed
initialization](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/phy.c:1894) |
| 5.5 Similar patterns | A driver-wide search found this single
`cmds[info->cnt++]` site. All nine enqueue callers share the corrected
helper. |

### Phase 6 — Local applicability

| Step | Record: |
|---|---|
| 6.1 Presence | `HEAD` is `1a0388846138`, tagged **v7.3.6**. Its `fw.c`
contains both early returns before the reset and the unchecked write
after flush. [Local flush](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:12608) |
| 6.2 Application | `git apply --check --verbose` accepted all five
hunks. Each had a 38-line offset. No source adjustment was required. |
| 6.3 Equivalent fix | The current source still exhibits the defect. The
scoped history search found no counter-reset fix, and inspection of the
related delay-command commit confirmed it addresses a different field. |

### Phase 7 — Subsystem context

| Step | Record: |
|---|---|
| 7.1 Criticality | **PERIPHERAL** by reach. The code belongs to
Realtek’s rtw89 wireless driver, and firmware command offload has an
additional USB and chip-capability gate. |
| 7.2 Activity | The latest 20 local rtw89 commits include USB,
firmware, coexistence, scan, and hardware fixes. Line blame shows the
affected control flow survived that activity unchanged. |

### Phase 8 — Impact and risk

| Step | Record: |
|---|---|
| 8.1 Affected users | In this checkout, only the 8852C chip definition
sets `support_fw_cmd_ofld` to true. USB adapters bound through
`CONFIG_RTW89_8852CU` use that definition. Successful allocation of
offload state selects the affected operations. [Selection
logic](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/fw.c:12927) · [Chip
capability](/home/sasha/linux-
cve/drivers/net/wireless/realtek/rtw89/rtw8852c.c:3207) |
| 8.2 Trigger | Firmware must be ready, packing must be active, and
flushing a full batch must encounter an allocation or transmit error.
The driver batches register-table writes during initialization. Field
frequency is unknown. No race is required. |
| 8.3 Severity | **CRITICAL consequence** under the requested rubric:
the driver writes beyond a kernel allocation. The exact outcome on
hardware, including whether it crashes, is unverified. |
| 8.4 Benefit and risk | **High benefit for affected devices, low
regression risk.** The fix prevents a concrete memory-corruption path.
Its cost on failure is loss of the unsent batch. The isolated tests
confirmed the reset, skb cleanup, and delay behavior across both
failures and success. |

### Phase 9 — Synthesis and stable rules

| Step | Record: |
|---|---|
| 9.1 Balance | Direct source evidence, a reachable driver path, a clean
application, and passing helper tests favor backporting. The hardware
scope is narrow, failed commands are discarded, and hardware testing and
field incidence remain unverified. |
| 9.2 Stable criteria | **1. Correct and tested — PASS.** All 12
isolated patched-helper cases passed. **2. Real bug — PASS.** A failed
full-batch flush leaves an invalid index in local code. **3. Important —
PASS.** The consequence is kernel memory corruption. **4. Contained —
PASS.** One file, +7/−6. **5. No new feature or API — PASS.** Only a
private helper signature and its error handling change. **6. Applies
locally — PASS.** All five hunks apply. [Local stable
rules](/home/sasha/linux-cve/Documentation/process/stable-kernel-
rules.rst:8) |
| 9.3 Exceptions | No exception is needed. This qualifies as a memory-
safety fix. |
| 9.4 Decision | Backport the upstream patch as written to v7.3.6. |

### Verification

- **Phase 1.** Matched the supplied subject and blob IDs to
  `a6e919d1473f` in local Git. Read its complete message and trailers.
- **Phase 2.** Inspected `git show --numstat`, all five diff hunks, the
  local state structure, and the post-flush writes. `git diff --check`
  passed.
- **Phase 3.** Ran line-limited blame, inspected `ae3d327515f2`, and
  checked ancestry against v7.1, v7.2-rc1, v7.2, and `HEAD`. Read file-
  and author-limited histories, the delay-command diff, and
  `MAINTAINERS`.
- **Phase 4.** Ran `b4 dig -c`, `-a`, and `-w`. Read the original
  17-message mailbox, including the cover letter and maintainer reply.
  The web viewer and broader archive searches had the limitations
  recorded in 4.5.
- **Phase 5.** Semcode was unavailable. Local source searches and
  function-body inspection verified both flush callers, all nine enqueue
  callers, the I/O dispatch, the skb error paths, and the mac80211
  startup chain.
- **Phase 6.** Verified the release tag, Makefile version, and that
  working-tree `fw.c` matched `HEAD`. Ran the forward apply check and
  searched local file history for an equivalent fix.
- **Phase 7.** Inspected the last 20 local rtw89 commits and checked the
  USB and chip-selection logic.
- **Phase 8.** Applied the patch to a temporary copy of local `fw.c` and
  confirmed its flush helper matched upstream. Compiled and ran that
  helper with the local command structures and mocked I/O. All
  combinations of success, allocation failure, and send failure passed
  for partial and full batches, with zero and nonzero delay. The
  checkout’s `.config` disables rtw89. A full driver build, hardware
  run, and independent field failure rate remain unverified.
- **Phase 9.** Checked the local stable rules and confirmed the
  candidate’s mainline ancestry. The initial sandbox launcher exhausted
  temporary-file inodes. The verification commands subsequently
  completed outside that launcher, and the final `fw.c` comparison
  matched `HEAD`.

**YES**

 drivers/net/wireless/realtek/rtw89/fw.c | 13 +++++++------
 1 file changed, 7 insertions(+), 6 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/fw.c b/drivers/net/wireless/realtek/rtw89/fw.c
index 2525ddba86af8..57b5e741e4797 100644
--- a/drivers/net/wireless/realtek/rtw89/fw.c
+++ b/drivers/net/wireless/realtek/rtw89/fw.c
@@ -12602,9 +12602,9 @@ static int rtw89_fw_cmd_ofld_pack(struct rtw89_dev *rtwdev)
 	return 0;
 }
 
-static void rtw89_fw_cmd_ofld_flush(struct rtw89_dev *rtwdev)
+static void rtw89_fw_cmd_ofld_flush(struct rtw89_dev *rtwdev,
+				    struct rtw89_fw_cmd_ofld_info *info)
 {
-	struct rtw89_fw_cmd_ofld_info *info = rtwdev->fw_cmd_ofld_info;
 	struct sk_buff *skb;
 	int ret;
 	u32 len;
@@ -12613,7 +12613,7 @@ static void rtw89_fw_cmd_ofld_flush(struct rtw89_dev *rtwdev)
 	skb = rtw89_fw_h2c_alloc_skb_with_hdr(rtwdev, len);
 	if (!skb) {
 		rtw89_err(rtwdev, "alloc skb fail\n");
-		return;
+		goto out;
 	}
 
 	skb_put_data(skb, info->cmds, len);
@@ -12628,12 +12628,13 @@ static void rtw89_fw_cmd_ofld_flush(struct rtw89_dev *rtwdev)
 	if (ret) {
 		rtw89_err(rtwdev, "failed to send cmd ofld\n");
 		dev_kfree_skb_any(skb);
-		return;
+		goto out;
 	}
 
 	if (info->accu_delay)
 		fsleep(info->accu_delay);
 
+out:
 	info->cnt = 0;
 	info->accu_delay = 0;
 }
@@ -12653,7 +12654,7 @@ static int rtw89_fw_cmd_ofld_unpack(struct rtw89_dev *rtwdev)
 	if (info->cnt == 0)
 		return 0;
 
-	rtw89_fw_cmd_ofld_flush(rtwdev);
+	rtw89_fw_cmd_ofld_flush(rtwdev, info);
 
 	return 0;
 }
@@ -12680,7 +12681,7 @@ static int rtw89_fw_cmd_ofld_enqueue(struct rtw89_dev *rtwdev,
 		return -EFAULT;
 
 	if (info->cnt >= ARRAY_SIZE(info->cmds))
-		rtw89_fw_cmd_ofld_flush(rtwdev);
+		rtw89_fw_cmd_ofld_flush(rtwdev, info);
 
 	h2c = &info->cmds[info->cnt++];
 
-- 
2.53.0

