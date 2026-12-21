Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870057;
	b=Dbg3g+Gvedwt145t8R9b9THoOqTQRLZo6/urdaV801HF8sI0atzEx4MCDx4l7zhqM+NU
	 91LV1N8aH5D3R2HxGd1ozDmLmBACCxofi7C/10d1lvYXFGARFTIKXjeTzNQzgyKmJ7c9i
	 cALnjT6yf5W1MKYmCrDaEuqgYumoFUAaJSVfSRO7pyNjHx8zVDIFIv8pGi51aQbIhlX/a
	 3nVfZOhb/Yml0pFa4dBIvqDLH0LfnkMAsfsBeIY4YCFmiJrRoqGCvTR/Xzd5towuWQDTB
	 hMkAgs4zyRqLbb6XUKkJ1C//QaahMkw17hmRZm2gJNeUdSxlbZSxYAaUkiNzCSd154Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870057;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=4G+7hmQB67fiHZmMvY6nZBzK9D5UEjTQLjbJLDBDwng=;
	b=JwrPZoHFOP5vCiWIV1neUag3U6yUYFESCnmZOLIFbwWoxIZzfl0BTir07aeyy3upF8NS
	 VRz6/g/Ws9J1e8u74JhgX2OjlnLly53nbC7ZD3avxiF6LejaIvEkoBvtgQSzXRs6285OK
	 maWTlPEr8uD6Ab3DLEG+kUB02YHWmePzKDH/oWOrvmr4WrmFYmhO/rCeGYGgB8O1Goqcn
	 5eqD4CRd6nLWZCh5vvlUelDf5N11Q9QwU7eNOLTur/sqN5doUszQCOQTdtTXwem++iymA
	 cvA7yuiriDE85f5uExfDASpZHLi9QRPpnKznzc7naWPkNA0JsaYkQem1MNQhicf1LKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GOjLRQDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDF6606A333;
	Mon, 21 Dec 2026 16:20:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GOjLRQDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CEEA21F000D9;
	Mon, 21 Dec 2026 16:20:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870057;
	bh=4G+7hmQB67fiHZmMvY6nZBzK9D5UEjTQLjbJLDBDwng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GOjLRQDPqQLlm5IZOp+zf9RWOV4FJBeM4yMML4rKE56aqu/FVETBFx5yQ9ZNrQV4k
	 Pv1rAadhLks4ZKrdENI+k35+BQeQKx+OXZ3OFGiBhijMpBc8V2CbozRxdErpz13GaN
	 m48xSo6XQ4ZQFqomzoaSe3pK4iUklUtvCdWLf4pg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Chan <michael.chan@broadcom.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 285/336] bnxt_en: Restart queues without unused AGG rings
Date: Mon, 21 Dec 2026 16:53:46 +0100
Message-ID: <20261221155110.002876572@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Björn Töpel <bjorn@kernel.org>

[ Upstream commit 8495ec1e29dd8588ba17a74bc37b1b683b1005f3 ]

bnxt_queue_start() allocates an aggregation ring in firmware whether
or not the device uses them. It does not at a 1500 byte MTU with
hardware GRO, LRO and header split off, nor with XDP in page mode up
to a 3.5K MTU. Such a ring was never reserved and has no ring memory,
so the request carries a stale DMA address and length. Firmware
accepts it, but after enough of them fails the next ring reservation:

  bnxt_en 0000:01:00.0 eth0: hwrm req_type 0x17 seq id 0xfbd3 error 0xf
  bnxt_en 0000:01:00.0 eth0: ring reservation/IRQ init failure rc: -5
  bnxt_en 0000:01:00.0 eth0: nic open fail (rc: fffffffb)

The device stays closed until it is reset. bnxt_tph_update() restarts
an RX queue when its IRQ moves to a CPU with another steering tag.

Allocate the aggregation ring on queue start only if the device uses
aggregation rings, as bnxt_hwrm_ring_alloc() does on open.
bnxt_queue_stop() already frees only rings that were allocated.

On a BCM57504, 75 RX queue restarts through that path, from a
test-only debugfs hook, made the next XDP attach fail as above. With
this patch, 300 restarts and 12 XDP attach and detach rounds passed.

Fixes: 2d694c27d32e ("bnxt_en: implement netdev_queue_mgmt_ops")
Reviewed-by: Michael Chan <michael.chan@broadcom.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261214133447.3099126-3-bjorn@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/broadcom/bnxt/bnxt.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/net/ethernet/broadcom/bnxt/bnxt.c b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
index 38f8bf3fbae44..84270bd839a77 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -16494,9 +16494,11 @@ static int bnxt_queue_start(struct net_device *dev,
 				    rc);
 	}
 
-	rc = bnxt_hwrm_rx_agg_ring_alloc(bp, rxr);
-	if (rc)
-		goto err_reset;
+	if (bp->flags & BNXT_FLAG_AGG_RINGS) {
+		rc = bnxt_hwrm_rx_agg_ring_alloc(bp, rxr);
+		if (rc)
+			goto err_reset;
+	}
 
 	bnxt_db_write(bp, &rxr->rx_db, rxr->rx_prod);
 	if (bp->flags & BNXT_FLAG_AGG_RINGS)
-- 
2.53.0



