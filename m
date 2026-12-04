Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382828;
	b=3kYoQXChtiwNFPnpyXeG3jVPLCuqchWmIj2muIzXlt/w7g/YwYpPBz1I9Nr4uBc75+PZ
	 SyTosAp9nts4ZkMQBNAjMnxE9tn4g6mf8upBn1Rru7lB7uuv+l9LUyk8VBQiNc8gm/jMc
	 9Zj2eJTzkqXANYR03yGfDgtetX4bXoss8i0nb/Lm/A59PInqVre5fGqXXhODuLzh7TU5M
	 K63Yor45iDX3dghxZIDUgT8RaT6f95oWJtGEPm/d4xEz9uDrfrqT0b8ObzHOlxHhpCGkn
	 iSnmrMhf3U2ycMFr5a1d0KCPj6d47kyin/SvxsHx7CVpKIBB6U68lHbfvlCE3JrwjIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5OBPIPRPSyRPK/wvVY+pBRIUpQ19viyemHk0ZbfHevU=;
	b=fcIIgA5nwhwBsqjjMSzLm7Lrr3jN2nMDChGTDxT0q6P1tJFnSRLIBqOSsPrukiYnWQFX
	 r5kPq9CZbxPVvyCz2g8XgB8pCOv5hOKVT3uljCvhzRZBOt64gfRmFHB4F1RsfMz3g+HkX
	 9SOXNw7sOzZQ+o48P2hw1HW4QQHyz4Z7BfVJPNDvC0TQbS4uCSdslxFBNA2DZRPIpo09O
	 fczts4eDIXI0Rnp87IlM7D9zWqRJ/xkPT+hBW7H1xfNhXn2VBhSuzfOmLLJ/6uOHM70tQ
	 uDObiNw+j9dKENGAtzhRLhYOBPZdDMIY7NY2zz5cbJoeWKwR65+Gv8zVVM9bRVh/87A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IDUCbp0s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70526606A687;
	Fri,  4 Dec 2026 11:13:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IDUCbp0s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A3F51F000C2;
	Fri,  4 Dec 2026 11:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382827;
	bh=5OBPIPRPSyRPK/wvVY+pBRIUpQ19viyemHk0ZbfHevU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IDUCbp0srieyEEg35mtrseA0WMDbGWxcKPJcu5nycPnFlwcj2sbQiQYoTXxS1Hnma
	 oztEn6KuLIXf4J0LsSSIg6Xs+Q1TBSI2dyps+RG1PX9C4bpIvZwje2cbvGwWXlidYI
	 bAt5PukoIZcu3Mbz2zbFUUWP011/fmbN91tmPQ1c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Po-Hao Huang <phhuang@realtek.com>,
	Ping-Ke Shih <pkshih@realtek.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 613/703] wifi: rtw89: modify active scan rule for 6GHz band
Date: Fri,  4 Dec 2026 19:08:32 +0900
Message-ID: <20261204100644.084601741@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
index def596703c371..6bc1d7c566abb 100644
--- a/drivers/net/wireless/realtek/rtw89/core.c
+++ b/drivers/net/wireless/realtek/rtw89/core.c
@@ -2258,7 +2258,6 @@ static void rtw89_core_cancel_6ghz_probe_tx(struct rtw89_dev *rtwdev,
 	struct ieee80211_mgmt *mgmt = (struct ieee80211_mgmt *)skb->data;
 	struct list_head *pkt_list = rtwdev->scan_info.pkt_list;
 	struct rtw89_pktofld_info *info;
-	const u8 *ies = mgmt->u.beacon.variable, *ssid_ie;
 	bool queue_work = false;
 
 	if (rx_status->band != NL80211_BAND_6GHZ)
@@ -2269,21 +2268,10 @@ static void rtw89_core_cancel_6ghz_probe_tx(struct rtw89_dev *rtwdev,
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



