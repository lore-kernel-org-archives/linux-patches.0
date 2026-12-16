Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436782;
	b=5kv/vSb5Sf5cuzmID/6i3KhGze0gSesPwVRv9eBmOw1vZBFUjbvsCxS7zXKnyVJalF/j
	 5CdAXbVhSEW2SrZNlabj2Z9+hj6FMDmMTwXjD2oppAWASA/krMXkCTtysPhG3/TDOavKt
	 FTb/7AgPU/TkCDN+lPnaFRocGPIMes7RafqepqodhRoNdGSj83PgINRRKB01RLwnerzgC
	 hYgQbUQ/QawwsifJBl3d4Zw4VLMi0kbt+m93YdaU6rZMN1pZpfplHpQ73KtsDNdC0GNL2
	 5apCBKDzbv5m9SU4pjVbiPSXejwRZEDPGLRuePDVydfkYipiVN7qYBtVvwAuP7ZZ8tg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436782;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=08v6Rpnnhf6oRNfp1+b1SWhlyVR5BNtXG20K5pXuFA8=;
	b=4eQq9awY7bXuaFnUcbV/zw/qeb66p0rAhPdLb6eD7KfylkV+p7okRidpqFmo4v4wFBkG
	 /iNzma0qIq6xECALoevunw+WWptS+p6IwlEBj1uMjX7S3owZjOQtm27eM7uhbLoxbmeW8
	 qSgNpPzBsDgX3Sd/5o984VE9dL18Ina+ZWQ7Yfm0N7ugeOUu+J6fPy1Pa4OrYuzUB+U66
	 nQbGyJWO0SXxaE1tlCkbu/s269Ef09US0BjFjBJBd/GcFqNMh7O9Qi2WdQ9u+aLzZVnmh
	 kKFV3fgsKlgaJKw6rtkxQALExC367rcV1pAHsZZiGBBmykeZKWZyuVY8Lk/volrJ5cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d6wm1dL0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 507B5606A31D;
	Wed, 16 Dec 2026 15:59:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d6wm1dL0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A0D081F00936;
	Wed, 16 Dec 2026 15:59:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436782;
	bh=08v6Rpnnhf6oRNfp1+b1SWhlyVR5BNtXG20K5pXuFA8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d6wm1dL0l3EIbA45Aytqia7nyswrp82PJh4ninO91b1/Xn72n1d4SMum3iZKROU8X
	 2dfFJuhTHtq4u0k/eO07em8nCAKrA7//5DtsTgc2bs7PSkQ87t9+Oz+U+P0EKuDz3s
	 ivk0+8qCkb10FX2oataPBMxcsdjnRKcw/eB3IFuM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 055/986] wifi: mac80211: release monitor channels on suspend
Date: Wed, 16 Dec 2026 15:38:34 +0100
Message-ID: <20261216145330.906016011@linuxfoundation.org>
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

[ Upstream commit 884b6cb3464827b411b59362e026a63c72274ab5 ]

A monitor with its own channel keeps its channel context across
suspend, which triggers the warning in __ieee80211_suspend() about
remaining channel contexts.

Release the channel on suspend and acquire it again on resume, like for
the virtual monitor.

Fixes: 9d40f7e32774 ("wifi: mac80211: add flag to opt out of virtual monitor support")
Signed-off-by: Felix Fietkau <nbd@nbd.name>
Tested-by: Devin Wittmayer <lucid_duck@justthetip.ca>
Link: https://patch.msgid.link/20261110185436.2015505-2-nbd@nbd.name
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/pm.c   |  2 ++
 net/mac80211/util.c | 26 ++++++++++++++++++++++++++
 2 files changed, 28 insertions(+)

diff --git a/net/mac80211/pm.c b/net/mac80211/pm.c
index f63676c448536..de0d7b093520f 100644
--- a/net/mac80211/pm.c
+++ b/net/mac80211/pm.c
@@ -151,7 +151,9 @@ int __ieee80211_suspend(struct ieee80211_hw *hw, struct cfg80211_wowlan *wowlan,
 			continue;
 		switch (sdata->vif.type) {
 		case NL80211_IFTYPE_AP_VLAN:
+			continue;
 		case NL80211_IFTYPE_MONITOR:
+			ieee80211_link_release_channel(&sdata->deflink);
 			continue;
 		case NL80211_IFTYPE_STATION:
 			ieee80211_mgd_quiesce(sdata);
diff --git a/net/mac80211/util.c b/net/mac80211/util.c
index 1b5a0ca31167f..0edc4ca8c9c9e 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -1655,6 +1655,30 @@ static void ieee80211_assign_chanctx(struct ieee80211_local *local,
 	}
 }
 
+static void ieee80211_reconfig_monitors(struct ieee80211_local *local)
+{
+	struct ieee80211_sub_if_data *sdata;
+
+	lockdep_assert_wiphy(local->hw.wiphy);
+
+	list_for_each_entry(sdata, &local->interfaces, list) {
+		struct ieee80211_chan_req chanreq = sdata->vif.bss_conf.chanreq;
+
+		if (sdata->vif.type != NL80211_IFTYPE_MONITOR ||
+		    !chanreq.oper.chan ||
+		    rcu_access_pointer(sdata->deflink.conf->chanctx_conf))
+			continue;
+
+		if (!ieee80211_link_use_channel(&sdata->deflink, &chanreq,
+						IEEE80211_CHANCTX_SHARED))
+			continue;
+
+		sdata_info(sdata, "failed to restore monitor channel\n");
+		memset(&sdata->vif.bss_conf.chanreq, 0,
+		       sizeof(sdata->vif.bss_conf.chanreq));
+	}
+}
+
 static void ieee80211_reconfig_stations(struct ieee80211_sub_if_data *sdata)
 {
 	struct ieee80211_local *local = sdata->local;
@@ -2210,6 +2234,8 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 	    local->virt_monitors == local->open_count)
 		ieee80211_add_virtual_monitor(local, NULL);
 
+	ieee80211_reconfig_monitors(local);
+
 	if (!suspended)
 		return 0;
 
-- 
2.53.0



