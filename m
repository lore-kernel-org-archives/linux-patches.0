Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874804;
	b=F++Jg1WHokaQzh4rczWZxaq+yIAPiFuE63ty/x/Yu+yM0bE9P//C/MFhy7ilhpjtRKrA
	 oCg6u6wMmI7vMDixz0qPjseyFevzO4r+TcCURtByocNRnm9EdNattZW5Ngan2lyx17sPD
	 3L4T/9/M3TP6vsGl3C2az/Be7UmSsYOAP3ypJqUoPnQ968WRNWWFo9L6R/OVF5nu1QbOb
	 ZEqijK4MJ/XoneEnnWCAqzn8t5OiVDFVLtUhcOs4Ss7TImip0VwXsZA59YyR21y8XIPGu
	 l3R90czjPIqo1xTZrr+iYtArcDcjbwf5sPV3quc87IzQG+dWCUZE2pFq2W9Nwa9vWnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874804;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=Ccsy2GUVPvfHpQtWmpAneL6v4nk4TM2s26sdB/KTShw=;
	b=JBfjcHxfLPGFwMUNIva+RikvK0OVmGqOjmIPtLqF8s/3YjoMejTK2BcJSG7Zj5LYxVkb
	 C1jvKfGpVbpgOtf8ndz0UjXdOnghu+DLYRgti+CJOYnIpV2q7ZLMt4i1tAY2fWd9tdRAG
	 OTIZLU3BnNQ0mr3ygtpeiQsn9wPZyurzTNaf6vs9ab3K4KQzzghCbBWiLNvvZOoL9O080
	 crLw1wL8a4QzjxaWbjVEg9KYdQ0U11++Ne87zWLDOwmhQj9so7fpGpobhCYiDA/t5VYtU
	 9TQ8nt4snDEzUwAm3fxpzmayLDzqqr3697lCLCQRISmTmMt471+3yJQ/mitWtFKoghw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifJgB8OS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3864C607254D;
	Mon, 21 Dec 2026 17:40:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ifJgB8OS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9261B1F000DE;
	Mon, 21 Dec 2026 17:40:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874803;
	bh=Ccsy2GUVPvfHpQtWmpAneL6v4nk4TM2s26sdB/KTShw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ifJgB8OSC/qM9MCCy1l96CsjvIgArTkzFPC6yTj1h2cdhGSvOQtSvgkTjTrClBcAw
	 py6bkd0jJ2ZClhpwyCmQJVbsZtp/ZzEYFXvCQp2GLwxIl2H03l0GxeoLv8UWN/TT8e
	 0GVp21kqSLzK3rxbIC4IV2pmP+UwFaHXCOZoCRwjeCWmSemEkvYNji3XSjokK+GcEq
	 zmpWaCC/UuFeKCiYtdzifIpegMo32Hwu+wKJW4+tMrgiOFcaqWqD40srxs34SEsENB
	 mumXADbDJpkd4TdSJ7tyqJ9lz/vMbG7hwsKhcXN/u3CopNsfD7fIkXAynem8xCiDwx
	 dK0Pz9wZwmCgQ==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	johannes@sipsolutions.net,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: nl80211: fix BSS reference leak
Date: Mon, 21 Dec 2026 12:03:04 -0500
Message-ID: <20261221171316.1184659-869-sashal@kernel.org>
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

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit 2a0abc320a806ce982b24b7e4610285ab4d6461a ]

In case nl80211_process_links() returns an error during
a multi-link reconfiguration request, BSS entries might
leak (if it already has one but fails on a further link).
Fix it by jumping to the out label that handles this.

Link: https://patch.msgid.link/20261010143543.184032-2-johannes@sipsolutions.net
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.y. It's a one-line, obviously
correct fix for a real reference leak, the buggy code is in this tree,
and the patch applies cleanly.

## Phase 1: Commit message
- **1.1** Subsystem is `wifi: nl80211`. The verb is "fix". The claimed
  intent is to fix a BSS reference leak when the multi-link
  reconfiguration request fails partway.
