Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381397;
	b=ohaWJtdm64JSabgj9jlh25u+EspIBV/uunjMQfH8O5Vc8F5h3iQptUG83GSItXP5Imbr
	 6W5IrTjFHTNemdxVqKy9P802Q2k6h4KY9Q2C5SHR03fFD8Q+wuBhxPMUWj3BYBkd+oskq
	 f4GWBzEjCK2g6C57NOHOZFx99+mIUmBqkWHi82tAsvmslK1w/fSn43agS+qV4iGbk6I1D
	 GgoSZoU8u6t8ZW3Hi5Q31yM7hsdqppErds9wGZ6XODLLHk1gKv3rKePCjduBuVn5AyZ5x
	 dJNr6F8WAX7Dz2J6eIv+SupJ+wOpsJN3vdr2hF4mIHM0gFgLDvw+Lnv+qX2AP1/g2fQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381397;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cp+3a7R1FUC2ewLtZkdvKvnsPTyPXbQlXq3xpgzuHFA=;
	b=X+62hAYWHDCvewvpPXPgny4j2+o2swTyUcn2ICHCJ35NT7/TROfLRbTfg1AG+K3qobgG
	 9bvIlb+e6DsaBPvR+r/csPsJAkrH8Peov0ErZ4FGxst+3O1EJjGw08Ms5HlRtzFdlMt7w
	 GoVYS0JMB/1O3b3jgP51tlUH500ATA1p85ZCrityUNzuSWPw0b8qsoEBs5xzjbDnBtW22
	 xNsyEbCsP/HjFNL1dpzIK53ucMvFov/gglV4s9HK7Vv5XDAhCLQrISmKgW3BdnqhgHO3t
	 c3x/5azjaZ4XGUKtg0Bksd9qzdg2PMnEOkh3wc0bZ2AkkBDjQaITqQz7nWn+8dOZ1eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lNyAmGKp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC50D606A322;
	Fri,  4 Dec 2026 10:49:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lNyAmGKp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E00AD1F000C2;
	Fri,  4 Dec 2026 10:49:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381397;
	bh=Cp+3a7R1FUC2ewLtZkdvKvnsPTyPXbQlXq3xpgzuHFA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lNyAmGKpbY0/GXjTt+urCjcueZ0AcE9jUWCbPKehLixrPWEStcONr22RsxMHrNeFS
	 OMXvwh5rIP5VVuFso/g5Kiy7ywprKuLweZiPoceuhP7K60yEVk58FQEWAbdUwmG8ho
	 taxjtk0XVlS3+g/DSp71DIz4MIvzdlVgFX7CApY8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Po-Hao Huang <phhuang@realtek.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 686/742] wifi: rtw89: modify active scan rule for 6GHz band
Date: Fri,  4 Dec 2026 19:09:10 +0900
Message-ID: <20261204100653.278937780@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Po-Hao Huang <phhuang@realtek.com>

[ Upstream commit 0788bad5d012b164e5eabf5da206dea4fa67db1c ]

Remove the cancellation of active scan with specific SSID when receiving
beacons/probe responses of that SSID. Per IEEE Std 802.11ax 26.17.2.3.3,
only active scan of direct BSSID should be cancelled. Previously the
cancellation causes hidden AP under same ESS couldn't be found.

Signed-off-by: Po-Hao Huang <phhuang@realtek.com>
Signed-off-by: Ping-Ke Shih <pkshih@realtek.com>
Link: https://patch.msgid.link/20260909070004.35353-5-pkshih@realtek.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/wireless/realtek/rtw89/core.c | 12 ------------
 1 file changed, 12 deletions(-)

diff --git a/drivers/net/wireless/realtek/rtw89/core.c b/drivers/net/wireless/realtek/rtw89/core.c
index 397ebbfcac09a..4ec628920228a 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -2571,7 +2571,6 @@ static void rtw89_core_cancel_6ghz_probe_tx(struct rtw89_dev *rtwdev,
 	struct ieee80211_mgmt *mgmt = (struct ieee80211_mgmt *)skb->data;
 	struct list_head *pkt_list = rtwdev->scan_info.pkt_list;
 	struct rtw89_pktofld_info *info;
-	const u8 *ies = mgmt->u.beacon.variable, *ssid_ie;
 	bool queue_work = false;
 
 	if (rx_status->band != NL80211_BAND_6GHZ)
@@ -2582,21 +2581,10 @@ static void rtw89_core_cancel_6ghz_probe_tx(struct rtw89_dev *rtwdev,
 		return;
 	}
 
-	ssid_ie = cfg80211_find_ie(WLAN_EID_SSID, ies, skb->len);
-
 	list_for_each_entry(info, &pkt_list[NL80211_BAND_6GHZ], list) {
 		if (ether_addr_equal(info->bssid, mgmt->bssid)) {
 			info->cancel = true;
 			queue_work = true;
-			continue;
-		}
-
-		if (!ssid_ie || ssid_ie[1] != info->ssid_len || info->ssid_len == 0)
-			continue;
-
-		if (memcmp(&ssid_ie[2], info->ssid, info->ssid_len) == 0) {
-			info->cancel = true;
-			queue_work = true;
 		}
 	}
 
-- 
2.53.0



