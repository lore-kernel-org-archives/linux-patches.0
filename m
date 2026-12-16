Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433035;
	b=Yivs8a0qIwWXWz32uSJlX4SROalaCTTugbHz0GEn38s4KX0K7nAQWa/qV/kprIwdQDw3
	 /r2vglH04H8KRnFAXTukQM0EPKhCG3g7CQ3ze2MdEvb0OhXXPzkglcJGpumDahNmHs/Fq
	 Z7/8LUWS72f5NUIbC+RQ2dusRJ8jCXQJ5rykwd71QPsxX2/IglQ9Y7FzkQESoJCwlysym
	 L9qqhX0DlIiREYEAQPEeqn6Frqka1Q3oWXGdf/yeY5Jx3o9BMFG5qNoexjGa21UgsUXsO
	 6HP60i1fDq/5CZ8vGy3envUsh19POog4cybpTDvl3ogNbsorY9PfahbhWwllV1LufXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433035;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HbzUru12VDyT9r11hCN1mNZFWkHjZOyRcM9K81/oF3g=;
	b=2LtIXuWmC+o4NwskYW29dw77XCtC/4k/CBWPozXQAKG5yWcnvnVtKzT28JAIkdT3AZVm
	 r0eRSECzPG5k4LftxLSh6IsaPhY9Vq/WuiJFvcm5A47or4IbSFBmiIZJxSckiyixzqJF6
	 xOI90sAuUE2+jXzBkSRn5unu/vAenntPaB9ZrpkNs0KyNPoCCLxqHW4afOZ6/1Z+NRjEv
	 UU3aEeerCeui5jJCDNegQzwfQoXzCDpar7B1ENHreUYzQjfJCG0Bn6tMVKB1CmQl6GpKJ
	 oX6O5sxIrmuoh7STkCL8rc94usPEfSKV08XpsjQnqo/RMQ7AQAZwbY4gyyWPdmutnhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0QIyRjOj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 893F9606A31D;
	Wed, 16 Dec 2026 14:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0QIyRjOj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AD1271F00936;
	Wed, 16 Dec 2026 14:57:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433035;
	bh=HbzUru12VDyT9r11hCN1mNZFWkHjZOyRcM9K81/oF3g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0QIyRjOj9Pi+f5CXGz6f8iBip9DSfRgxEbFct4idb3U4YlgH6w+KsY/xrt2tkyZjf
	 Fi4QzJpUHLpw/fOczUoUc2Yp+/mBT4aVzKOYF1Clwd27IOkR0SK0a1PeoqOdm10BsY
	 eUFrWlyMAphHyCSTwOszvdlTylJQ1BpHROrTNpgo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aaradhana Sahu <aaradhana.sahu@oss.qualcomm.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0034/1124] wifi: mac80211: Handle AP_VLAN in station link changes
Date: Wed, 16 Dec 2026 15:36:15 +0100
Message-ID: <20261216145343.547513496@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 49753b73aba26..823317b2f6914 100644
--- a/net/mac80211/driver-ops.c
+++ b/net/mac80211/driver-ops.c
@@ -593,6 +593,7 @@ int drv_change_sta_links(struct ieee80211_local *local,
 	might_sleep();
 	lockdep_assert_wiphy(local->hw.wiphy);
 
+	sdata = get_bss_sdata(sdata);
 	if (!check_sdata_in_driver(sdata))
 		return -EIO;
 
-- 
2.53.0



