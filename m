Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797874089;
	b=adjZ+CG7rG3/iPnG18QhFpUHEh7Frv2UIqtue/9zfoj+rstJdwhTthmHI0Ay1fkgwBwL
	 cKIwxxgsLqV0LAl2HvkpIap7OBzxG7wyasFBiOf1HIf5WMI2ypmI1j3JktEvqQdFmmGWp
	 Nol+EV9/Sz/tiN+t2oBpP+cK4720+bmt+mFyAtpcfS8tuf0SfR5+WDXWy/174SNBmgnGN
	 CJsxaEf6xujwX5NM8zoDrgsLrIPgUja1E/XwPOFsBp9YW3Zoni9SZ6QzKxNkUXMpJyBPD
	 SC21OzImnyaeGT3aRwXd8om+w2hk8g+B4cHfpN237F1+nHsBn5MerCtICBRBGU2J/ZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797874089;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:X-stable:X-Patchwork-Hint:
	 X-stable-base:Content-Type:Content-Transfer-Encoding;
	bh=UIpfUClkBWCKkX3lEzw35pmN21ZJjXSDP2nkkS6qESk=;
	b=xydYmfaz/5CsRVfDktiW2/z8m8EA3/Cjvy8uJt0OWGEg3coXTIFbwCeXUfM9xD8Oyj2C
	 GZFPK4Uf0rHTUjPInyhfXCkGiaWvDM4lJyUGvonJmPY4xPqzEoIwwRy+UZDobQkIOoFBZ
	 72EJIIKk+WkYMYrEQ0ht+wSHJLT3IXggeNrKvzUB9wAXGETDnXyDArWC3tvZZtxxMG6h4
	 gD+az4k4EFbyn4iwvqaIA4TQjTp5rIcuglX7iYlwQquSSEgpiWv9lwcQWiXdKWqnyYDn/
	 FIQqWUjoF90urutVP4seSGZ5RHwl+cjkN8z6FImbCdpbJ2/qAE6qT2XNNSOGiWzMcdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="JNe/OHM8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EB8F6091254;
	Mon, 21 Dec 2026 17:28:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JNe/OHM8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F36761F000DD;
	Mon, 21 Dec 2026 17:28:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797874089;
	bh=UIpfUClkBWCKkX3lEzw35pmN21ZJjXSDP2nkkS6qESk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JNe/OHM80KYPJG09itPvHfl8YaiPZE4W0mvCKko4VnH+kNwCdmM+aEkpMbu8dlpu3
	 rvgeU4tROTUljKnWEt+Vi5kq3efzAOY2S7qTKB2ggStvpEHlicwMOQK2mRLZNOLHXd
	 Gj3UfWlUsDVBDzkedEeuC7qXmGOnt5BrddehLHG9AlgRBgFjBSN4A+pc1TBhQJ+6UU
	 jN6EgeULZO+jvUywnhx4oDsHD3A+suaRe8XOSULV8H1MEpWyZGw46ze+BYoMr0v8vo
	 Ubqdx8hpS0dcbZzFZ/DSxhkJp/Z4ZBEoUlP03gZ6uWGgxs6AekDa+4qAGgENzeJTNp
	 aJhrpmKmhLrCw==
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
Subject: [PATCH AUTOSEL 7.3-6.18] wifi: rtw89: ser: reset map of associated links when L2 SER
Date: Mon, 21 Dec 2026 11:56:29 -0500
Message-ID: <20261221171316.1184659-474-sashal@kernel.org>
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

[ Upstream commit 533c404af22c5e9d43007b3158a086cf52349c07 ]

There is a map used to record the associated links by MAC ID, but L2 SER
(system error recovery) will invoke ieee80211_restart_hw to reset things.
After ieee80211_restart_hw, the associated links will re-configure, but
each associated link might not use the same MAC ID as the original one.
If an associated link doesn't and the old MAC ID is not re-used, the map
keeps the old pair of old MAC ID and it. And then, if somehow HW fills a
wrong MAC ID, e.g. the old MAC ID above, in RX, SW will still obtain the
associated link. Once the one is really disconnected, the memory will be
freed and this case will cause problems.

So, reset entire map of associated links before ieee80211_restart_hw call.

Signed-off-by: Zong-Zhe Yang <kevin_yang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260923072741.54118-2-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---

LLM Generated explanations, may be completely bogus:

I recommend backporting this to 7.3.6. It fixes a use-after-free that a
firmware crash recovery (L2 SER) can leave behind. The patch applies
cleanly, has no prerequisites, and adds 9 lines in one file.

## What the bug is

`rtwdev->assoc_link_on_macid[]` maps a MAC ID to its associated link. It
was added in 144c6cd24b355 (v6.14), so it exists in this tree.

1. L2 SER releases every MAC ID (`ser_reset_mac_binding()` →
   `rtw89_core_release_all_bits_map(rtwdev->mac_id_map, ...)`) but
   leaves this map alone.
2. `ieee80211_restart_hw()` then re-adds interfaces and stations.
   `rtw89_acquire_mac_id()` hands IDs out again with
   `find_first_zero_bit`. If there were gaps before the error, the IDs
   get packed down, so a station can come back on a different ID than
   before.
3. The old map entry still points at that station's link. That link
   lives inside the mac80211 station's private data, which is freed when
   the station leaves. On disconnect, `rtw89_assoc_link_clr()` clears
   only the new ID's entry.
4. Four places look the map up by an ID taken from hardware or firmware:
   `core.c:3887`, `core.c:3968`, `core.c:4507` (AP power-save handling,
   which can call `ieee80211_sta_pspoll()` on the station) and
   `mac.c:6044` (a firmware power-notify event). Any of them can then
   read freed memory.

