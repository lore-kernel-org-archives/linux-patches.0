Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436682;
	b=UUYLjyTj5ntFaTVKukZVn/iNs5zHsiMeVKb1m12pn85RIaTBTugye8iBXkOyTRH6ctZ+
	 WcMV9SW0cxpnJNQhWv7B4Sr+HzDCATXhkH+Ent8IV6D/XFaSIOLgO0RHLx9/HmX5jR/vn
	 oMVsCQ9QBP0WJ3d5lLfla1H+RkepPuiSdM7Q/rCfNmUCInRY6F/o2bzPl9mZOBqo9g/G1
	 h+5+XNIgr7i0R+UyWFViSBEQ0thz5h4gXwGX1w9jlwyOnuFYkZ/Y2NRS4fEAgDp55RL15
	 U2McC9hmXQNPH33CSy2DlK7eiROm8INUIGyAeRxgKZx3tnfn4cr7gBOuJ7PP3vQ/8UA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436682;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BvCpfs2QajR9l52rTfRN3rrANHPewlM3o1pWM6a101o=;
	b=IKF8BoFLwTF20WUB1lqpGsa+/6Po7JcFiMnbn+xHPIviD2gLMTFJ+cCmKes88+YXo3vA
	 7RNlCpo3SVo8kr+jKuGJNNEeiq5yR+CJ1vlsIP5OfeK90/mgiHwBH5HpaeMIwDUB5O0od
	 SEFhEnzUfw6yM3XOw5LOSzTTLZuQrqQsVPAQV80v6s1V+eyVYXQB9LpPdECtBT8G2PgoQ
	 1fI99dICSfXnyNMaKBF5sNpDPIWOzNmqXxOzoMm7FYAgW0LqyeHBlVdER6ltB4ao8nOrM
	 BBqf+FxybV9MqhmyYotZANv7mey4vqCENrj8ky/rbQivN9CHRJv+OpweTB1b9SSHN6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TdzMRMCs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEDE8606A31D;
	Wed, 16 Dec 2026 15:58:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TdzMRMCs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 15DBE1F01562;
	Wed, 16 Dec 2026 15:58:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436682;
	bh=BvCpfs2QajR9l52rTfRN3rrANHPewlM3o1pWM6a101o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TdzMRMCsQ9MQQz0uFFycuDTOSiocF8cP/bjzpJ65k3IDTBYT+hN7Uw9xSw9tPvu6q
	 EHHDNauDlmmOJ0/LtgWv2pvEL6/p0Pn0gtjr9cbmvkOohSrcv0ZhuVs2xpYnchEIMT
	 nAj4PN3hpz9la7a0MPpLY7pld9eTlKSrwfalrV8Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+a59b5291776979816910@syzkaller.appspotmail.com,
	Johannes Berg <johannes.berg@intel.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 010/986] wifi: mac80211: only operate on TDLS peers in the TDLS code
Date: Wed, 16 Dec 2026 15:37:49 +0100
Message-ID: <20261216145329.623151291@linuxfoundation.org>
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

From: Johannes Berg <johannes.berg@intel.com>

commit 6f0a100df8539ce90f37c14e1945f396ca2410bc upstream.

ieee80211_tdls_oper() can operate on the AP station, which then
yields various warnings when the AP station is removed then or
at a later point in time after being confused for a TDLS peer.

Always check that the station is a TDLS peer.

Assisted-by: LLM
Fixes: dfe018bf9953 ("mac80211: handle TDLS high-level commands and frames")
Fixes: 17e6a59a365a ("mac80211: cleanup TDLS state during failed setup")
Reported-by: syzbot+a59b5291776979816910@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=a59b5291776979816910
Link: https://patch.msgid.link/20260904165722.3bad8b79679b.I99618745e83cbe9b9804179387be15fcd3505ae3@changeid
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/tdls.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/net/mac80211/tdls.c b/net/mac80211/tdls.c
index 83ebd9ab2e9b3..bca300e5d0d9d 100644
--- a/net/mac80211/tdls.c
+++ b/net/mac80211/tdls.c
@@ -1143,6 +1143,7 @@ ieee80211_tdls_mgmt_setup(struct wiphy *wiphy, struct net_device *dev,
 	struct ieee80211_local *local = sdata->local;
 	enum ieee80211_smps_mode smps_mode =
 		sdata->deflink.u.mgd.driver_smps_mode;
+	struct sta_info *sta;
 	int ret;
 
 	/* don't support setup with forced SMPS mode that's not off */
@@ -1169,14 +1170,10 @@ ieee80211_tdls_mgmt_setup(struct wiphy *wiphy, struct net_device *dev,
 	 * Allow error packets to be sent - sometimes we don't even add a STA
 	 * before failing the setup.
 	 */
-	if (status_code == 0) {
-		rcu_read_lock();
-		if (!sta_info_get(sdata, peer)) {
-			rcu_read_unlock();
-			ret = -ENOLINK;
-			goto out_unlock;
-		}
-		rcu_read_unlock();
+	sta = sta_info_get(sdata, peer);
+	if ((status_code == 0 && !sta) || (sta && !sta->sta.tdls)) {
+		ret = -ENOLINK;
+		goto out_unlock;
 	}
 
 	ieee80211_flush_queues(local, sdata, false);
@@ -1458,6 +1455,10 @@ int ieee80211_tdls_oper(struct wiphy *wiphy, struct net_device *dev,
 	 */
 	tdls_dbg(sdata, "TDLS oper %d peer %pM\n", oper, peer);
 
+	sta = sta_info_get(sdata, peer);
+	if (!sta || !sta->sta.tdls)
+		return -ENOLINK;
+
 	switch (oper) {
 	case NL80211_TDLS_ENABLE_LINK:
 		if (sdata->vif.bss_conf.csa_active) {
@@ -1465,10 +1466,6 @@ int ieee80211_tdls_oper(struct wiphy *wiphy, struct net_device *dev,
 			return -EBUSY;
 		}
 
-		sta = sta_info_get(sdata, peer);
-		if (!sta || !sta->sta.tdls)
-			return -ENOLINK;
-
 		iee80211_tdls_recalc_chanctx(sdata, sta);
 		iee80211_tdls_recalc_ht_protection(sdata, sta);
 
-- 
2.53.0



