Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436212;
	b=LBU8DqqbLcC7r8GbrdmLuQN5a6ZmxLLfjw38ZFXuBM+wY2RKvVoPmeVnRJP0qiF7FGaE
	 5eVBBIoBc8UfnHAMtBBfHGycflMh/ipmKtMxcBJQ8MfV8k1snshEjXerBpN8vFBd5OIJX
	 W0Royq49r+n+OcQ4d9XHYGx1lx+ReM+duUo6w7DJwUz6R1rrtPCiJ/ZDhoKM1GzahCUcC
	 SHb7l0PWqqrQY0FCIvzfF5PdS5xL5UfE+HrkExSwQPtEvzwhENw/6TDdz1+gxmWzyrj+t
	 JFujLJ8rMDnCNi0e73SXaVy0m8sjlb7ovIA25E71pA+dQDW1TqACuMHIMgozI4WXPZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436212;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P4GGkj2Tsh+XnfpRK5PrUQRH9zsL5vFd6iufuEgFXdo=;
	b=lb0t5Gdqxg90F2w4VCTyI5omXP5eYFx43XSghVFwK5mp5KYXTgM+ekKzzsWmgyt781ez
	 7u1uKMxu4w6BMCzJZxbrd8T+OHBuLZZ++3NIrr6Z5E4zU4hQuuy84GxzXcxkenT9zmzJe
	 JQOjbej1sA7Kv6fKVN1E2HWumnLEUN6oODTvpHM5qMeaZImF0plGYapimKGuZYLQHQHwR
	 T+gErSROGwo3Mr/rSt7nVXa4AcP1aUPD0GuvnDgEJlEoyDe22+m2aVemI8MjYRNgaJCPT
	 /dEhsmtiPs8fa0Nkb8eSuQiUmjLzpf1eMDIYDZtR38qHbtS6qyxJAOZCklGShjX+g4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0UadsoTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7256F606A31D;
	Wed, 16 Dec 2026 15:50:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0UadsoTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C4ECA1F00936;
	Wed, 16 Dec 2026 15:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436212;
	bh=P4GGkj2Tsh+XnfpRK5PrUQRH9zsL5vFd6iufuEgFXdo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0UadsoTfDSNF8bfNu/tXRDQVMUI9CBiZH/AOPrWFHKFelUvhCG03GNzhC4mLl96jm
	 57l0g5XrvzVdK+pd049fA4BOwz/Rx8BnGptLIyjal8BPqnheu5cgoU9AQZrtpFuGW6
	 Xmym4O7QvKPRg/I1h0HMnhgdMZGBwPvy4DQ04l5E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhao Li <enderaoelyther@gmail.com>,
	Jeff Chen <jeff.chen_1@nxp.com>
Subject: [PATCH 7.3 0974/1124] wifi: nxpwifi: stop AP TX after preparing channel switch
Date: Wed, 16 Dec 2026 15:51:55 +0100
Message-ID: <20261216145407.191835410@linuxfoundation.org>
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

From: Zhao Li <enderaoelyther@gmail.com>

commit 91339fa2801eb81420d03bff7eaaa042e0c41a3a upstream.

A channel switch with block_tx set disables the carrier and TX queues
before the CSA management IEs are installed. If installing them fails,
the request is rejected but TX stays stopped.

Stop TX only after the IEs are installed.

Found by code review. Compile-tested with W=1.

Fixes: 73b01e57ed3e ("wifi: nxp: add nxpwifi driver for IW61x")
Cc: stable@vger.kernel.org
Signed-off-by: Zhao Li <enderaoelyther@gmail.com>
Signed-off-by: Jeff Chen <jeff.chen_1@nxp.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/wireless/nxp/nxpwifi/cfg80211.c |   12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

--- a/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
+++ b/drivers/net/wireless/nxp/nxpwifi/cfg80211.c
@@ -3114,12 +3114,6 @@ nxpwifi_cfg80211_channel_switch(struct w
 				       &priv->dfs_chandef))
 		return -EINVAL;
 
-	if (params->block_tx) {
-		netif_carrier_off(priv->netdev);
-		nxpwifi_stop_net_dev_queue(priv->netdev, priv->adapter);
-		priv->uap_stop_tx = true;
-	}
-
 	ret = nxpwifi_del_mgmt_ies(priv);
 	if (ret)
 		nxpwifi_dbg(priv->adapter, ERROR,
@@ -3136,6 +3130,12 @@ nxpwifi_cfg80211_channel_switch(struct w
 	memcpy(&priv->ap_update_info.beacon, &params->beacon_after,
 	       sizeof(priv->ap_update_info.beacon));
 
+	if (params->block_tx) {
+		netif_carrier_off(priv->netdev);
+		nxpwifi_stop_net_dev_queue(priv->netdev, priv->adapter);
+		priv->uap_stop_tx = true;
+	}
+
 	chsw_msec = max(params->count * priv->bss_cfg.beacon_period, 100);
 
 	nxpwifi_queue_delayed_wiphy_work(priv->adapter,


