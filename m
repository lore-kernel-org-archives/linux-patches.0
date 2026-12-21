Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874012;
	b=jGyrbEc9uE97k/k/KyCeri0uHcQ0+duHcEL9HBBVxiBn+dOrqihRN8fUzgq83QvV71Ns
	 XJyzGkn4k2V7DB80z+69dLAuFen6I3YpK1lQxd938VIT9ONb9VvZDMz7s7wPRcw0B6mlj
	 /E4tvLHGks3RhKGV3mp3jJufnVUwqhbfesLB0Ho/Lboi+XoXjcmuAgCu83B+x3q1sgBmL
	 gGXTIP7rhJmH82ltctol/Aaxn6gvc1z9g3ll73FXMhpDZLZxF+zar+ZPJkoif9mbSasWx
	 rs1VnG8/2f6AxCW0XMAg+c5EUXssNu0H/rLztk5rIw/1ZIEMmETc6BaA6uMOIBW9qpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874012;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=v4CjM1PcEFKWF/oYgfmHRad895bf3Koa54AwjeEA4vc=;
	b=2IJfLIyxlgqhNmQClo9V2/2gdalsDPO5ciEKRmP8cKZDxfmvbDExCd+L44RfV+Fe+jKp
	 B7fBD/sKM5/SWp6pjTniotUC75MWk/C+lprTEhYIxY8gDbidSUY7K16H7Xmt/jJcRFPd7
	 Ri262qdB7wvOc5zHpCwTNumpoHWuxLTNIhDU9zMcKkrUN9EK/Tph+fDRhf+K6alQvTG7i
	 jj/0q3x/n1ng99M2BLIc+sYLmoewQrGTNQQmXA3iWy1L22VYh9WDMd0FrKpzfuprvKl5P
	 icd83ScX0dM9b+nDs4pkeG1alFqoWlXVdF/JEbh1PMYYMZTQ9jdnxlxrIYHR82WVEhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q99LIcPL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F65360D70F2;
	Mon, 21 Dec 2026 17:26:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Q99LIcPL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73E3D1F000DB;
	Mon, 21 Dec 2026 17:26:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874012;
	bh=v4CjM1PcEFKWF/oYgfmHRad895bf3Koa54AwjeEA4vc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q99LIcPLY7aXIPi3FsBuHUoub69LJJ7vSJlOOPXMrLxV3qmuL1lCiIzd3G0jFgrWW
	 dZf/d0++8jKODcGqmAslg0OfBV6fP9tbcwpK+LNXUgeMLQWf8Wm1Ncre7Nq+UrG4jK
	 NACh0Dx/qsoNKf/gF4CfswDescH1oVFoAjgyCv5b8rkJGCJ3p9gbyyDG9a2agHYYJN
	 8FtOg6Oyq8eRs696dk1gByAoMUn1Izt14sAUsDM/p9gh0I3HHyrtm4JH7NRGfcR/6G
	 PTuSQ436i/4gbrDwvnNwddMZjYX5jBOn62xXX67yRkDsH5TAraVXPXk3d2AZ9UAVNr
	 Ob1iQJph+onKw==
From: Sasha Levin <sashal@kernel.org>
To: patches@lists.linux.dev,
	stable@vger.kernel.org
Cc: Brian Norris <briannorris@chromium.org>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	amitkarwar@gmail.com,
	ganapathi017@gmail.com,
	sharvari.harisangam@nxp.com,
	huxinming820@gmail.com,
	kvalo@kernel.org,
	davem@davemloft.net,
	edumazet@google.com,
	kuba@kernel.org,
	pabeni@redhat.com,
	linux-wireless@vger.kernel.org,
	netdev@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH AUTOSEL 7.3-6.1] wifi: mwifiex: Reattach interfaces on suspend failure
Date: Mon, 21 Dec 2026 11:55:46 -0500
Message-ID: <20261221171316.1184659-431-sashal@kernel.org>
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

From: Brian Norris <briannorris@chromium.org>

[ Upstream commit 2cee035644d18a58816c0920b9ade98ea0ec69e2 ]

If our .suspend() fails, we forget to unwind the early steps -- namely,
re-attaching our network interfaces. This commonly occurs if, for
example, we fail to program WoWLAN patterns to the device. Without this,
the interface won't work again.