- **1.2** Tags: `Link:` to patch.msgid
  (20261010143543.184032-2-johannes@sipsolutions.net) and the SoB of
  Johannes Berg, who is the wireless maintainer. There is no Reported-
  by, Tested-by, Reviewed-by, Fixes or Cc: stable.
- **1.3** The body says that if `nl80211_process_links()` fails after it
  has already looked up a BSS for an earlier link, that BSS reference
  leaks. The fix jumps to the existing `out:` cleanup label.
- **1.4** This is not a hidden fix. It is an explicit refcount leak fix.

## Phase 2: Diff
- **2.1** One file, +1/-1, in `nl80211_assoc_ml_reconf()`. Surgical.
- **2.2** Before: when `nl80211_process_links()` failed, the function
  did `return err` directly, so any `req.add_links[i].bss` already taken
  stayed referenced. After: it does `goto out`, which calls
  `cfg80211_put_bss()` on every `req.add_links[]` entry.
- **2.3** Category is a refcount leak.
  - `nl80211_process_links()` (nl80211.c:13123) loops over links. Each
    `nl80211_assoc_bss()` → `__cfg80211_get_bss()` takes a reference.
  - Later iterations can fail with `return -EINVAL` or `PTR_ERR`: a
    missing link ID, a duplicate link ID, a failed BSS lookup,
    fragmented elements or non-inheritance elements. They return without
    dropping the references taken by earlier iterations.
  - The sibling caller `nl80211_associate()` already does `goto free` on
    the same error (nl80211.c:13353-13355). Only the reconf caller was
    wrong.
- **2.4** The fix is obviously correct:
  - `req` is zero-initialised (`= {}`).
  - `cfg80211_put_bss()` returns early on NULL (scan.c:3418).
  - The `out:` label is already used by the `-EINVAL` validation path
    just below.
  - Regression risk is essentially nil.

## Phase 3: Git history
- **3.1** git blame shows the early `return err` came from
  65c1c041798484 ("Add support for dynamic addition/removal of links",
  Ilan Peer). Its describe is acpi-6.14-rc1-2~…, which places it in the
  v6.14 cycle.
- **3.2** There is no Fixes: tag. The effective culprit is
  65c1c041798484, which is present in this tree.
- **3.3** The upstream commit is 2a0abc320a806, found in all-next and
  first in next-20261014. It is not yet in the local master ref. It is a
  standalone single patch, not part of a series.
- **3.4** The author is the wireless subsystem maintainer.
- **3.5** No prerequisites. `git apply --check` against this tree
  succeeds; the only hunk applies at offset -538.

## Phase 4: Mailing list
- **4.1** `b4 dig -a` found one revision, v1 "[PATCH wireless-next]
  wifi: nl80211: fix BSS reference leak", dated 2026-10-10.
- **4.2** It was sent to linux-wireless and applied by the maintainer
  himself.
- **4.3** No bug report is linked. The fix came from code inspection.
- **4.4** The `b4 mbox` thread has one message: no replies, no NAKs, no
  stable discussion.
- **4.5** The lei search of lore for stable-list discussion timed out.
  **UNVERIFIED.**

## Phase 5: Code semantics
- **5.1** Modified function: `nl80211_assoc_ml_reconf()`.
- **5.2** Its only caller is the genl op `NL80211_CMD_ASSOC_MLO_RECONF`,
  with `GENL_UNS_ADMIN_PERM` and `NEED_NETDEV_UP`.
- **5.3** The callees involved are `__cfg80211_get_bss` → `bss_ref_get`
  (refcount++), and `cfg80211_put_bss` → `bss_ref_put` (frees the entry
  when the count hits 0).
- **5.4** Reachability:
  - The path is reachable from userspace over nl80211 by a netns-admin
    process.
  - It needs a station or P2P-client interface that has `valid_links`
    (an MLO connection).
  - It needs a request whose second-or-later link fails, for example
    because that link's BSS has expired from the scan cache (`-ENOENT`).
  - wpa_supplicant's link reconfiguration could plausibly hit this
    naturally. That is my inference, not verified.
- **5.5** The sibling `nl80211_associate()` already handles this
  correctly with `goto free`.

