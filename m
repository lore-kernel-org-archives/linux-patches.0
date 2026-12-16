Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439449;
	b=Jvh6pbSeXy26S0SRxioBv3v/misZjS+xP9zoNuuSwUa3PPBxekCZCjyE5Po9211fkGVA
	 zJJITJD/WKeak2m69C2IsR2UKZRBoRboxYC43X1cHtWaUiMiaEvaI0fK5HEwBx6PSW98J
	 OwneLwzV5zRWW8v3b/SkcLVCq+v9xI1/1NDaKV3B1bNeJv9RZkek6ZsGnx05V00y/Lb9Q
	 GBDNWzWsPiL067eWdyn00yjxjAcV6+aurbiVU3no7Gb7bAjgKu/zpBvezeRtZaijbMVA4
	 DCOdcjYY3bCw2qKLW5/EM8Rb41p1cEu2LhWQxK1Q3eJ3IpapvGCU8gYcU0tKJHj9tiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hItpsulvEhKKFqYLNfUCy/P2Yw2DzEwU76OdYt4wmoM=;
	b=f1jEU8SgsV+TrT6C0zVMwAaavI+mYgNWPFf5oTHpLGKcZqBmt9bMjrPViTNZ/vxJ6Il8
	 INAX2JH3GhlKhYs5WNAXCEjAzvjcFZEtW0tOY5Tv3CTrfmCCiQwfe/Utv48IM0Js0s5gd
	 wgbqzp+IQQmnTZbNOpxlGaP//kCYbRXjNpZYliQhyYlmBGwi2FgF3kX60bP++GxyPix+b
	 TStVpqhY2g/RClX1O6lbv4rPICPI+gbFUN7bIG57xylRXANsp/MfW46Td7B1gPv86VXH4
	 ApukaV870bVoUTpY1CgsptkRvh1vSjYoK8CwGtCvwnddRojyR1GR8mMIKjlClyKhl4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2aylW+g1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA424606A31D;
	Wed, 16 Dec 2026 16:44:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2aylW+g1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 487001F01562;
	Wed, 16 Dec 2026 16:44:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439448;
	bh=hItpsulvEhKKFqYLNfUCy/P2Yw2DzEwU76OdYt4wmoM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2aylW+g1pxiszFCAyLIgvRkmzDqYGTHEGHQdSOWNjb8yzfXIFYQ1kRvtCvZzYlMEZ
	 6QWRUZVYmovXr8lWQz/eUkL6xXZ4+UJl35F+jzrHa9eKMT27RFjrmqjf6h0uhT43h1
	 Jlu+mxTQPTUvZdxOjvQznaYKcl/f2lx1HinqvhMA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 701/986] net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy
Date: Wed, 16 Dec 2026 15:49:20 +0100
Message-ID: <20261216145345.710761853@linuxfoundation.org>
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


