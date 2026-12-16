Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441180;
	b=kn/V3vaaEhFCVS9GnHcrLaJuaZYiDGQ1SY+5swR2+fj54Su+q6dkBdc2GmFTHTQ6uWih
	 HzXoYhRpnFOiVZTq7ZcRPrqXxZIFA4P0xZVEXkNMn5wGHW0VtakytSikQIUdR4A2gEJFG
	 5wySnj7Hi3vpMqZdwZT/TmHdw48pVPigNa6KRnR4a/tnrX1KhxESVosCkXJMW30IMwMZ3
	 Guyj7lfZOLMK7q+5Rpb26UvAokM1qapGgBI4FsXCNodIUdf1l2VFMqGsfvFDCvu6QSbKB
	 /2HAbceaYHNvgGe64Ncv+Qgy9yqtn3W3iFUEvlrwUHDGf4ntr8U0XB0pmU8OA82vbDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441180;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BNHcI0bXFgaxR//FP7oECmvqlk+uDgyV/zJwIWTv2EU=;
	b=jrm9T2Bae3ptI2Bg2F09OPAtfn7MR4HyIajIiiHU5h/BmEgtXBjERhp7M7+hOOL0PZKP
	 A2NkJYcZJUYWqvy6WmEJvQ/qVZFIwKfBv235SMc67XOcpsDdDbSk6l88tvJzHkvZt3h50
	 +DxrD70VWSZ0cfCLZfbAFQ5mu4DtM39Qq6hpE58GFJPLUibF4ARtl/vmh5cJht6oIhygl
	 buLgDuY72GarYv+Gjsu976QCwMN41bWaknq8YbZPq/eNa/eztDdbE6Xb/jb7tGW/Ta50f
	 OYg9MmAk6AfHzsx/BEOYNEGfbpXpLT5/wVANjb1AcafmErKw+gDAc+iEHAHoI0DbEzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="SBCU/7Gj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37DBF606A332;
	Wed, 16 Dec 2026 17:12:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SBCU/7Gj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 504CB1F01566;
	Wed, 16 Dec 2026 17:12:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441179;
	bh=BNHcI0bXFgaxR//FP7oECmvqlk+uDgyV/zJwIWTv2EU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SBCU/7GjgzwgIgg4mDkqpyJMMtq5SKGDyHd71OBLssQ6ZjqR86IovHZ9a7M9uI+uN
	 /U5m83tgCXW4OvQH6cHPpX8ddP4sRDIsxQpM0h0YDNCtKPqmWOMHi2nGA6C8kitPhQ
	 bRLEINlxUr20EiOEVVB5dU6TsaDoOpwJ/VY8cT+o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Simon Schippers <simon.schippers@tu-dortmund.de>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 305/747] veth: wake a stopped peer txq beyond real_num_tx_queues
Date: Wed, 16 Dec 2026 15:46:15 +0100
Message-ID: <20261216145314.167725046@linuxfoundation.org>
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
index 6f8de3e775033..a5bc4cfc02080 100644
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



