Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916234;
	b=1Dz3ykHS0l5wkiXWU59Kr25doEg1sIfDhWoUq/JsNr53qX89skqAfhneDwKLyw3bwFK0
	 asaceHwr9j+EJu3WWRBf6EGyH+DfaQaQ5VqwZULigi/BYOZfPyngx40ei2A9LyopEJlgD
	 utB+vGNSxSunDvzjyWAofiTTZMeM0MwU3FnBkfMCh0BRo+ja6/MUPZ4CILMsExTy4p/Vr
	 BwMhMedKt3+fzDqaG2I1H14Ix8Cf+PkzQsxFfq9Bk3/sSRLZ/8+gIa7fSCMgqOi/bR2KM
	 kdrX2Zd9ygEvu7F8cJTJ6WQ/P6qibStlwgneXPEvPCDyCKxKKm4fJgf0RwjK6AlT/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916234;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TwGKp11sRm9+abBlr1Y+2qIGodcm4Irln7F7h5rYO0I=;
	b=LXCvgyRHjvwFxdAO+FrSp3glz3AkLPnCIVeVUzEdJF2Jz4mtqVdU+OIRAkLBqXE4JLN0
	 pFip5NeoWNmlkjGQtI7gVGYiokvwJr3g/L0WnbifSAt5oqVRGrnfLSZKVOM3ZWCxE/uwP
	 75AzFjBFNFmB6pRgjwLgMIVCFYnqI2TqIpyMS9g+UuquVVKg/zUE5clzUhYTs66HPVsBd
	 8rX5Layf/m/OK8eFQArLGp8DDv0V2Y8PT9EDQWt7Q4PXgQGuiel2AhkagMiMlPQ45gBaL
	 LSO+a6kLt+5Di3HaGwa0wAhUkL8JpnGsCpTChfqAp4Mtln8Sa2aaOZ1SI7Tatx8hCcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vL5Le5AL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03459606A31A;
	Thu, 10 Dec 2026 15:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vL5Le5AL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 515C51F00936;
	Thu, 10 Dec 2026 15:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916233;
	bh=TwGKp11sRm9+abBlr1Y+2qIGodcm4Irln7F7h5rYO0I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vL5Le5ALijevn7RGnXlEsE6hJr1Z80/G2XCwJUK+EMlZbOVLrA6f5zG9uuc5XaR/S
	 63Kq2+nDhQjSdYD94S5mkQycWJabIG3buJDXiCDyNZI9CLN0Wjpnu0Xce6D8aUDdRc
	 nWY8iph7kQ/2aABmpl45FFYNRAt+ovS/mGgZiTc0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Luka Gejak <luka.gejak@linux.dev>,
	Mehmet Fide <mehmet.fide@screeningeagle.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 305/502] wifi: mac80211: abort chanswitch when leaving an IBSS
Date: Thu, 10 Dec 2026 14:37:33 +0100
Message-ID: <20261210134031.267657298@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

[ Upstream commit 12f97c692dcbce088554a5530c79c55174ccee1a ]

ieee80211_ibss_disconnect() leaves CSA active, as ieee80211_stop_mesh()
did until commit ac7472a24bd4 ("wifi: mac80211: abort chanswitch when
leaving a mesh"). An IBSS left during its countdown and joined again
refuses every new channel switch with -EBUSY.

Abort the channel switch the same way.

Fixes: cd7760e62c2a ("mac80211: add support for CSA in IBSS mode")
Reported-by: Luka Gejak <luka.gejak@linux.dev>
Closes: https://lore.kernel.org/linux-wireless/796598480d47c5bf474d11828769e864b8209558@linux.dev/
Signed-off-by: Mehmet Fide <mehmet.fide@screeningeagle.com>
Reviewed-by: Luka Gejak <luka.gejak@linux.dev>
Link: https://patch.msgid.link/20261025193615.1123718-1-mehmet.fide@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
[ sashal: Used the existing interface teardown sequence in place of the unavailable ieee80211_vif_unblock_queues_csa() helper. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/ibss.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/net/mac80211/ibss.c b/net/mac80211/ibss.c
index 668a0ba725204..cc6ab1e92b205 100644
--- a/net/mac80211/ibss.c
+++ b/net/mac80211/ibss.c
@@ -696,6 +696,16 @@ static void ieee80211_ibss_disconnect(struct ieee80211_sub_if_data *sdata)
 	ifibss->state = IEEE80211_IBSS_MLME_SEARCH;
 
 	netif_carrier_off(sdata->dev);
+
+	mutex_lock(&local->mtx);
+	sdata->vif.bss_conf.csa_active = false;
+	if (sdata->deflink.csa_block_tx) {
+		ieee80211_wake_vif_queues(local, sdata,
+					  IEEE80211_QUEUE_STOP_REASON_CSA);
+		sdata->deflink.csa_block_tx = false;
+	}
+	mutex_unlock(&local->mtx);
+
 	if (!sta_info_flush(sdata))
 		synchronize_net();
 
-- 
2.53.0



