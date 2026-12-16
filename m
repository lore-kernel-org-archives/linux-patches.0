Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438720;
	b=fq0+iZO8n1iL6HXW7et9ieUZvJ6OCB0KaP8p0uL+V373BqDDaP/ncSsPxhNp/6yv5LEp
	 eqY3c3IAigltkqZbErsCzB6qvWQEjv+WKtwiOVzjGyhucuHPFI8GJC5sE2kWt3pzbQEZ3
	 FIcUl1bCx2/RJTWjsOoQS2gJpz9xj/01abW2sjLMDuHEF7TIC9ZrL6FnUyRdQli+ghKFM
	 2JoBWBmCpr4NVJbgxpK6kOqk+gTfChUY7LCXyccuTpQw2vZQjDIeKkQfG2nNykpW86bJT
	 uuuh3gGq/q0UeaTs4SUM5HOscrtzhXRSSaoWwKP2M3yYhtth5YBMLb0gC4ylK3Nd+og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XN2d9CV5UNseKhdoEw8RSLPh9Gq0KJtXRJAFEiYutIQ=;
	b=gTYo3mYODmQXgT9yOB5czaHUPRU9CtHmoErBnPAPSM9g8k32rtVW7/NkF+CFlL+oOqOe
	 M+IL3xypGOhL0tIz5cJvtBMpeQ57wOWK/qUa8xzzq7KSMyvMtDDfOfj+u4toNVEuJfUBZ
	 Bv1eWgEH7ZWGl5RpBQkBWbgXwU5uNMIP7Cf7Iwxc5WDtf39vTI0AAjXROxQQ21g7Eiugx
	 8CUw8zYjUZclG28WqXSRDYGwAIZGgy9y4OGyN9NwIMpoC5mGOxK5L8ZXSgO+XFFBj80J3
	 7QjtotMQrYuYI7Df89w/gOjsdq3Hqu0fDNbP7CpNaA280QPFj3HKCUcSA+xo0+r8Qfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OBAapJqM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DBD1606A31D;
	Wed, 16 Dec 2026 16:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OBAapJqM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7DCB81F00936;
	Wed, 16 Dec 2026 16:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438720;
	bh=XN2d9CV5UNseKhdoEw8RSLPh9Gq0KJtXRJAFEiYutIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OBAapJqM20DIZu5fQNjqP75Gq+WxF8LRSr43CIOkTGEtBCGKi2+sr3Jr/kLNSyjxc
	 SQ/k6JX6TJFx7grM2gS4GnUxfUTfBMlHKR8fncMS9eGHDY6z6Py7GWJb6QrR6Hq3EE
	 HaJzaRoBk231Tmb4UEYxliHWJvAC2+57pb0h5WfY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Nikhil P. Rao" <nikhil.rao@amd.com>,
	Brett Creeley <brett.creeley@amd.com>,
	Jakub Kicinski <kuba@kernel.org>,
	sashiko-bot@kernel.org
Subject: [PATCH 6.18 444/986] ionic: reject Tx ring sizes below the minimum
Date: Wed, 16 Dec 2026 15:45:03 +0100
Message-ID: <20261216145339.741910719@linuxfoundation.org>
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
@@ -695,6 +695,13 @@ static int ionic_set_ringparam(struct ne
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


