Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442668;
	b=0cn37mDtR10fEMS30WzGdUgNoHLk6iCLNIxKx3hkqo6txaWTeXgLqGiMQ02brPLpKY74
	 TYhtM/UleYIkBiG/tP/amAd2YJ96QCeabFaW7gCH7jT42nOQYyYb4Q4Ba1fVgd51KybSp
	 VCh8CyHxfP2Ei1hHA5b2QV4w5r6+IRlnQ0nI5ePN3E1IIBnN3qCjf7D80BFGcnPvE3FsB
	 ZXWSiaIcP7TbzNi4SQ39xObDXKT2eviuTibc77CBxXHXD9nmXRK6+VBcxjvhTr7G8i0Us
	 lfOGHxbgoPtvth9EuzXyFr7Na/N8nXDMPJBey/7WBUW5/EimlsuEEGpWt+EIO2xaZFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442668;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pKqVVeLMFHT0eDJKuYb73jArJszn2oAn7Z3CDPzNKSo=;
	b=dsRlQwLQ6wMRaf5zxUtUIrNqbthb6FJyS+olaVaL6SyWyZs1U9AeEiVz3IVSQ/iPviMN
	 7GDs7lvYfc0qO4yfUB2LD/FQK47zlKZZhnr4gOZvaqcOvOaDpCixfhhQ6B2PkLsG6b+HG
	 D7HGLCPVIIM1S/fjdBkpRkvPLFRdaR6UJLPO8fXR4j2ajw5jo9LrUB5wb7kTb+sWHdzn5
	 QafSrYaJ6oOD0YvKFdDPZPKR/+NFoVAIBV/xVrtD/WEzcRRFvmifklO0EQkYxFTt/HWcH
	 tqkQ0JFZUh1jDhmQKKzI5yKQX4HrtrDObsrwxwS1I6fPxtKT1cGwz2Dh3IY1Q4xNQlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DCExV37o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75A7606A334;
	Wed, 16 Dec 2026 17:37:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DCExV37o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B60D31F01562;
	Wed, 16 Dec 2026 17:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442668;
	bh=pKqVVeLMFHT0eDJKuYb73jArJszn2oAn7Z3CDPzNKSo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DCExV37odF7bXDnFDW7eUd2uzd+bnI8I28LIMW9DvsYbNFose+LxsDmyjiUz7tCU/
	 Co6dJSeGtCuuDL3Ai+YS0IHhif+T1QfevRoHgJ6YCiYQrLkl7zsEK4hhRzNAqqXMnD
	 KH3xg6aAVa56hAirMudRsUViT+3LBBgEmOKRetlE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+c38f93f387ac25eabf68@syzkaller.appspotmail.com,
	Eduard Zateev <hackerowskiy@gmail.com>,
	Johannes Berg <johannes.berg@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 080/631] wifi: mac80211: use owner vif for AP VLAN station TXQs
Date: Wed, 16 Dec 2026 15:44:16 +0100
Message-ID: <20261216145256.183929790@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index ac53dd047ee9d..0147cdc7a2eec 100644
--- a/net/mac80211/tx.c
+++ b/net/mac80211/tx.c
@@ -1570,6 +1570,13 @@ void ieee80211_txq_init(struct ieee80211_sub_if_data *sdata,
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



