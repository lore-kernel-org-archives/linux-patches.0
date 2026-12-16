Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443786;
	b=e+fvMvYE+71K0OrOJrX7F5UpHk7J+bt73f/yxL5nNEvxy0gIkBquI3dNEQ7rB3BQRtyc
	 WBIPXjDaYt2MpDnxpsx+xBnV3kr/PTy+t3QE31EQlIEMqiqz+1GFgwTieUJZIvX4WiqFg
	 jBEqq9yPgKaTG+A55aRnMGxSZkJIKb9XmvNawDy+hKO5mx/NVKISP4K946TlwWYqF5MXS
	 CVxJt5Rc8UHjDcpHjNHn+2ag1nTTX1Fs/rOADRNeYsUAWe0DqVYlPn9dwU8UH9t6VuhYd
	 Wzfx6v5g/XQGUm9DJRHWi3HQY5bBO3rgMCn948gBNAVofKi6+KhSEE+9jrk8FZ03e5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443786;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i1Bg52TNaFRZyGj7NfptJYUAR9Ba4rN5SalBZBPKzEo=;
	b=VPo6P1mPF1xZQPK4O5kpg3WjW5ohszAyUXfKByqCPbaQ0XjJhizAL1/BpCT4VhTPbsPP
	 EV/0r+hoO7B6fKIKwZXKcmjmofNfbmd/ef8DcfVi8d/b0aqQ7tb7OHpaaK87KSFe1y4L7
	 +ubCWGOo81aMVr98VdATeQF328Rql+oa7bEATQdtH4Y6gPrkEKV4nttkbmLsQZ4himNUp
	 du5ks88XCjy6RgpDdRYIkhtS5InR1JHaSIccgHf83rOT2dXBNa4T3IYPO2OweDdkWQW0F
	 JpqiYC9L1uWbJCWG3zQTzCjF2jQX79O1YhpxXV+T6g6IjfTwkjY7eVPDdIaJsht7fIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wLUSIUNr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA41A606A320;
	Wed, 16 Dec 2026 17:56:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wLUSIUNr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 36B891F00936;
	Wed, 16 Dec 2026 17:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443786;
	bh=i1Bg52TNaFRZyGj7NfptJYUAR9Ba4rN5SalBZBPKzEo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wLUSIUNr8/S7Uvt6nm1RWVaJ5EwnCBnSD1Jj182B3hCtbuWmoP29Re/yDrSql7PjH
	 /BvD+8NgiaaFFtOBp0StdO1SW4DueIXgF8tzHgfJ5e4pmiEBH2xLVlclfX2tzBfOjE
	 mTWA5vxcfLCm79Y/18Qc2sKy1anZf228DbtBijTk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yifan Zhang <yfzhang23@stu.pku.edu.cn>,
	Miquel Raynal <miquel.raynal@bootlin.com>,
	Stefan Schmidt <stefan@datenfreihafen.org>
Subject: [PATCH 6.6 510/631] mac802154: validate pinned interface before beacon transmission
Date: Wed, 16 Dec 2026 15:51:26 +0100
Message-ID: <20261216145307.751260488@linuxfoundation.org>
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

From: Yifan Zhang <yfzhang23@stu.pku.edu.cn>

commit 95f8663344549635ca33a5c7448139378f912ee8 upstream.

mac802154_beacon_worker() selects a beacon request under RCU and pins
the corresponding netdev before dropping the read lock.  The transmit
helper used to read the request again, so a concurrent interface switch
could make it dereference an unpinned netdev.

Use the pinned wpan_dev throughout transmission.  Under RTNL, verify that
the request still belongs to that interface and that the interface is
running.  Build the beacon from the protected template while still
holding RTNL, then hand it to the locked MLME transmit helper.  Free the
skb only on errors before that handoff.

This closes the interface-switch use-after-free without transmitting
through a stopped interface or leaking the skb on the stopped-device
path.

Fixes: 5f26a690e8ef ("mac802154: fix netdev use-after-free in beacon worker")
Cc: stable@vger.kernel.org
Signed-off-by: Yifan Zhang <yfzhang23@stu.pku.edu.cn>
Reviewed-by: Miquel Raynal <miquel.raynal@bootlin.com>
Link: https://lore.kernel.org/179378621331.55520.8126896786309171541@stu.pku.edu.cn
Signed-off-by: Stefan Schmidt <stefan@datenfreihafen.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mac802154/scan.c |   41 +++++++++++++++++++++++------------------
 1 file changed, 23 insertions(+), 18 deletions(-)

--- a/net/mac802154/scan.c
+++ b/net/mac802154/scan.c
@@ -354,35 +354,31 @@ static int mac802154_transmit_beacon(str
 				     struct wpan_dev *wpan_dev)
 {
 	struct cfg802154_beacon_request *beacon_req;
-	struct ieee802154_sub_if_data *sdata;
+	struct ieee802154_sub_if_data *sdata =
+		IEEE802154_WPAN_DEV_TO_SUB_IF(wpan_dev);
 	struct sk_buff *skb;
 	int ret;
 
-	/* Update the sequence number */
-	local->beacon.mhr.seq = atomic_inc_return(&wpan_dev->bsn) & 0xFF;
-
 	skb = alloc_skb(IEEE802154_BEACON_SKB_SZ, GFP_KERNEL);
 	if (!skb)
 		return -ENOBUFS;
 
-	rcu_read_lock();
-	beacon_req = rcu_dereference(local->beacon_req);
-	if (unlikely(!beacon_req)) {
-		rcu_read_unlock();
-		kfree_skb(skb);
-		return -EINVAL;
+	rtnl_lock();
+	beacon_req = rtnl_dereference(local->beacon_req);
+	if (unlikely(!beacon_req || beacon_req->wpan_dev != wpan_dev ||
+		     !ieee802154_sdata_running(sdata) ||
+		     !netif_running(sdata->dev))) {
+		ret = -ECANCELED;
+		goto out_free;
 	}
 
-	sdata = IEEE802154_WPAN_DEV_TO_SUB_IF(beacon_req->wpan_dev);
+	/* Update the sequence number */
+	local->beacon.mhr.seq = atomic_inc_return(&wpan_dev->bsn) & 0xFF;
 	skb->dev = sdata->dev;
 
-	rcu_read_unlock();
-
 	ret = ieee802154_beacon_push(skb, &local->beacon);
-	if (ret) {
-		kfree_skb(skb);
-		return ret;
-	}
+	if (ret)
+		goto out_free;
 
 	/* Using the MLME transmission helper for sending beacons is a bit
 	 * overkill because we do not really care about the final outcome.
@@ -402,7 +398,16 @@ static int mac802154_transmit_beacon(str
 	 * transmissions, wich anyway does not have a huge impact on the
 	 * performances given the current design of the stack.
 	 */
-	return ieee802154_mlme_tx(local, sdata, skb);
+	ret = ieee802154_mlme_tx_locked(local, sdata, skb);
+	rtnl_unlock();
+
+	return ret;
+
+out_free:
+	rtnl_unlock();
+	kfree_skb(skb);
+
+	return ret;
 }
 
 void mac802154_beacon_worker(struct work_struct *work)


