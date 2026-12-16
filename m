Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438377;
	b=LOJZ9+pqFFgYHL1akvIEGYv1ItbzEMEXlj4bvceu+v/BWT7xvJDVcUc170a6qs+6x7FN
	 F9cCcL0Fu5OBIO/ee2Oq2g/2nTFR3QbF8iuDEkyYj+A9yvn9/x5AstvmzPXMiceMd8RZ9
	 R5yY36zYDg8Oz7sfX3Lr0x5GxNW/WsPqslhqXpMOMXxJBHVFbTlsxIkGnsx4HpGLOtBGS
	 A/Sy7XJmnoxhKnvQi7w94XSrf50gOSkAFrl1zeZJK2Yz/+rgUfVlcDwv8r0vNPODdH8Sz
	 MRmyLS4wHh1i/Ta7K+j9k2+K5dgqtsloEakpwELh1EgqA83Jxqp4qVvIdAX9UjlQ3Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438377;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LmvTvwK+KHGNvgsgdows573X1D1RAdjRJMu+WBkHtXE=;
	b=w5k5obaeVjrsblewpK2kaii5lCxA7E1XSkww4RsF0+7KngbT1n3OUR0yZX6ukMTVv97f
	 Pvsqm/mXxi37qx6qmyMQDzoIQxfETYAfh3UuwZMt0HuOGt3G4vop4ZVz2vSCyqiDvXcfd
	 KuIzlj9ihGLmHJtiqYmV4J4nNjJz97zKoWvM3Ru6WNl2/mZs34AfUxUSKhSPNuto2+rEp
	 eLHA12xEnPaEcvne9NlaaxeS+ZswP1a2pSWYEDXxWumadNfv4GPDTA/qi9rlBhQj6cBnS
	 4QHe5ZKz5py+CXoDrY5TlhmXsI8nB3uzToylKU2a83gfR++PbT21FKd0ZW+I+2KtrOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O6OCGsBh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BF2F606A31D;
	Wed, 16 Dec 2026 16:26:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O6OCGsBh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7CA0B1F00936;
	Wed, 16 Dec 2026 16:26:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438377;
	bh=LmvTvwK+KHGNvgsgdows573X1D1RAdjRJMu+WBkHtXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O6OCGsBhL262LvzyBvHZ8iv5QxefRRsjlL85GiQq3CnvYT6MZdFE4gF96YgnsWr49
	 O/ZhZrsmW+aK0BN20YTuxAA6gcYLR8AXLV0BJtc4hwVcmFkWxm0b7cLaDYFNWgcdwU
	 1bALFrW5jeceU0bHetBW9jl+2QRXqu6as3U1Seu0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Schippers <simon.schippers@tu-dortmund.de>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 322/986] veth: wake a stopped peer txq beyond real_num_tx_queues
Date: Wed, 16 Dec 2026 15:43:01 +0100
Message-ID: <20261216145337.044636115@linuxfoundation.org>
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

From: Simon Schippers <simon.schippers@tu-dortmund.de>

[ Upstream commit 8a0b03058ff700deb74f4b38f5a254238bdf4e07 ]

Since commit dc82a33297fc ("veth: apply qdisc backpressure on full
ptr_ring to reduce TX drops"), only the peer's veth_poll() wakes a txq
that veth_xmit() stopped on a full ptr_ring. veth_poll() skips txqs at
or above the peer's real_num_tx_queues.

If the peer shrinks its TX channels while such a txq is stopped, nothing
wakes it. netif_set_real_num_tx_queues() keeps its state, so once the
channels are grown back, its first skb is requeued forever. With a single
root qdisc this blocks all transmission of the device.

Look the txq up below num_tx_queues instead. Waking a txq that is not in
use is harmless.

Reproduced in virtme-ng with a UDP flood from veth0 into veth1, which has
GRO, while switching veth0 between one and two TX channels: without this
patch veth0 stopped transmitting within 11 cycles in 3 of 3 runs, with
it veth0 kept transmitting through 30 cycles in 3 of 3 runs.

Fixes: 08f566e8f83b ("veth: fix OOB txq access in veth_poll() with asymmetric queue counts")
Signed-off-by: Simon Schippers <simon.schippers@tu-dortmund.de>
Reviewed-by: Tianyi Gao <tianyi@cloudflare.com>
Tested-by: Tianyi Gao <tianyi@cloudflare.com>
Link: https://patch.msgid.link/20261113104648.225983-2-simon.schippers@tu-dortmund.de
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/veth.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 39acd0ac76c9f..417c0bae15188 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -983,7 +983,7 @@ static int veth_poll(struct napi_struct *napi, int budget)
 
 	/* NAPI functions as RCU section */
 	peer_dev = rcu_dereference_check(priv->peer, rcu_read_lock_bh_held());
-	peer_txq = (peer_dev && queue_idx < peer_dev->real_num_tx_queues) ?
+	peer_txq = (peer_dev && queue_idx < peer_dev->num_tx_queues) ?
 		   netdev_get_tx_queue(peer_dev, queue_idx) : NULL;
 
 	xdp_set_return_frame_no_direct();
-- 
2.53.0