Tested on a Rockchip RK3399 Gru/Kevin Chromebook, with Marvell 8997
PCIe WLAN.

Signed-off-by: Brian Norris <briannorris@chromium.org>
Link: https://patch.msgid.link/20260925172218.1.Ie4146d413a6be79caa11cf34e19b23f514ad3f5e@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend YES for v7.3.6. The bug is real, the fix is 8 lines and it
applies cleanly.

**What's broken:** if mwifiex's suspend fails after it has detached the
network interfaces, nothing re-attaches them, and Wi‑Fi stays dead until
the driver is reloaded or the machine reboots. The trigger is ordinary:
WoWLAN is configured and programming the WoWLAN patterns or host-sleep
settings into the firmware fails. Brian Norris says this "commonly
occurs" and tested the fix on an RK3399 Chromebook with a Marvell 8997.

## Phase 1: Commit message
- **1.1 Record:** `wifi: mwifiex:` / "Reattach" / undo the interface
  detach when `.suspend()` fails.
- **1.2 Record:** Author SoB Brian Norris (former mwifiex maintainer,
  ChromeOS). Committed by Johannes Berg (wireless maintainer). One
  `Link:` to the patch. No Fixes:, Reported-by:, Tested-by: or Reviewed-
  by: tags.
- **1.3 Record:** On failure, `.suspend()` doesn't undo the
  `netif_device_detach()` it already did. The symptom is a permanently
  unusable interface. The commit names failed WoWLAN pattern programming
  as the common trigger.
- **1.4 Record:** No hiding: the message describes a missing-unwind bug
  in an error path.

## Phase 2: Diff
- **2.1 Record:** One file, +8/−0, only `mwifiex_cfg80211_suspend()`. A
  surgical fix.
- **2.2 Record:** Before: the `done:` label returned `ret` with every
  netdev still detached. After: when `ret != 0`, it calls
  `netif_device_attach()` on every priv netdev, the same loop
  `mwifiex_cfg80211_resume()` uses. The success path doesn't change.
- **2.3 Record:** Error-path unwind fix. The `goto done` paths that set
  `ret = 0` don't change. The failure paths are
  `mwifiex_set_mef_filter()` returning an error, or
  `mwifiex_set_hs_params()` returning -1 or -ENOMEM (checked at
  sta_ioctl.c:465–537).
- **2.4 Record:** Obviously correct: it mirrors the resume code exactly.
  `netif_device_attach()` is safe on a netdev that isn't running.
  Regression risk is very low.

