Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436779;
	b=ahxdg0Wxl3nJZYWjaPXqYVPe1f6P+Ziv/WueWq8rfZdeIdu4OaFxWSlxEeD8GwHWUEYH
	 l+8t+OuzFAgASt+2UJ6GGJTGFdPLaIbrDGwJoKD/7I7vuTEGkPV4cwmbYJ2nj+lifN5AL
	 WiQ37Bn57lsy1MKKg2dYgY2gy8VgPCy4krW6AxnApSateWWarNRY56Pl10CpyIeuTNEmh
	 htez02316LeVUC0L+xt9LrFPqXImn25my1QmmaMEaCy0NW5TQTB1g/DkgY30hER12B9TL
	 S/z4WEJfutKqh+z2P7E82ZqNvM+hf4m29NDr1bxqH18p8LGguukBGiBkxqnz/Ohv/IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=J1+4RWL2MpgC+xKBobulI1rhGQZBOngcpw84evsJeuc=;
	b=TSw10Tk/cqhhFZGkyOgNrZmkfr6HEpIomc+xA+G92fwxjcub1Su6AfDDoaL2lplPRWwN
	 hJ0qAN4RlNvKyxvnnUZoo5uYuS7B0oocTVRblB0r3/s8hU9H/MWjB/NYIkse6GG9y13E6
	 W8URJugibPZPVz9/glGMkBKTTyF28TJDs3HAMqUxr6Ra6JiLESrtxWW05sGclE4IF36za
	 bJM0zP6CYeGbhURKSfBr/z2DQC8chnQh84vnaxivb3GXtRo+QN1HxniKxzX9wLirw5Qg3
	 ecIReAnX1EdVCvHLMn3xLEANTmDKnaq8c1+afn6PinDgJsI791NtXHf2QFV5t8srB8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ON/C/+Yc";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8779F606A31D;
	Wed, 16 Dec 2026 15:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ON/C/+Yc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAEBD1F00936;
	Wed, 16 Dec 2026 15:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436779;
	bh=J1+4RWL2MpgC+xKBobulI1rhGQZBOngcpw84evsJeuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ON/C/+YcR+b9ECQ9Ebj/58q0hvW69ZemfgAXv57Fz5GNzYvfkbsSbSpT/6zMU5Y5Q
	 WAA1fpVv2M8emUWpzF71064AUgvOpsIGLtlLkv2jZ4PmXYdmWmNwb9O+Fvizyah7lf
	 rgtRvKKrqm8eDVFqYeZM5OS6gZtY4MaaSg5r0N4I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 054/986] wifi: mac80211: keep the monitor chanreq empty without a channel
Date: Wed, 16 Dec 2026 15:38:33 +0100
Message-ID: <20261216145330.875599040@linuxfoundation.org>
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

From: Felix Fietkau <nbd@nbd.name>

[ Upstream commit 6d8a03e39262e80426e8cb7097ecc028365edf17 ]

ieee80211_do_stop() releases the channel of a monitor, but leaves its
chanreq filled. When the monitor comes back up it has no channel, yet
the RX path still filters on the old chanreq and drops all frames
received on other frequencies.

Only keep the chanreq filled while a channel is set on the monitor.

Fixes: f92e0cf19ae0 ("wifi: mac80211: filter on monitor interfaces based on configured channel")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
Tested-by: Devin Wittmayer <lucid_duck@justthetip.ca>
Link: https://patch.msgid.link/20261110185436.2015505-1-nbd@nbd.name
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/cfg.c   | 5 ++++-
 net/mac80211/iface.c | 2 ++
 2 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/net/mac80211/cfg.c b/net/mac80211/cfg.c
index 25bb1fed9b606..bb28774fba4f6 100644
--- a/net/mac80211/cfg.c
+++ b/net/mac80211/cfg.c
@@ -1086,8 +1086,11 @@ static int ieee80211_set_monitor_channel(struct wiphy *wiphy,
 	ieee80211_link_release_channel(&sdata->deflink);
 	ret = ieee80211_link_use_channel(&sdata->deflink, &chanreq,
 					 IEEE80211_CHANCTX_SHARED);
-	if (ret)
+	if (ret) {
+		memset(&sdata->vif.bss_conf.chanreq, 0,
+		       sizeof(sdata->vif.bss_conf.chanreq));
 		return ret;
+	}
 done:
 	local->monitor_chanreq = chanreq;
 	return 0;
diff --git a/net/mac80211/iface.c b/net/mac80211/iface.c
index bdbf41def36c6..79ebb1cb65105 100644
--- a/net/mac80211/iface.c
+++ b/net/mac80211/iface.c
@@ -727,6 +727,8 @@ static void ieee80211_do_stop(struct ieee80211_sub_if_data *sdata, bool going_do
 			break;
 
 		ieee80211_link_release_channel(&sdata->deflink);
+		memset(&sdata->vif.bss_conf.chanreq, 0,
+		       sizeof(sdata->vif.bss_conf.chanreq));
 		fallthrough;
 	default:
 		if (!going_down)
-- 
2.53.0



