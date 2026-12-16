Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440388;
	b=XJJJsHmzGWmuXV636/pxYKPELhm/4Egn2TfmmpSZulW5EvS8Odj6SdUcpw1an8QEQIf4
	 RwINVbWrMX+tQ1Gqe8B3Sh2i8cstbMg4jOFQy+Fy2EoeClmUJ0WIFmqmr4XJOyscchILH
	 JX63zD9rtyTYQ21CFMD+LnChRmOCJ+pBa0GYRO708nYSYU/nbR5+MKjXe8fIrJyMqv3pY
	 qadlam7x7NsURxshzOyzoE9UiTg02cGVqDCSqiH1uGUZ7yyl+vLKQ0/Rgrdfp9JRUxUWJ
	 e3bNvuruRcAurkz77P7eVlJcen7VSkdjjdixyLpRtYr8uXYqYMhDdcq0qgMsAbeksjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440388;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p+C6xwQICOo4ZcOGAAG6hPoPv/6YtzKI8f8lkDWhptQ=;
	b=kWru6Fks7+3UT4KrE0s3wKT7JKh61BgBOaxHgyXqOTc89AUqv/WSsE/wyYHlg3NFDxA5
	 AmQArytcotp+xx4t/TKb1CCtjsGnLFTT87z0oPX7Wvz+OgpjQffscw9whAC1qkVkQGz6m
	 AZHrd2UdX0I8yFhdEBZRw+svWQborXsKWFafjOg4P5vCMIQKzFV+55VPk/oId2gXiITZm
	 Mn3OTgE6DMbHH/FnzVWJza1KIsMavjSuQnwUCpjQdLOcTWc+7zNb2xf1jBQdWYzqWgbnn
	 N6svwppbLXoAXOQZwqMFaSQRHx0w7dIQCC/WX3eCuZH478dC9eomaA68b+FMUS0FAkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i6oMK4L8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF313606A31D;
	Wed, 16 Dec 2026 16:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=i6oMK4L8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51CFE1F00936;
	Wed, 16 Dec 2026 16:59:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440387;
	bh=p+C6xwQICOo4ZcOGAAG6hPoPv/6YtzKI8f8lkDWhptQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i6oMK4L8DhYwFMUTeZWRjPbu/nhw4t5LsXfQJQ/4a+i2uVhjnds/8qMcBaTiMUV3Q
	 NbNjVf54CBCtCg4RshIYhMbqEfSUfklLPOoEMhLHyoZ2sxS8skkBwJNfPSd6VUzbo9
	 9ktuojuaosgArmBOz/+9DvpoCUrMjxB75sKGJ1/k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+a59b5291776979816910@syzkaller.appspotmail.com,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 049/747] wifi: mac80211: only operate on TDLS peers in the TDLS code
Date: Wed, 16 Dec 2026 15:41:59 +0100
Message-ID: <20261216145306.880877146@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Johannes Berg <johannes.berg@intel.com>

[ Upstream commit 6f0a100df8539ce90f37c14e1945f396ca2410bc ]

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
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/tdls.c | 21 +++++++++------------
 1 file changed, 9 insertions(+), 12 deletions(-)

diff --git a/net/mac80211/tdls.c b/net/mac80211/tdls.c
index 33657ca92ae57..91a65f275b3fd 100644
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
@@ -1457,6 +1454,10 @@ int ieee80211_tdls_oper(struct wiphy *wiphy, struct net_device *dev,
 	 */
 	tdls_dbg(sdata, "TDLS oper %d peer %pM\n", oper, peer);
 
+	sta = sta_info_get(sdata, peer);
+	if (!sta || !sta->sta.tdls)
+		return -ENOLINK;
+
 	switch (oper) {
 	case NL80211_TDLS_ENABLE_LINK:
 		if (sdata->vif.bss_conf.csa_active) {
@@ -1464,10 +1465,6 @@ int ieee80211_tdls_oper(struct wiphy *wiphy, struct net_device *dev,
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



