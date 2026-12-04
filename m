Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386859;
	b=pQ6fpSMQcMdVcQk1h+heB6et2xpY/c/9FFlQjSwIr/QfcIw5UnuwFE/C+lrKFfG+IYhu
	 etYgkhF9UqAvu8HdcgWTmVUBAP4qm1yEw48wJtIUNHrWG2GdHOt7i/viX2cWNYDapFKR2
	 xh3c51v2IMe1dLr6/n9cMQ6gy7QFBYRwXux8rgjz+oyAimWDNg1Isi2IhTZFvs/zbg/tt
	 u25x9GGyhutTlz2xsExVCvVur580ZqQmeOq68sYSP2OudI7GjKY8oD30LzWPho1pCrNV0
	 9uxjqScFT27HyHycCLtLJNXa7ZpksTXxokhNxXUmVtd0lPzqVoYLbGeYNb/ohhbkKwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sf0fOaFQEcwVoGsewmMsjG5sbt1nPll+kYNHVTYTsk4=;
	b=lh4dZtM5Is5hS4Y6SWnOclgaoiYhZeEU50ViFNb6FI+Z4cGikaMcA49l5pRzUQZu0QBs
	 /P3kQmW5NtTlQO1zyzK9iBaeB+b1PU6PqYDC06q1ntmP6fRx1WGiHHOz2hDFXzr/bj1kS
	 9Ayy2UHjriPGxUMGysDAp0ZZo9kq4nBFqlU3cgbRU670KoTrWttC0ybvuUFE4YXRPU0ao
	 yXeDNOIxEB/0VNmdRmnCQXqQp1gczK+RxmVJmuPOPwIgsmW9PYv91GVmvpILQNpZFIZbF
	 EUdm9ttOQ6/0oEjPNoiFI1f11A1JOp1a5uWby/+XFYlvI+VIx02GkuWvokD7km6jekQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BCnu9GSa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2863C606A322;
	Fri,  4 Dec 2026 12:20:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BCnu9GSa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56FF11F000C2;
	Fri,  4 Dec 2026 12:20:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386858;
	bh=sf0fOaFQEcwVoGsewmMsjG5sbt1nPll+kYNHVTYTsk4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BCnu9GSaW0m/CIN8VP386pqrPKWP+SbIiFpyWY376wYIf2VZRRIxScx4PAVI/yg81
	 MccPXooS3Hd55egxmgMctIqbsS29dBfC8hWnHXYhgcD8F+gNpkRFpGx/wM1a2Pb58j
	 LbiGpOlxFcw8WmAhsTVc7dh2Pl6C6inFF42ThDn0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Po-Hao Huang <phhuang@realtek.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 1143/1167] wifi: rtw89: modify active scan rule for 6GHz band
Date: Fri,  4 Dec 2026 19:09:30 +0900
Message-ID: <20261204100731.958806736@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index a31bfb81818cd..1c0d4cf1963e3 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -1593,7 +1593,6 @@ static void rtw89_core_cancel_6ghz_probe_tx(struct rtw89_dev *rtwdev,
 	struct ieee80211_mgmt *mgmt = (struct ieee80211_mgmt *)skb->data;
 	struct list_head *pkt_list = rtwdev->scan_info.pkt_list;
 	struct rtw89_pktofld_info *info;
-	const u8 *ies = mgmt->u.beacon.variable, *ssid_ie;
 	bool queue_work = false;
 
 	if (rx_status->band != NL80211_BAND_6GHZ)
@@ -1604,21 +1603,10 @@ static void rtw89_core_cancel_6ghz_probe_tx(struct rtw89_dev *rtwdev,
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



