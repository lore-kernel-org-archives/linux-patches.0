Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441974;
	b=KQM9JYwzL9vCzPOmwBk2YwirmxRSKZ9NtrxU8cJAUN/w/kK+I6aC84RfSZjmS5TMDoFH
	 kTfXhWy4ML3BRoIb4wq/GidsDZQV6DHJ3bDeixIB9zC+EfwslJAk6j9oqyuouhzTfPshU
	 wcr3DSMkEs32akDo5aW+TX6lcMF6Z8Ag6IFjRCN0i14AEeGbYlS1s+vptWc71wHCtTarw
	 BkS0UgCClJ42abQsl1p2Sqg/BZQldw1Z0a3PYdE6mu4+g/eIdmEGraV6pJK1pJwz/uLjc
	 ZBGL51gVOIdWIUBbklelrnJiAd+8LTErh446bS8ljqdkLqCJ2v580/t2jnTM5t6Zjzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441974;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6qvTWXAsgzviwdoJGvI4ifX0ZfV3XddKcvG/eLU/0Hk=;
	b=jrVD6ZCNKRYP75qUO2pQANCDvqMlNaMK1w7CI7Lbi092kF1F0fZbGy+Qe7L41gYRv+vm
	 fH0PilT77FYtoK3sVA30tmh4B9+H0660mhk18OEPbyO0zAU4YmNZhdTwIdk2dxyH9wTiw
	 rlDQSNT5CjWVb4rT/1VEqGZNmTZG12uOMlh+7W41MoACCV/kuyxWFKxXx+Vp4MbkHuiZv
	 McvEFj9HEOXz+sAYeM7szC6hwiI1q8EfLgZi0Qqfe9MSE7p3GDq4OBOyKVUazSPZZC91o
	 Ubb+1u77Ahl8bHxwFL+RMHkaquVyGYdywPZGuT5N9ZkPY3FO0eucoKK0ZA8xnScxl6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XRRzBprH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DC78606A33D;
	Wed, 16 Dec 2026 17:26:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XRRzBprH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 892A81F01568;
	Wed, 16 Dec 2026 17:26:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441974;
	bh=6qvTWXAsgzviwdoJGvI4ifX0ZfV3XddKcvG/eLU/0Hk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XRRzBprHtyDLfQuTN/46GcrxafnsNcYkV6c5VoRJ2hh/8sd+FB5/rsVJvmbYvy0RU
	 lqHNeHA9rzvtYNhlHrKYvccXxx+MSYy2HurdSBOYhX9tw1riXA+Hp0Qx3ykaC0cUyU
	 zQirTSN5M0JkqBPZESHBb1n9r8/aG6vVw5Ga7a8M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 615/747] net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy
Date: Wed, 16 Dec 2026 15:51:25 +0100
Message-ID: <20261216145322.156445886@linuxfoundation.org>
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

From: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>

commit 5a3d7fad06b5ea74280f6b14ad837f45d1f19d0f upstream.

dpaa2_xsk_rx() copies the frame into an skb and hands it to the networking
stack, but never returns the UMEM frame to the hardware buffer pool. The
frame is neither redirected nor recycled, and ch->buf_count is left
untouched, so dpaa2_eth_refill_pool() never runs: after
DPAA2_ETH_NUM_BUFS (1280) XDP_PASS packets per channel the pool is empty
and the queue stops receiving.

The non-zero-copy path does the same copy through dpaa2_eth_copybreak()
and calls dpaa2_eth_recycle_buf() after dpaa2_eth_receive_skb(); the
error path of dpaa2_xsk_rx() recycles the buffer as well. Do the same on
the XDP_PASS success path.

Not tested on DPAA2 hardware: the defect was found by reading the code
and reproduced with a userspace harness that extracts the real function
from the tree, compiles it against mocks and simulates the pool
accounting.

Fixes: beb1930f966d ("dpaa2-eth: recycle the RX buffer only after all processing done")
Cc: stable@vger.kernel.org
Signed-off-by: Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>
Link: https://patch.msgid.link/20261126151816.173729-1-pierpaoloiannelli18@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c
+++ b/drivers/net/ethernet/freescale/dpaa2/dpaa2-xsk.c
@@ -142,6 +142,9 @@ static void dpaa2_xsk_rx(struct dpaa2_et
 	/* Send the skb to the Linux networking stack */
 	dpaa2_eth_receive_skb(priv, ch, fd, vaddr, fq, percpu_stats, skb);
 
+	/* The packet was copied into the skb, return the frame to the pool. */
+	dpaa2_eth_recycle_buf(priv, ch, addr);
+
 	return;
 
 err_alloc_skb:


