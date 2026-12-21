Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869269;
	b=TCsVpTQD0clgWVSNdVdI+Q8T4Trjk8boaUhZplnycNgRRAzz4oXbAhn5ZjJ0wckkYHkw
	 JwPtnqju4yyLC2K1jczSg0a4cnVimU3SKIsfmygbuB2mCuggk10ZR9j5AErwCOUSgbofD
	 zLFAKIWPDR8b4FSF4+qdO7cmS7qpAjTTDWu+8/fw4lfkJxbMTwM71gNxKzAjfE7o4gEGg
	 A7W20NJ3BZ/CS0DKqmy/cYNhQJDwS3IwD5RdglpFXslAcliujNXCjp5i2V4LwjVxlLkGR
	 7rSyQ0Drfw8yWaML1bPsUYt++CUtESmYEIQLd5OC4lmXQzCsz7rYa2swUjXa8cDJ+6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=+obrM6pU1phvJQyoeEpZheFJUp0RV1Os9XeYJOhiZ7Q=;
	b=d/Kb6GgwASLWN3pz43ecZtLxxe407/NvBNO8imJRxPsKsGQikGOHQFSjnDX5fZd0F3lX
	 WVDR0kykenYGCLZ2FDD2T9JRm9+dpYt5bCcbl6YajrisUTAKOvflAWazbJv12+SU064JA
	 HAboZXA4r3rkXtDblVxdcCmMIAWv1lFaQX0z+H8/Agi5ptZ8iVOCQHmolEk5wxFZ5yS+o
	 vTiqjOwNjIQrJd/bWtmEaFyhyyvQzr4sUiTpDpNKvaCWJ2ZpyG3ikMYnjqBMd+VIpBLYo
	 3B2vDWA6RQo/gG9fQDoULMuGEBb+gY1nzEKvbDKPPUHcI9doqpmKddBpY7ASteBDtpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jXFK+o8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B19FF606A31A;
	Mon, 21 Dec 2026 16:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jXFK+o8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E08F1F000D9;
	Mon, 21 Dec 2026 16:07:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869269;
	bh=+obrM6pU1phvJQyoeEpZheFJUp0RV1Os9XeYJOhiZ7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jXFK+o8OXRePWFfMI/WB9tCcLLctt2oc5Ia4mxNOGSJXuE2EJgwEpzLnbdb7StJbE
	 s0xflqwRlnC8MiOC9H908NmSZ86Ye5XMvrhCOb+Dm71GZ3YImMXtrHp9w0mKfSc7Br
	 yxeP/DpNjkFvkr3rI2jneW5bcg72MlUVV5d3Z6Lo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Chan <michael.chan@broadcom.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 330/359] bnxt_en: Restart queues without unused AGG rings
Date: Mon, 21 Dec 2026 16:53:50 +0100
Message-ID: <20261221155113.695955713@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 767c11070e5ef..d475857a22b40 100644
--- a/drivers/net/ethernet/broadcom/bnxt/bnxt.c
+++ b/drivers/net/ethernet/broadcom/bnxt/bnxt.c
@@ -16755,9 +16755,11 @@ static int bnxt_queue_start(struct net_device *dev,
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



