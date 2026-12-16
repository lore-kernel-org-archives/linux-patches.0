Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436873;
	b=CntoorKe5Vmb9PdJpO5nZ+hjzaDvK9UXmbcatgA9KqfTccSfTwQ+pXqPOdcueMU5a70c
	 VzjZslpTk8uxSjaRQVqwKudgSl5nKfdV+X+HXrmtJNn/1jxoHlW+/pXShIGqlE7mKqmQ4
	 m8sPT8TB7lXd1AcHc4+wxDp4tcBJXRTRCZuf75hPJbd4evO9+BvN/Ko1CJEzGFfUbH0KK
	 /aC64U5Ob96qqHxTPixL5JNDxUdNFel6L1Di93fJ9Ov6sSlrGfGPo1fwxgKGgrnWodHz9
	 uhz/uwXjRx0ZY/XTNmO+yk7zCFPxZaGsxN1uQ7li7RwA43h9ex+qIYrb46GsfSDEZzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gn2CIrJ00DVncYEpgrTMMktUj8d7M2smjXagUHe5Jag=;
	b=YVWeIuXXptRaTf3FSu0rWP2S3Q0Mr6s2STL/Ep0AADh/ouxZY5LhW1oVj/Xy/02zpOuw
	 JU8KVw87fgsCoLBQQy2rAJOlEN05loOGl6BPP1ottl9aZ9FFYp6nfwdMloGWTpwLXt9h4
	 6dHWX//peKtzAqKn3r4GqTxzd6faWF3dCp8g72AFI8/Ycq2JCzxCE8sjFmmdsmxuExfXY
	 rXL6OEvwlbnsLNTgD/VR/ln73wrFSOpEE4It8zQR8Sm8+ffSWSUtX7MIxvyl1ryafw1iB
	 Jvfv74GnHSWTypY5LFlRjOWh9dIiu8ORTI6NHym58lxadFkO0RgJZxPBKPLqgLQZEhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zUP69o10;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98DD3606A336;
	Wed, 16 Dec 2026 16:01:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zUP69o10
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AF0AA1F01562;
	Wed, 16 Dec 2026 16:01:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436873;
	bh=Gn2CIrJ00DVncYEpgrTMMktUj8d7M2smjXagUHe5Jag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zUP69o10Eq2EC8D22G5BgjmHk3wiqD3+whjg+LfsQ08Ns0A47tXlp4Syw9ZHdYDos
	 VF5/EaQoQS2f9fTAK12YvbJHd+/hFe/8pAeaCQEta5UMAe+OGCrUEA3vGoDsTBoLrd
	 9rzHihtOTh2eOUdC+b7epaGtRls7MqmBp0/HWORI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 061/986] wifi: mac80211: clear the MBSSID options when starting an AP fails
Date: Wed, 16 Dec 2026 15:38:40 +0100
Message-ID: <20261216145331.069974373@linuxfoundation.org>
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
index 232909de3a2c5..ddcaa8ed88534 100644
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
@@ -1646,6 +1655,7 @@ static int ieee80211_start_ap(struct wiphy *wiphy, struct net_device *dev,
 		ieee80211_link_copy_chanctx_to_vlans(link, false);
 	if (err) {
 		link_conf->beacon_int = prev_beacon_int;
+		ieee80211_clear_ap_mbssid_options(link_conf);
 		return err;
 	}
 
@@ -1768,6 +1778,7 @@ static int ieee80211_start_ap(struct wiphy *wiphy, struct net_device *dev,
 	link_conf->beacon_int = prev_beacon_int;
 	sdata->vif.cfg.ssid_len = 0;
 	ieee80211_link_release_channel(link);
+	ieee80211_clear_ap_mbssid_options(link_conf);
 
 	return err;
 }
-- 
2.53.0



