Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434927;
	b=Sn6OmZujkC4I2et47kvyc2vhDPqZU3xzuO4h9hZFhX1qqbJujCtlxYbgblE+n/gnTGXo
	 dbNopVRThJiHlkbWfH1TTkeKZnT3dnU1wHVKjuWO9tSAnxFX9KYhq+XhsdS2iLIqbvqIn
	 Q//Es4h3aduWl6rpjrv8GUSiAs64pcjiDF8N+StJT995K7iv2tzbJn/HZ20dXM7ezDHe6
	 fyWlJLA7Ii/IPj5dLrFDfjF8L+bCwiwHSpzup5Qi0r0E0RkAiAtF5C+ehtMx693FwhdlT
	 feH3GSJNw9BPDG5+MoFjG5g54TLYEP9HlXAw/4Zk2RI0nZLTP0DQ7kN7Khs9xvdMWKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434927;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=arMC18kdOEcqqVIzGFumo4rBrDX8gFseaBig/HG/0Rg=;
	b=F5PkDPzT4Yvw8wSH7n+K9z5wyS+Hkcrcz7Mq5uMoa626+CB/iqJoTpK4kdsTObF82lMl
	 9wj9/1Utqaklfdo6t8pmR1KYjTsPuQTqNxT8veoetwtY5EEiVMQadCCw3vthtf1d8tJ34
	 +qVNPKJPR0stQXUJ9qZ6S6AkTox3QncJW8NcLuG2KSXAoqqxnVr70cIgL4Ap0/bA9WwwB
	 m0YJx8wLcuN3xsQuA9Dg1hSPShM4WSPrfHcHEW4p+HTUH8bke574rh35oZWNkvnposjR1
	 48Gd/SaUNx8SEMJYAU0LWCLv33oxHTjizglUWnTaBq94TlXFaRCqq5dBYxrM8V6syUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q9NkIpLH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2418E606A31D;
	Wed, 16 Dec 2026 15:28:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q9NkIpLH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 75F031F00936;
	Wed, 16 Dec 2026 15:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434927;
	bh=arMC18kdOEcqqVIzGFumo4rBrDX8gFseaBig/HG/0Rg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q9NkIpLHPTMMNOpp+cXBGYTxZCjzBltImfd3QGlY+M5JZVkhLqJxje1/eFW9EDgXr
	 5Jh78ujgH8f/qezKxJ2ZQkak0XD3hCQC2kshPCV40Y9/j50rOdWGLvoXuCpeoeAIlf
	 r/LvPT9iybs+xPebG4TRfaM5CZ8no64+BW789BGQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jakub Kicinski <kuba@kernel.org>,
	"Nikhil P. Rao" <nikhil.rao@amd.com>,
	Brett Creeley <brett.creeley@amd.com>
Subject: [PATCH 7.3 0518/1124] ionic: limit TSO segments to the minimum Tx ring size
Date: Wed, 16 Dec 2026 15:44:19 +0100
Message-ID: <20261216145355.456269050@linuxfoundation.org>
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

From: Nikhil P. Rao <nikhil.rao@amd.com>

commit 0778833b9602b2f1b331e2a2d69243847aea95d0 upstream.

ionic uses one Tx descriptor per TSO segment, and a Tx ring holds at
most num_descs - 1 of them. The driver does not set tso_max_segs, so
the stack can hand it GSO skbs with more segments than the Tx ring
can hold. ionic_tx() then stops the queue waiting for descriptors
that can never become free, and the netdev watchdog fires repeatedly.

This was hit in production: guest TCP traffic with an MSS below 64
produced 64 KB GSO skbs on the default 1024-entry ring.

Raise the minimum Tx ring size to IONIC_MIN_TX_DESC (128), for the
hwstamp and kdump Tx rings as well, and set tso_max_segs to
IONIC_MIN_TX_DESC - 1 so that every Tx ring can hold the largest TSO
skb. Larger GSO skbs are segmented in software. 127 segments still
covers a 64 KB skb at the 536 byte default MSS.

IONIC_MIN_TXRX_DESC now only applies to Rx, so rename it to
IONIC_MIN_RX_DESC.

Tested on an AMD Pensando NIC with GSO frames of about 1500 segments,
injected through a tap with a virtio-net header and redirected to the
ionic netdev with tc mirred: without this patch the Tx queue stalls and
the watchdog fires, and with it they are sent.

