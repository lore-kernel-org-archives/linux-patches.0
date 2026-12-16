Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436776;
	b=TdPHhdO3IDlFesIsk7rro80tUY4NcLln4OEFL6HYBPAcBB0ZJD9VA2SHWM1tEPVsD4yk
	 O7kZ69d0KQPs7OzFGuaqy8FM6WhoDnHLNUUX5UmpT7Po4+OgR1Qd5cng0fTEeRf4+lfI2
	 WoSqTgB31Fgsb76reldctSg2eqXIXrX9G3iuD1RNTUESJqdesaJkItKoScSOHVyb4RSxx
	 QxWrhTXbef4C1kTQ7bqXb1cvAR2QzfT/cdAae7tb2NdwsvlA5SXjGHV3rAFmnm4wtlTyS
	 izG+iBy5LHwBqjiEoZBf8LRPxw9vNt3AvstB6GfDMviYp8vQwkUP1PiJVGk8SUHqjQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436776;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t5JcM6KlgCNUzrQlSV9n1qStcdVZzUVQPOwGo2qvF8Q=;
	b=HiE88HImUbCgPEIGBRoFQxSfBV9nxEpwxCjame8gal6EYRnhBLihqMpHARdrl9v0vzQx
	 fv0l/DXQsVmFyk1lvjg6oW5vdz4KUGwHBCQATzEFWqLvpMccfKmx4z+mWBCpQxdJ0nwEp
	 902V5YAqHBDMRpBF4+FcDWTcYKo/ujbK3c9xTWiFMXWhNO8KrbTLL+PuXnYzqDODFdzIr
	 xuMOoxYNgkWVz/Y/en+cegmkrXdnjMSBJDDT1ibwqeBg1S+v097rp5ABdSo9lDdXJh7my
	 8FpQFvu2VqR++mHqW7yhWvDBHwATXRiUDTy/afTvIONZJdBt46JGFVHIYZV8LDvYmvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qzJE70vl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6AA9606A31D;
	Wed, 16 Dec 2026 15:59:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qzJE70vl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 272821F00936;
	Wed, 16 Dec 2026 15:59:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436776;
	bh=t5JcM6KlgCNUzrQlSV9n1qStcdVZzUVQPOwGo2qvF8Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qzJE70vl78lO8Af/256H2N0dE80G5psLY0QoiEbUFTeP3axELJr6dlrl1Z1C0Kl2J
	 QV7wQMP8U60fHDh5H+++OPXdCrYutJdsmK1Ifm7vlzLN4y0IytG2zLmizviyRaYert
	 0o0vszY/k5srF0KpQRoKU9z6CfOCvFnRI9N53/HQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+c38f93f387ac25eabf68@syzkaller.appspotmail.com,
	Eduard Zateev <hackerowskiy@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 053/986] wifi: mac80211: use owner vif for AP VLAN station TXQs
Date: Wed, 16 Dec 2026 15:38:32 +0100
Message-ID: <20261216145330.849002317@linuxfoundation.org>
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
index 595a5eabe47f6..09f548c99a0f6 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -1554,6 +1554,13 @@ void ieee80211_txq_init(struct ieee80211_sub_if_data *sdata,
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