A concrete case in AP mode: stations A=1, B=2, C=3; B leaves; SER
happens; after restart A=1, C=2, but entry 3 still points at C. When C
leaves, entry 3 points at freed memory. If the next station gets ID 3,
its frames reach the lookup before it associates and overwrites that
entry. Nobody reported this crash; I worked it out from the code.

## The fix

The new `ser_reset_assoc_links()` clears every map entry with
`rcu_assign_pointer(..., NULL)` and then calls `synchronize_rcu()`,
before the MAC IDs are released. This is the same pattern
`rtw89_assoc_link_clr()` already uses.

- It runs from the SER workqueue under `wiphy_lock`, so sleeping in
  `synchronize_rcu()` is fine, and the existing disassociate path
  already does the same.
- Every lookup site already handles a NULL result.
- After the restart, `rtw89_assoc_link_set()` refills the map, so
  nothing is lost.

## Stable rules check

| Criterion | Result |
|---|---|
| Obviously correct | PASS: mirrors the existing per-link clear |
| Fixes a real bug | PASS: stale pointer to freed memory after SER |
| Important | PASS: use-after-free in the receive path. Needs an L2 SER
plus a MAC ID reshuffle; I couldn't measure how often SER happens in the
field |
| Small | PASS: +9 lines, one file |
| No new features | PASS |
| Applies here | PASS: `git apply --check` is clean on v7.3.6 |

The upstream diff shows `ser_sta_deinit_cam_iter()` without the
`INIT_LIST_HEAD(&rtwsta_link->ba_cam_list)` line. That's because
3b68565ba7674 (BA CAM rework) isn't in this tree. It only differs in
context outside the hunk and isn't needed.

## Verification

- **Phase 1:** No Fixes:, Reported-by: or Cc: stable tags. Signed off by
  Zong-Zhe Yang and the maintainer Ping-Ke Shih; Link to the patch
  posting.
- **Phase 2:** The only change is the new function and one call to it in
  `ser_reset_mac_binding()`, placed before the MAC ID release.
- **Phase 3:**
  - The upstream commit is 533c404af22c5 in origin/master; the map came
    from 144c6cd24b355 (v6.14), which `merge-base --is-ancestor`
    confirms is in this tree.
  - The other two patches in the same posting are unrelated wow.c length
    and key-index checks. Nothing in origin/master names this commit as
    its fix.
  - `ser_reset_mac_binding()` is called from `ser_l2_reset_st_pre_hdl()`
    under `wiphy_lock`, just before `ieee80211_restart_hw()`, from the
    work item started by `schedule_work()`.
- **Phase 4:**
  - `b4 dig` found 1/3 of "[PATCH rtw-next 0/3] ... reset map for
    hw_reconfig flow" (23 Sep 2026). There was only one version; the
    maintainer applied it on 30 Sep with no objections.
  - The cover letter says patches 2 and 3 came from an LLM tool. It is
    unclear whether that also covers this one.
  - A `lei` search turned up no discussion of it on the stable list.
- **Phase 5:**
  - I read the map helpers in `core.h` and all four lookup sites; all of
    them use RCU and check for NULL.
  - `rtw89_acquire_mac_id()` uses `find_first_zero_bit`, so IDs really
    are reassigned in a new order after the restart.
  - In station mode the link takes its interface's ID. In AP mode and
    for TDLS, each station gets a freshly allocated ID.
- **Phase 6:** The tree is v7.3.6 and the code being fixed is unchanged
  here.
- **Phase 7:** The rtw89 driver covers common Realtek Wi-Fi 6/7 PCIe and
  USB chips. SER is the driver's normal path for recovering from
  firmware and hardware errors.
- **Phase 8:** Benefit is moderate to high (a use-after-free in the
  receive path), and risk is very low (9 lines on the recovery path
  only).
- **Not verified:** I didn't build it, though every symbol it uses
  exists here and it applies cleanly. I also didn't reproduce the crash.

**YES**

 drivers/net/wireless/realtek/rtw89/ser.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/net/wireless/realtek/rtw89/ser.c b/drivers/net/wireless/realtek/rtw89/ser.c
index 701440bd7be1f..045dac0bd1db4 100644
--- a/drivers/net/wireless/realtek/rtw89/ser.c
+++ b/drivers/net/wireless/realtek/rtw89/ser.c
@@ -354,6 +354,14 @@ static void ser_deinit_cam(struct rtw89_dev *rtwdev, struct rtw89_vif *rtwvif)
 	bitmap_zero(rtwdev->cam_info.ba_cam_map, RTW89_MAX_BA_CAM_NUM);
 }
 
+static void ser_reset_assoc_links(struct rtw89_dev *rtwdev)
+{
+	for (int i = 0; i < RTW89_MAX_MAC_ID_NUM; i++)
+		rcu_assign_pointer(rtwdev->assoc_link_on_macid[i], NULL);
+
+	synchronize_rcu();
+}
+
 static void ser_reset_mac_binding(struct rtw89_dev *rtwdev)
 {
 	struct rtw89_vif *rtwvif;
@@ -362,6 +370,7 @@ static void ser_reset_mac_binding(struct rtw89_dev *rtwdev)
 	rtw89_for_each_rtwvif(rtwdev, rtwvif)
 		ser_deinit_cam(rtwdev, rtwvif);
 
+	ser_reset_assoc_links(rtwdev);
 	rtw89_core_release_all_bits_map(rtwdev->mac_id_map, RTW89_MAX_MAC_ID_NUM);
 	rtw89_for_each_rtwvif(rtwdev, rtwvif)
 		ser_reset_vif(rtwdev, rtwvif);
-- 
2.53.0

