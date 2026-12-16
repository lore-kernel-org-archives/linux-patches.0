Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436923;
	b=igWAsYB0v414QSkY9EcJQwRnA8sFh8J9tvN0cFq887UjV3R7jadkvWqWnvSMUAGVCUc+
	 i58BxN0MmI2t3sWbeaor9RVl+0Fkbm8TXRV+h8czXsqMk7kZuRmzy5Yd0/qAEmAm/rVYu
	 BBn6AE2A72GONntjWEaVlVAsi9adUeznB393l/r8rP0Ojme2Zq6fR45CznKNQajyOUEmv
	 CK9Zc++YczsqzOsdJWikrwyrdT/5MKP99THE6+DP4+ym1DDZehKJz6l11aiUOuwfrEXJn
	 At9QCJtlriVgmIAis6rsaxKPxxCDKmniRkJe/WKBf1rhyUapDk5QZCn+RGThiAxz8Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=E93aHa5RgSFnVbj9xR+TIH1oQW9Vc+jP/X0e0fMTrw0=;
	b=aVmmEo2E2T0Q2rvcryAA60E6WmhOyeaA+t/JNs5YQ/8i8zGOIn0iFa+B0gLEeC4rcdNK
	 qHeDXjtCM62lyKq6JVogwLeeYsE2Q7QL+cD9ijq3dIanHdNdO17qACSYDSzo79/AK29TP
	 atc1zTHN9pPGHqXpOsBi3NfxMyD4Uq+KBpqsmarNwyXnFtQJVK0lJvXfL+T62jFhLT+HN
	 tgJZEQGCUGGMD69n8b8u/ckIQjRhSn2d3vygoM6LvSKRSfx3sk8P1hJaIUBCWtUxuVhe5
	 V6KJwZCu8BkXBsg/NDA07DzzzwbBPH7tCgVPvem/SJNQqEdFYfGOrIv6l1kLV1ExIXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uH2TrB63;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BF2C606A31D;
	Wed, 16 Dec 2026 16:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uH2TrB63
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59D781F00936;
	Wed, 16 Dec 2026 16:02:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436922;
	bh=E93aHa5RgSFnVbj9xR+TIH1oQW9Vc+jP/X0e0fMTrw0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uH2TrB63BIJLOqn+a3HRIF3ZHnjMnxY6OJ9Uzq3FSmWRjpOzLesa/U3wK2dEY9fTD
	 pACcr+bLkBePHBaPVQRqX1uKXrUZ7ZYw1v9soTpeQWaVd6lC8LSPdva4XBLgntqv9l
	 4Kbp5K59RztYurPJJMRHc8jHAHMYR1HMNI958E84=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 058/986] wifi: mac80211: Handle AP_VLAN in station link changes
Date: Wed, 16 Dec 2026 15:38:37 +0100
Message-ID: <20261216145330.989921232@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>

[ Upstream commit c5c2e33710b5925e1a5a0019e7b575c229c223b6 ]

When removing a link of a WDS MLO station associated through an AP_VLAN
interface, drv_change_sta_links() receives the AP_VLAN sdata.

AP_VLAN interfaces are virtual interfaces and are not added to
the driver. Therefore, IEEE80211_SDATA_IN_DRIVER is not set for
the AP_VLAN sdata, triggering the following warning:

WARNING: net/mac80211/driver-ops.c:597 at drv_change_sta_links+0x121/0x235,
Failed check-sdata-in-driver check, flags: 0x0
Call Trace:
drv_change_sta_links
ieee80211_sta_remove_link
ieee80211_del_link_station
nl80211_remove_link_station

This prevents proper link removal for WDS stations associated through
an AP_VLAN interface.

Use get_bss_sdata() to resolve the parent AP interface before checking
the driver state and invoking the driver's change_sta_links() callback.

Fixes: 90233b0ad215 ("wifi: mac80211: Create separate links for VLAN interfaces")
Signed-off-by: Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>
Link: https://patch.msgid.link/20261119-handle-ap_vlan-in-station-link-changes-v1-1-35f1396f5a4e@oss.qualcomm.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/driver-ops.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/mac80211/driver-ops.c b/net/mac80211/driver-ops.c
index ba9fba1659265..792beb881db9d 100644
--- a/net/mac80211/driver-ops.c
+++ b/net/mac80211/driver-ops.c
@@ -589,6 +589,7 @@ int drv_change_sta_links(struct ieee80211_local *local,
 	might_sleep();
 	lockdep_assert_wiphy(local->hw.wiphy);
 
+	sdata = get_bss_sdata(sdata);
 	if (!check_sdata_in_driver(sdata))
 		return -EIO;
 
-- 
2.53.0