## Phase 3: Git history
- **3.1 Record:** The detach loop dates from 54f008497b9f ("mwifiex:
  Empty Tx queue during suspend", v4.6). It became `netif_device_detach`
  in bd69cddcdf47 (v4.14). The HS-params failure path is from
  16d25da94f3d (v4.8). The bug has been present since about v4.14 and
  exists in this tree.
- **3.2 Record:** No Fixes: tag. Effectively it fixes bd69cddcdf47,
  which is in this tree.
- **3.3 Record:** Mainline changes to this file that this tree lacks
  (b4572cc94830, 3191dfbf0779) don't touch this function. The fix is
  standalone.
- **3.4 Record:** The author has a long mwifiex history (for example
  1b8bb8919ef8 and 1f9482aa8d41).
- **3.5 Record:** No prerequisites.

## Phase 4: Mailing list
- **4.1 Record:** `b4 dig -a` finds a single v1 at the Link: URL above.
  The saved thread has only the patch itself: no replies, no NAKs, no
  stable nomination.
- **4.2 Record:** Sent to linux-wireless, LKML and Francesco Dolcini (an
  mwifiex maintainer). Johannes applied it.
- **4.3 Record:** No separate bug report. The author reproduced it on
  real hardware.
- **4.4 Record:** It's a standalone single patch.
- **4.5 Record:** A lore subject search returns stable-release mails
  (the "Linux 6.12.118" announcement and its reply). I didn't open them,
  and they play no part in the decision.

## Phase 5: Semantics
- **5.1–5.3 Record:** `mwifiex_cfg80211_suspend` is
  `cfg80211_ops.suspend` (cfg80211.c:4615). It is called from
  `wiphy_suspend()` (net/wireless/sysfs.c) only when `wowlan_config` is
  set.
- **5.4 Record:** A negative return from `rdev_suspend` sends
  `wiphy_suspend` to `out_unlock_rtnl` and the error comes back. In
  drivers/base/power/main.c, `is_suspended` is only set when there's no
  error (~line 2042). `device_resume` skips devices that aren't
  suspended (line 1126), so `wiphy_resume` and mwifiex's `.resume()`
  never run. The netdevs stay detached for good. Any system suspend with
  WoWLAN enabled reaches this path.
- **5.5 Record:** The resume path already has the identical attach loop.

## Phase 6: Local tree
- **6.1 Record:** The tree is v7.3.6, and its
  `mwifiex_cfg80211_suspend()` matches the pre-fix code exactly.
- **6.2 Record:** `git apply --check` succeeds; the hunk lands at offset
  −4.
- **6.3 Record:** No existing fix for this in the tree.

## Phase 7: Subsystem
- **7.1 Record:** drivers/net/wireless/marvell/mwifiex, a common driver
  on Chromebooks, i.MX boards and Surface devices. Importance level
  IMPORTANT.
- **7.2 Record:** Moderate maintenance activity, and the code is mature.

## Phase 8: Impact
- **8.1 Record:** Users of mwifiex hardware who have WoWLAN enabled.
- **8.2 Record:** Triggered when a firmware command fails during
  suspend. The commit says this is common. It isn't a security issue.
- **8.3 Record:** Wi‑Fi is lost until reload or reboot. Severity HIGH: a
  functional outage, not a crash.
- **8.4 Record:** Clear benefit at very low risk.

## Phase 9: Synthesis
- **9.1 Record:** For: a real, tested, long-standing bug with severe
  user impact; an 8-line error-path-only fix from an experienced driver
  author; clean apply. Against: no Reviewed-by and no public review
  discussion.
- **9.2 Record:**
  1. Correct and tested: PASS
  2. Real bug: PASS
  3. Important: PASS (Wi‑Fi is dead until reboot)
  4. Small: PASS (+8)
  5. No new features: PASS
  6. Applies: PASS
- **9.3 Record:** No exception category applies; it's a plain bug fix.
- **9.4 Record:** YES.

## Verification
- [Phase 1] `git show 2cee035644d18`: message and tags as quoted. There
  are no Fixes:, Reported-by: or Tested-by: tags.
- [Phase 2] Read cfg80211.c:3488–3566: the detach loop at 3506–3510 has
  no undo on the `done:` path.
- [Phase 2] sta_ioctl.c: `mwifiex_set_hs_params` returns -1 or -ENOMEM
  on failure.
- [Phase 3] `git blame`: the code comes from 54f008497b9f (v4.6),
  bd69cddcdf47 (v4.14) and 16d25da94f3d (v4.8).
- [Phase 3] `git log 1a0388846138e..2cee035644d18 -- cfg80211.c`: none
  of the intervening commits touch the suspend function.
- [Phase 4] `b4 dig -a`: single v1. `-m`: the thread holds only the
  patch. `-w`: linux-wireless, LKML and Francesco Dolcini were on it.
- [Phase 5] net/wireless/sysfs.c `wiphy_suspend`/`wiphy_resume` and
  drivers/base/power/main.c lines 1126 and ~2042: on a suspend error,
  `is_suspended` stays false and resume is skipped.
- [Phase 6] `git describe`: v7.3.6. `git apply --check`: succeeds at
  offset −4.
- UNVERIFIED: how often the WoWLAN programming failure happens in the
  field. That rests on the author's statement.

**YES**

 drivers/net/wireless/marvell/mwifiex/cfg80211.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/net/wireless/marvell/mwifiex/cfg80211.c b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
index 936939ea9c472..894a9b5bec459 100644
--- a/drivers/net/wireless/marvell/mwifiex/cfg80211.c
+++ b/drivers/net/wireless/marvell/mwifiex/cfg80211.c
@@ -3562,6 +3562,14 @@ static int mwifiex_cfg80211_suspend(struct wiphy *wiphy,
 		mwifiex_dbg(adapter, ERROR, "Failed to set HS params\n");
 
 done:
+	if (ret) {
+		for (i = 0; i < adapter->priv_num; i++) {
+			priv = adapter->priv[i];
+			if (priv->netdev)
+				netif_device_attach(priv->netdev);
+		}
+	}
+
 	sta_priv->scan_aborting = false;
 	return ret;
 }
-- 
2.53.0

