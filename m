Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443881;
	b=xeplOZhaRqpAx62MZCxW+aBg4BaWObwkhxahJ/CS9uSpLTIDAs6JnC1uuNGTyLizLtxP
	 Uz5INwELLpIevz8gIh0XTOgYqqvLAEUlHfjJyTw3jR2lcOO4BKujUEF3a638yQNgJox5v
	 05extuWA0wtQZCbhMhcI377OywOzshexwS25TjiyGzG8CSqtTq9luEqMCJZuQWuNPpjoz
	 VbwE+O+uVePIevwU1YA4SHO35T2rR73HAQjx4TYNOJIsAazqylS9g8qB2XxwBgkFFvN6V
	 pBhOBy+Imu9MUGvRCIo8cCJoFPtVPQgJNSpSdrysGIjYltm/p750rvQV391QJ9Lqgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443881;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nMuYpf2EKl44JcM78kuAYrkkQnFyaYsu5fcpOJr49jA=;
	b=sfk+HRK624dGyrgPANQ3bD4UVGA0XHfbPah9Y9GR4eiWsJZ5o2va0T6p+thj6PEpsdaQ
	 7hwqpzyRg7mWp9WNzNQBDGI/DoytsZd3npk0XgzN0ig/DgslHao1d1vtBzkenJyxW3CXw
	 zA7kDWhwUkP8pibTutsWuDe13Bj2EI02B6N9AUmuoRh6yjG1akbfa/uirrXETOKeF+1jm
	 okQlckTsNoXQYhCzgy4/OySOrVuHDh9Uf5Ge4TFoErRSx6J3Mpi6S+1kViWQ55D1vJD9W
	 HmXLI8QwPkQVuk5EdrDEFB+5u1JnaUt4Z0HdBhRC8+488SJDxtgtfnrQn4Xpmvrn5Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gNIpDKJ7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1B7D606A321;
	Wed, 16 Dec 2026 17:58:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gNIpDKJ7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 22FBB1F01562;
	Wed, 16 Dec 2026 17:58:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443881;
	bh=nMuYpf2EKl44JcM78kuAYrkkQnFyaYsu5fcpOJr49jA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gNIpDKJ7Rot2PiIPyxqTx1gpzmAPHGWJCJjKx+E2w9W5lrcVw0mXlj/FQsulgVdx9
	 KQ1ySih7zC2jY5L9NL8hCOl5mXiD2bjyvzmgmbADoyPytJyzCCQhWy2/H6rRVFZV8U
	 7QwgKvVHz10PMfFEQxF9PP2Rz8k7z0y5LEGtYUj8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Pierpaolo Iannelli <pierpaoloiannelli18@gmail.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 527/631] net: dpaa2-eth: recycle the UMEM frame on XDP_PASS in zero-copy
Date: Wed, 16 Dec 2026 15:51:43 +0100
Message-ID: <20261216145308.211977207@linuxfoundation.org>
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


