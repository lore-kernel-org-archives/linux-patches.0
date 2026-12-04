Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384165;
	b=YdZ+WUwpgKyeutbImaw8RxI48LVmP8JD9adft43DEGVpe3KkHsmPane2SCDV9SMTlrBv
	 mT5iIs9lZGF7Rv6Gf1BXtiB4yZjdqhI4YLwpP55ONgoDcgTapDXbDtNddxFK+wrOOKuH9
	 IGHk16kjEgfMONXh+3GQk2wcybwQuWFpkoW8ma4Fvx/3VdVYhxTiHOZ3WsLGO1Y0Dnuoi
	 Hc8/rPAB7gKgLBvkyMeCO7MQD5AcC1L25A+yuKcHjcTEJNZMyFnh+/qAvQXYB7Obdh7yS
	 nhI/fGS1BUZbfJNvrNAbTa97GVYGArgMxfNF3xkI6XGkj0OcDbZ5w2Ud6vDqf4yKdYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384165;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5v4gETF/ALNEOoKFNPjMwaEbtR65WdB1vPTI3ZXmKUo=;
	b=waOu1VRRLfkX/yQjVDcbIfmh6l02WICOX1Oy9KV6gloOmqBTRXAZpML6Y0uOHOVcv2TS
	 GJMbNEIZf8T+T92j3Wysjco+xnj66ZBt28/noSRFIuqnoRF3P12N0q9JvM/9qATlsV8lQ
	 dIo5p+ni/kE/1dI5wyzgMUxQQnHuhPDFKNhH//Mz2zwMgMY7B+3kCE5E/lFS0EzaXyAyG
	 cpAw+lYImVWj1dO+Thb3wITrpLO4v/VxbA6gsCs0bX1DZvGuSHHx2XTIooqqotj3tBg6L
	 gIAiqkNRxVrk7AC8yx+bXyCm7nBxdijfSJ5nP4rxmHDuxMdFrNfRDXyV+8wP0rlPexQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WRFyLMt0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D987F606A322;
	Fri,  4 Dec 2026 11:36:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WRFyLMt0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0712F1F0093B;
	Fri,  4 Dec 2026 11:36:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384165;
	bh=5v4gETF/ALNEOoKFNPjMwaEbtR65WdB1vPTI3ZXmKUo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WRFyLMt0hQ/MnDnrXIHdEgkFY/5ODuDOanHwATLlDZPXVt2XzRtIhmvjVBqjOi7KJ
	 qnmyfK8uz9cO3D0vzpUzUOByX8/yj/sv+LjPd1tPgJHjOINduT5GhKhP1djgj+dy9/
	 u24ivOTfSWXTw16qZo1L5z7d36IDx59CsH3N5WWc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Po-Hao Huang <phhuang@realtek.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 524/555] wifi: rtw89: modify active scan rule for 6GHz band
Date: Fri,  4 Dec 2026 19:09:27 +0900
Message-ID: <20261204100628.691366627@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 12bb293fafd31..de28ee7b4adb0 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -2022,7 +2022,6 @@ static void rtw89_core_cancel_6ghz_probe_tx(struct rtw89_dev *rtwdev,
 	struct ieee80211_mgmt *mgmt = (struct ieee80211_mgmt *)skb->data;
 	struct list_head *pkt_list = rtwdev->scan_info.pkt_list;
 	struct rtw89_pktofld_info *info;
-	const u8 *ies = mgmt->u.beacon.variable, *ssid_ie;
 	bool queue_work = false;
 
 	if (rx_status->band != NL80211_BAND_6GHZ)
@@ -2033,21 +2032,10 @@ static void rtw89_core_cancel_6ghz_probe_tx(struct rtw89_dev *rtwdev,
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



