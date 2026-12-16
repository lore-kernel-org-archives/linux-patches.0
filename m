Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444473;
	b=LQC+IJK1YVfFlnSW1v4xCOqHdBOfcqMS2mg0T7vYpgxeVIZ3eJK4lfEelhCsJl1uX3qH
	 TcUoW8ye4CaHrgfNr/JYH5mi22dDqZJ3a8aYSCXcs2Xn8F1CPqL3kzUnLdw2FpM1WM80H
	 xnBLGbUjBHEAAD7SHGZiicdosM68tfkjQg+JMoTzJh+d8MFzAeZVD+c6+sPmNuE8wyRRx
	 uxIuZhijPUDfNPql0vSLgG4hAOQ8VE4jTUzJDcjmP4cfEcXf0q4CH93Lt3H1uodH7IPbK
	 Ia3rFKZxlHBDOHB24tFQ0yLNfC7Oxh/UpqbxDf8UgQhv4+0f0FlVJTH5cj64im5/3IA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iauqh0NF7028SbPaOIBH+rTydCA+DslWXOKSUztEfE0=;
	b=tOIU4slYbYAV+/7M9LCb6fkjxJP+8cNYid3fMXBzq3AI37nmcuBAo0fRJ0flaOyRN7dA
	 MWYjghWPt2wPCdJ0YcuBsnJAjoFVBBh/+SjHNKwyGxMqLzoECbtMtCbDlnHcGC849ZCHb
	 1+IGx3ulEnrjiqydJt+qwsnVlyzGlQRPlXR0suFLwg/PqFy2XJJ6p42tIV9XSPDcD0v9E
	 mcc1YlCLlMxDFpsvq6PyjNp9xi7h7hoLFNzvoUlQ8hYQOULdlVZyKoIVbAi18GNdndBNV
	 04LK7ImcQECEQMDdFbQh9Yy90vZ09CdwgxMLCqBphrmttj7htuVRKoeK4IAD8H68sJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="y3Hvq8/6";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8228C606A33F;
	Wed, 16 Dec 2026 18:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=y3Hvq8/6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D507A1F00936;
	Wed, 16 Dec 2026 18:07:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444473;
	bh=iauqh0NF7028SbPaOIBH+rTydCA+DslWXOKSUztEfE0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=y3Hvq8/62wpATvHx8pfhTYwI9jMXn6zOrBq9pUMbQCGla3B3bPv7mYUXI3hTDCmU6
	 DZ43huH7hi+btVCjo6y2SmfhsU+PZoyJkOIIXfk2MM9fNR8dED7UNzHHqmBUcHs+aO
	 PQQD3EyrbuL9ehSYpyDwit+Imi79umoI8B8V+8uc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+c38f93f387ac25eabf68@syzkaller.appspotmail.com,
	Eduard Zateev <hackerowskiy@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 083/540] wifi: mac80211: use owner vif for AP VLAN station TXQs
Date: Wed, 16 Dec 2026 15:45:40 +0100
Message-ID: <20261216145248.382495646@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Eduard Zateev <hackerowskiy@gmail.com>

[ Upstream commit 6acf038efc458eb1e70c5e9c00b71326b4ca52aa ]

AP VLAN interfaces are not added to the driver, so their station TXQs
must wake the queue through the owning AP interface.  Keep the AP VLAN
interface in skb control data for key selection, but associate its
station TXQ with the driver-facing AP vif.

This avoids calling drv_wake_tx_queue() with an AP VLAN vif that has no
IEEE80211_SDATA_IN_DRIVER flag.

Fixes: e937b8da5a59 ("mac80211: Add TXQ scheduling API")
Reported-by: syzbot+c38f93f387ac25eabf68@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=c38f93f387ac25eabf68
Signed-off-by: Eduard Zateev <hackerowskiy@gmail.com>
Link: https://patch.msgid.link/20261026095414.149334-1-hackerowskiy@gmail.com
Signed-off-by: Johannes Berg <johannes.berg@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mac80211/tx.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/mac80211/tx.c b/net/mac80211/tx.c
index fc8c3eaa2eaf2..4c7534e3d8c74 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -1550,6 +1550,13 @@ void ieee80211_txq_init(struct ieee80211_sub_if_data *sdata,
 	INIT_LIST_HEAD(&txqi->schedule_order);
 
 	txqi->txq.vif = &sdata->vif;
+	if (sta && sdata->vif.type == NL80211_IFTYPE_AP_VLAN) {
+		struct ieee80211_sub_if_data *ap;
+
+		ap = container_of(sdata->bss,
+				  struct ieee80211_sub_if_data, u.ap);
+		txqi->txq.vif = &ap->vif;
+	}
 
 	if (!sta) {
 		sdata->vif.txq = &txqi->txq;
-- 
2.53.0