Cc: stable@vger.kernel.org # 6.18.x and older: be1b70ab21cb: net: init
Fixes: 0f3154e6bcb3 ("ionic: Add Tx and Rx handling")
Cc: stable@vger.kernel.org
Suggested-by: Jakub Kicinski <kuba@kernel.org>
Link: https://lore.kernel.org/all/20261112082753.6ee90fc8@kernel.org/
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Link: https://patch.msgid.link/20261117-b4-ionic-tso-max-segs-v2-2-f9792566c5d5@amd.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/pensando/ionic/ionic_dev.h     |    3 ++-
 drivers/net/ethernet/pensando/ionic/ionic_ethtool.c |    4 ++--
 drivers/net/ethernet/pensando/ionic/ionic_lif.c     |   10 ++++++----
 3 files changed, 10 insertions(+), 7 deletions(-)

--- a/drivers/net/ethernet/pensando/ionic/ionic_dev.h
+++ b/drivers/net/ethernet/pensando/ionic/ionic_dev.h
@@ -16,7 +16,8 @@
 
 #define IONIC_MAX_TX_DESC		8192
 #define IONIC_MAX_RX_DESC		16384
-#define IONIC_MIN_TXRX_DESC		64
+#define IONIC_MIN_RX_DESC		64
+#define IONIC_MIN_TX_DESC		128
 #define IONIC_DEF_TXRX_DESC		1024
 #define IONIC_RX_FILL_THRESHOLD		16
 #define IONIC_RX_FILL_DIV		8
--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -714,10 +714,10 @@ static int ionic_set_ringparam(struct ne
 		return -EINVAL;
 	}
 
-	if (ring->tx_pending < IONIC_MIN_TXRX_DESC) {
+	if (ring->tx_pending < IONIC_MIN_TX_DESC) {
 		NL_SET_ERR_MSG_FMT_MOD(extack,
 				       "Tx descriptor count must be at least %d",
-				       IONIC_MIN_TXRX_DESC);
+				       IONIC_MIN_TX_DESC);
 		return -EINVAL;
 	}
 
--- a/drivers/net/ethernet/pensando/ionic/ionic_lif.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_lif.c
@@ -997,7 +997,7 @@ int ionic_lif_create_hwstamp_txq(struct
 
 	features = IONIC_Q_F_2X_CQ_DESC | IONIC_TXQ_F_HWSTAMP;
 
-	num_desc = IONIC_MIN_TXRX_DESC;
+	num_desc = IONIC_MIN_TX_DESC;
 	desc_sz = sizeof(struct ionic_txq_desc);
 	comp_sz = 2 * sizeof(struct ionic_txq_comp);
 
@@ -1062,7 +1062,7 @@ int ionic_lif_create_hwstamp_rxq(struct
 
 	features = IONIC_Q_F_2X_CQ_DESC | IONIC_RXQ_F_HWSTAMP;
 
-	num_desc = IONIC_MIN_TXRX_DESC;
+	num_desc = IONIC_MIN_RX_DESC;
 	desc_sz = sizeof(struct ionic_rxq_desc);
 	comp_sz = 2 * sizeof(struct ionic_rxq_comp);
 	sg_desc_sz = sizeof(struct ionic_rxq_sg_desc);
@@ -1642,6 +1642,8 @@ static int ionic_init_nic_features(struc
 	netdev->features |= netdev->hw_features;
 	netdev->vlan_features |= netdev->features & ~NETIF_F_VLAN_FEATURES;
 
+	netif_set_tso_max_segs(netdev, IONIC_MIN_TX_DESC - 1);
+
 	netdev->priv_flags |= IFF_UNICAST_FLT |
 			      IFF_LIVE_ADDR_CHANGE;
 
@@ -3284,8 +3286,8 @@ int ionic_lif_alloc(struct ionic *ionic)
 	lif->index = 0;
 
 	if (is_kdump_kernel()) {
-		lif->ntxq_descs = IONIC_MIN_TXRX_DESC;
-		lif->nrxq_descs = IONIC_MIN_TXRX_DESC;
+		lif->ntxq_descs = IONIC_MIN_TX_DESC;
+		lif->nrxq_descs = IONIC_MIN_RX_DESC;
 	} else {
 		lif->ntxq_descs = IONIC_DEF_TXRX_DESC;
 		lif->nrxq_descs = IONIC_DEF_TXRX_DESC;


