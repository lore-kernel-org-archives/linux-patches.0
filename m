Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433080;
	b=Osvj61BfHpNs3P9sU0MEd8JXQrmnGj2HvXadzrTCUJHDRmZ1kdtUrqI453mSyZy2YZpq
	 dz4Xw3/3C9RccJuFj/reIUOzQeRIhP8XhQ1gxloSuQzGnINq9A5nt6+aGQPUYfDPvI5Qs
	 eIXOwCIL/XNu1mQu0k0ZMrreydV+eiKr32iEPJgKGgBpr1GAbvk80Yz/69E5ScHGDrRDB
	 99zoYZj93/lZ8wlfgSWpGyT1US2WKXMf2FP85HfsSHJd7GGvkOmcFnxWIFNsgzGToS6q5
	 w1tKFChV+9xUIyI+wo7gfvMCvbcGq3P2afV3XOIssa8Tkyk+lSkT3gLhx6rQTWys99g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433080;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/nGOj33f6qtbdf98p5J7W/fOF5bxkPMsAEISLbNpYtE=;
	b=eee0iSipt03+1Sr2MAj9qj6xNAhZe+M50y2kBOvxN7WCsVt6LyG4akd90vgXLTQ4AVW2
	 cORywBppI3617XNGtR++X9APnPcIFK8fsTTAcgjVgZ+whYgzl7YIEtDoyoLKroR7Z4GTb
	 r7KIKYRQ3yFWqiMTD42p8rze1VuhtSIql0jtAnkkqC3QRODp7fpA72DJOr3jhMMmuGzLy
	 fvOXGTla2zYDH4fyBjSopqtmun+zrJKb7q94PVJBRiwNXWzOGkvobJMfbkzjRHT8KxbQf
	 HSM+Xr7SRBlgx7OINy1QyE3k9tzXXDyv97zRqaUR1383Ca3RudCBsSarIyEX+GuQFVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="zl3U/2BT";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01731606A32F;
	Wed, 16 Dec 2026 14:57:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zl3U/2BT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 101CA1F01565;
	Wed, 16 Dec 2026 14:57:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433079;
	bh=/nGOj33f6qtbdf98p5J7W/fOF5bxkPMsAEISLbNpYtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zl3U/2BTtYIP7ilYtCiKXE20/aDSma2hXKeca23GO+PmP76zrh3X5nB0ppH084wC2
	 6sFrKEHcRLIdi4dHmuvYtSzIngBdEU8L6Ny8MMt2N/1v9zZ8LyQhEiYDolCDkjr6l9
	 Y0oBZvTe+ZwK3lKs4zDpt8BlzcPB1asiK3Ys0nN4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0038/1124] wifi: mac80211: clear the MBSSID options when starting an AP fails
Date: Wed, 16 Dec 2026 15:36:19 +0100
Message-ID: <20261216145343.647808979@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit 35c42b20ac87165c054c582380aa0ff0de8aeb4a ]

ieee80211_start_ap() applies the MBSSID configuration with
ieee80211_set_ap_mbssid_options() before it takes the channel. If
ieee80211_link_use_channel() or a later step fails, the error paths
restore the beacon interval and the SSID length but leave
link_conf->tx_bss_conf and the other MBSSID fields set. cfg80211 does
not consider the AP started, so STOP_AP does not clear them either.

A retry with the same MBSSID configuration then fails with -EALREADY
until the interface goes down, and a start without MBSSID succeeds but
keeps the stale transmitting BSS.

Clear the MBSSID options on both error paths.

Fixes: 171964252189 ("mac80211: MBSSID support in interface handling")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Link: https://patch.msgid.link/179552107132.1345245.6487482796651760102@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/cfg.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index afad1d0217b16..50b1ab7cf3842 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -162,6 +162,15 @@ static int ieee80211_set_mon_options(struct ieee80211_sub_if_data *sdata,
 	return 0;
 }
 
+static void ieee80211_clear_ap_mbssid_options(struct ieee80211_bss_conf *link_conf)
+{
+	RCU_INIT_POINTER(link_conf->tx_bss_conf, NULL);
+	link_conf->bssid_index = 0;
+	link_conf->nontransmitted = false;
+	link_conf->ema_ap = false;
+	link_conf->bssid_indicator = 0;
+}
+
 static int ieee80211_set_ap_mbssid_options(struct ieee80211_sub_if_data *sdata,
 					   struct cfg80211_mbssid_config *params,
 					   struct ieee80211_bss_conf *link_conf)
@@ -1841,6 +1850,7 @@ static int ieee80211_start_ap(struct wiphy *wiphy, struct net_device *dev,
 		ieee80211_link_copy_chanctx_to_vlans(link, false);
 	if (err) {
 		link_conf->beacon_int = prev_beacon_int;
+		ieee80211_clear_ap_mbssid_options(link_conf);
 		return err;
 	}
 
@@ -1963,6 +1973,7 @@ static int ieee80211_start_ap(struct wiphy *wiphy, struct net_device *dev,
 	link_conf->beacon_int = prev_beacon_int;
 	sdata->vif.cfg.ssid_len = 0;
 	ieee80211_link_release_channel(link);
+	ieee80211_clear_ap_mbssid_options(link_conf);
 
 	return err;
 }
-- 
2.53.0