## Phase 6: This tree
- **6.1** The tree is v7.3.6. Lines 19395-19396 of nl80211.c have
  exactly the buggy `return err`.
- **6.2** The patch applies cleanly.
- **6.3** There is no other fix for this in v7.3..HEAD.

## Phase 7: Subsystem
- **7.1** The code is in net/wireless (cfg80211), an important
  subsystem. The leaking path is MLO-specific.
- **7.2** The file is actively developed.

## Phase 8: Impact and risk
- **8.1** Affected users are those on MLO-capable Wi-Fi 7 hardware
  (station or P2P-client).
- **8.2** Triggering takes a failed multi-link reconfiguration request
  and needs netns admin. Each failure leaks one reference.
- **8.3** Each leaked reference keeps a `cfg80211_internal_bss` and its
  IEs allocated forever. `bss_free` only runs when the refcount reaches
  0, and the `cfg80211_dev_free` flush only drops the list reference.
  Repeated failures give unbounded kernel memory growth. Severity is
  MEDIUM.
- **8.4** Benefit is moderate. Risk is minimal: one line, reusing an
  existing cleanup label.

## Phase 9: Synthesis
- **9.1**
  - For: a real refcount leak; an obvious one-line fix by the
    maintainer; the bug has been present since 6.14, so this tree has
    it; applies cleanly; the sibling caller already uses the same
    pattern.
  - Against: no user report; the trigger needs MLO hardware and a failed
    reconf request.
  - Unresolved: stable-list history.
- **9.2**
  1. Obviously correct and tested: PASS. Correct by inspection and in
     linux-next.
  2. Fixes a real bug: PASS.
  3. Important issue: PASS, at moderate severity (a memory leak
     reachable from userspace).
  4. Small and contained: PASS (+1/-1).
  5. No new features or APIs: PASS.
  6. Applies to this tree: PASS.
- **9.3** No exception category applies.

## Verification
- [Phase 1] Read the message and tags with `git show 2a0abc320a806`:
  only Link: and SoB.
- [Phase 2] Read `nl80211_process_links()` (nl80211.c:13123-13190):
  early returns after taking BSS references on earlier links are
  confirmed.
- [Phase 2] `nl80211_associate()` (13353-13355) uses `goto free` on the
  same error.
- [Phase 2] `cfg80211_put_bss()` is NULL-safe (scan.c:3418).
- [Phase 3] git blame at 19388-19397 points to 65c1c041798484, and `git
  describe --contains` places it in the v6.14 cycle.
- [Phase 3] The upstream commit 2a0abc320a806 is in all-next, first
  reached via next-20261014.
- [Phase 3] `git apply --check` on HEAD succeeded, with offset -538.
- [Phase 4] `b4 dig -a` showed a single v1. `b4 mbox` showed one message
  with no replies.
- [Phase 4] The lei stable search timed out. **UNVERIFIED.**
- [Phase 5] The genl op table (around line 20672) shows
  `GENL_UNS_ADMIN_PERM` and `NEED_NETDEV_UP`.
- [Phase 5] `bss_ref_get` and `bss_ref_put` in scan.c show the refcount
  semantics.
- [Phase 6] `git describe HEAD` gives v7.3.6, and the buggy `return err`
  is present at 19395-19396.
- UNVERIFIED: that wpa_supplicant hits this failure path in real-world
  use.

**YES**

 net/wireless/nl80211.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/wireless/nl80211.c b/net/wireless/nl80211.c
index 258580298a283..803f62247b254 100644
--- a/net/wireless/nl80211.c
+++ b/net/wireless/nl80211.c
@@ -19415,7 +19415,7 @@ static int nl80211_assoc_ml_reconf(struct sk_buff *skb, struct genl_info *info)
 					    IEEE80211_MLD_MAX_NUM_LINKS,
 					    NULL, 0, info);
 		if (err)
-			return err;
+			goto out;
 
 		for (link_id = 0; link_id < IEEE80211_MLD_MAX_NUM_LINKS;
 		     link_id++) {
-- 
2.53.0

