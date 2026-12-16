Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433088;
	b=Ku+p3lxdaUUorsCmaXynF9n80yWUBF7h1HDvB7D4wq19DJlgd8B0VM9q9HXCyqfi0Fk0
	 I0x4aoTqJKbbPb2flvgev/vKpL7/J8CQ/O6lte50H6gaocvB5YMwBfmKFTCfAYg+3+vRT
	 LM035QY418g+w8lNeBMUJ/WnXbj1popA44n/HTytiAojKFjkBigYX+ZLObPC4tR3gwt21
	 WuuhhOdvKhyyddr/jyPVxYtPvtgVUBHiCg2sS3cxoteiNdiYerN2+NRw180U7Mq+Owt/9
	 EmfblU/jyD7IbHwC/BEuWzESpzj2iGf4mnSZsncoRbK62lYORJsiTt4yjCE7ut1mumg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433088;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=QGviYLZTdWzdhzURN+pj5iC1jTGvbYETNX++e0NFYHU=;
	b=XTHmzclsBUB5JiEcVkqgaFRozEzDars1nX9RDBBDyKoG/qonhlhPUmjNr/01gvCURtc3
	 iQ3Y5e/b5M6m8k7Z8B7Xw5IT4Wm7oFt7PiPW0mNPI87mKQ0Bb8bxhbpDWv7YHPNJiNZax
	 hoLp/E6eCbrTdynClpZ7gOoQNRBnPPuF6U1QXktqS6FhOeZ7FbK4/Sb/hMHzk+z+LlNCG
	 UCNpnJmUCJ04jUue0gxxS+KjLcxxpnanqpdiU47GukeV3W3OtMZzdk1bTU2d+sCZL64jY
	 UE/spWSFrs04ff5DUYPOnpJo0LbGiz+1A74wS7FrwTHfGTnbRRw3o9zVrTyI+KUC4Rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eFAibn2J;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40846606A322;
	Wed, 16 Dec 2026 14:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eFAibn2J
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BE6E1F00936;
	Wed, 16 Dec 2026 14:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433088;
	bh=QGviYLZTdWzdhzURN+pj5iC1jTGvbYETNX++e0NFYHU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eFAibn2Jh9XZz38QWGlxDmq+NkaVPlr7r2DCMXGPXJuzkWWuqd+aAvnXgTy9KVaAi
	 3eEAWEZnx1vz1YuiBcw1up45MrzvpwBvJCa3xzNmW9Auiy3lmgjW5a2E6VusHPRC+M
	 A5edYzsWP0U+fdzmjahf7rEV7ZmzdWWGNHSB4D9M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Felix Fietkau <nbd@nbd.name>,
	Devin Wittmayer <lucid_duck@justthetip.ca>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0031/1124] wifi: mac80211: release monitor channels on suspend
Date: Wed, 16 Dec 2026 15:36:12 +0100
Message-ID: <20261216145343.478346202@linuxfoundation.org>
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
index a96078a6bfa29..c46a11d100af4 100644
--- a/net/mac80211/util.c
+++ b/net/mac80211/util.c
@@ -1726,6 +1726,30 @@ static void ieee80211_assign_chanctx(struct ieee80211_local *local,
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
@@ -2360,6 +2384,8 @@ int ieee80211_reconfig(struct ieee80211_local *local)
 	    local->virt_monitors == local->open_count)
 		ieee80211_add_virtual_monitor(local, NULL);
 
+	ieee80211_reconfig_monitors(local);
+
 	if (!suspended)
 		return 0;
 
-- 
2.53.0



