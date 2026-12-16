Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441360;
	b=RZKgm1dx4ycRzD7fnc3JlPI+QTKCTa+fuWj0yi5D1ejCDsuQVkOrNJ4HRmMXOvK/WJKj
	 TUj4ImCmsfWbte2MP9WH5HQiHLGzmgLZ4IPJ1iKjqWlts+k3gboMYyerViJNsfRJibnSO
	 zWDm99F4U05VSWHkV3vGhbs8tzUkJWJDWA0RDyKB4iqYCvWN5hXs03DcVu1DYBp09Vm4f
	 7tU4S/5Gni16zOwl4m3P0cjDLTcharoeSXgwPPnykLwqcpMWGLnmUeYdudyejqxs2Ue12
	 kbS/oT5oiZFKrAE7Zcrqtf/SD8HnFH8tIPWWdL5Ij5+ZV0YhXrPYELXSBMQnPLZzBfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441360;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+u1o0ey07e5N1JP5ztXFCjIiKVvGwcxwR4Qt6EuwSps=;
	b=WjLmYrCkHCES2FZMpbk6Zg+kG6v41ReXBZnxxL8/KVke90Yh+l/gK69ZdvXjXWJEiv/k
	 o3Tf7Y9eIClvj0ZoeQLjmpRx5Fs2+FyxLdEJ0y3lbb+ExtX3actT8MKslh2QbOmvRyXRF
	 pHLTdo2m7fF9HkOKWJkYzNdBnlwzOO0+pfIsw4QIGK94yWXbl9GhnVz8t3ouR/PFMhs+w
	 WDRLa7MDP//2+1f8QqPsn+vIwQR+eBa+M26LGJ1Gs0wNM6j3LmP9KuLt043J9uXkz6CHB
	 POPdcXbSw+kieaytElJIuoQQVEmA9f9eAm/2hwbkYvxEjLk/AtFHyVyu9adcCLo78BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="sIdLt/hu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B233606A31D;
	Wed, 16 Dec 2026 17:16:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sIdLt/hu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C1F01F01567;
	Wed, 16 Dec 2026 17:15:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441360;
	bh=+u1o0ey07e5N1JP5ztXFCjIiKVvGwcxwR4Qt6EuwSps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sIdLt/huxdPCItpMpm62EgcT9DiBMIaRDiuB2bhP4iTEPjE6lJfiJGJiOEf+e46E5
	 V2rCkICz4MW/QHzQSR1WbJ6jAEF2ap2DmxrWJQVr7KPjsPDWpK/Jksixa+sh8O5gsY
	 sGoXahCZ4u3sxbNYrHN5nJleQRf0xYWYYsYqCci8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Nikhil P. Rao" <nikhil.rao@amd.com>,
	Brett Creeley <brett.creeley@amd.com>,
	Jakub Kicinski <kuba@kernel.org>,
	sashiko-bot@kernel.org
Subject: [PATCH 6.12 397/747] ionic: reject Tx ring sizes below the minimum
Date: Wed, 16 Dec 2026 15:47:47 +0100
Message-ID: <20261216145316.756616406@linuxfoundation.org>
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

From: Nikhil P. Rao <nikhil.rao@amd.com>

commit c5aabb4fcbec182ac6e27fb04430d56780d0935a upstream.

ionic_tx_cq_service() wakes a stopped Tx queue only once
IONIC_TSO_DESCS_NEEDED (44) descriptors are free. The threshold is
sized for a 64 KB TSO skb at a 1500 byte MSS and assumes the ring can
have that many free; a Tx ring of 32 or fewer descriptors cannot, so a
stopped queue is never woken and the netdev watchdog fires.
ionic_set_ringparam() only checks that the size is a power of 2, and
the ethtool core only checks the maximum, so such sizes are accepted.

Reject Tx ring sizes below IONIC_MIN_TXRX_DESC.

The stall was confirmed from the wake and stop thresholds, not
reproduced. Tested on an AMD Pensando NIC: "ethtool -G <dev> tx 32" is
rejected and leaves the ring unchanged, and "ethtool -G <dev> tx 64" is
accepted.

Fixes: 061b9bedbef1 ("ionic: Rework Tx start/stop flow")
Cc: stable@vger.kernel.org
Reported-by: sashiko-bot@kernel.org # Running on a local machine
Signed-off-by: Nikhil P. Rao <nikhil.rao@amd.com>
Reviewed-by: Brett Creeley <brett.creeley@amd.com>
Link: https://patch.msgid.link/20261117-b4-ionic-tso-max-segs-v2-1-f9792566c5d5@amd.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/pensando/ionic/ionic_ethtool.c |    7 +++++++
 1 file changed, 7 insertions(+)

--- a/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
+++ b/drivers/net/ethernet/pensando/ionic/ionic_ethtool.c
@@ -656,6 +656,13 @@ static int ionic_set_ringparam(struct ne
 		return -EINVAL;
 	}
 
+	if (ring->tx_pending < IONIC_MIN_TXRX_DESC) {
+		NL_SET_ERR_MSG_FMT_MOD(extack,
+				       "Tx descriptor count must be at least %d",
+				       IONIC_MIN_TXRX_DESC);
+		return -EINVAL;
+	}
+
 	/* if nothing to do return success */
 	if (ring->tx_pending == lif->ntxq_descs &&
 	    ring->rx_pending == lif->nrxq_descs &&


