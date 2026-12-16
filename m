Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434924;
	b=LyQkP7TkF1aRZJ5h+NxcGetemq2GUp7OUGLbbzNIRbb8TILLni6FL96s9Q9tSw8acKQq
	 uANVgngAP1+AZvOcjK49Qh9DnnOWvfL/3A/Us96KSZYgHqKalcWodeO0mI6PFqMZ/+sO2
	 iwRYjqTBXY+XpNmsnt6qvQ1me258J21y1tmKm/XD0tKqx9rr088U8mQTGYvQ4rHCd4tge
	 uE+T4+SHV4f7D+hPY5PmwlNcvaAE5/Oq7uX9U+NXGdMaHzBs1f2E8U/qDqGJZlL8yi4wC
	 DSx2GzJvSBh2MppbujaNKiVwSGjLFkGqgIAXna5gzWLi899vXiH6VtXvFWKKTCo3gAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434924;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3vGy4kt+g12F5CEu7jBewSAhCRnMRm6q7MpHF0bOy4U=;
	b=WPnbbwaQCyl75Bmo9bp0IDd4wrNjZRf0VKPxFIGCw7OimHq1F83TrH7gHbj9Re3OUvlv
	 rP8JUz2hn196XjoCYqAc0Ms8+OvIutDNi93d/M2TtCAQ/ZbdZmVVKn9j8sImOKUzQ6idS
	 tpjupWFlVcwT2uacnVdcOVvRnx9d0LH+MiLCjYayGUCArXZORI6dSqnEPAY0N3bxmNQdX
	 j+fGc1W8R9uF4jPXhCb7BAeoKelgKgz0XL2enAdcsBRGRo3QLU6V9ktMY2Luv8QCfEvYX
	 ZmAxCuqgJk1jaXk2T6/T7MZhhgSPTvGxbUviDcov/tihIA4HIfdkAzjn/75ty4fY7Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MD5fx5Ia;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54ABA606A31D;
	Wed, 16 Dec 2026 15:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MD5fx5Ia
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F8C11F00936;
	Wed, 16 Dec 2026 15:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434924;
	bh=3vGy4kt+g12F5CEu7jBewSAhCRnMRm6q7MpHF0bOy4U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MD5fx5Ia9ZAH4K5KTM1zJ/Ea6IfCiX2tX+/NMtkQl2Mu0lxo4AIWw9nd/+27qTWF/
	 8dG12XvGAQcGhmO0UCA67fyt48tFhQnZWSYBqvkBmHBNQNBRicB8NTfmoGOivHnIRz
	 rzCGJx78atmFXbL6IO9dg70DhyRMueq8IoeIZ+I8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Nikhil P. Rao" <nikhil.rao@amd.com>,
	Brett Creeley <brett.creeley@amd.com>,
	Jakub Kicinski <kuba@kernel.org>,
	sashiko-bot@kernel.org
Subject: [PATCH 7.3 0517/1124] ionic: reject Tx ring sizes below the minimum
Date: Wed, 16 Dec 2026 15:44:18 +0100
Message-ID: <20261216145355.425082131@linuxfoundation.org>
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
@@ -714,6 +714,13 @@ static int ionic_set_ringparam(struct ne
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


