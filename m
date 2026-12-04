Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381904;
	b=kcJI5CCK98W/EDHTpC/SyB0LIgyuTBC2/YVHvSeAJ8jT8SHE59Ta4079aeuUXipnTpzH
	 PIO0i2BNLl0XmAwpZZYypEVb1w96kIPCmwLq4Waxrx3hxElt1XiaQBsUzOm1+2bt0STI7
	 5gMmtJJxfjY1+ybRNE9M78UBT5O6P6bFwZgcOF+V2g/FrTNUTa8y3wGToWLUKxwOkbSF6
	 jkuZC1tafbv85PefPClB5ybEsG0ggr0X0Ihpv21kl4JfL4VvpMhZn8Hgt+HFUdIfomftv
	 I5B9KTlku9uUteGnmEff0Ri33DByoPc6GoNq0LlQJ5dcLjMmbhFzj2nIwGDNRAsrTIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UTchK8Mmr79aOcsChWGJ43AdIyKUm/4iapLiLt/0d6A=;
	b=ucmgBrqpX3DYTlgytv4xE5y9sZpBDYS4vnrhHHGLVBkkS4v3pL/xDlg4cJ8CmcuEyKqD
	 GzGpSaP8tTdd4l9KdVWS5M9GEkD30ksUOQT+wx/wCYNLW6mbzkiXvANdD0ytGJqfbbIcy
	 cKYunMgbPe1MowxGiuOqStI9/N3O8Yn8I8p8n8H0x5E2WON8+rsNXRk1oiCZy6kTeCP//
	 xI7pHV9x0uXqwPyVOvUuvS7Sh31U58fpZNO1sxFbbHdA+NUPhIXQJt5fr501/qhM+pdoI
	 Ys25ZHZ1QnEqmW73NdOhGjKgr4TKfEjuLYvoQP4iQkHQmR1V3Luayxwwf0dg5wu8Nyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p3chCBDt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6341F606A322;
	Fri,  4 Dec 2026 10:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p3chCBDt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 951191F000C2;
	Fri,  4 Dec 2026 10:58:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381904;
	bh=UTchK8Mmr79aOcsChWGJ43AdIyKUm/4iapLiLt/0d6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p3chCBDt1l2JVuYTGVQzyN56iu3coadYTeS/rSNSyOdF9yriaBvW/lFxB+dTkhcBD
	 eAZ7VVFyHV+/hxtqpwDQDs6MPsz2leYR6+Y6haNy8nLqThEipN9tamEO83DcaIa/fE
	 L1XnElpRFIqNmvqj9LSGl6Zm7mcQmg5Mlbae++F8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Dimitri Daskalakis <daskald@meta.com>,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 222/703] eth: fbnic: skip disabled Tx rings when setting the queue NAPI
Date: Fri,  4 Dec 2026 19:02:01 +0900
Message-ID: <20261204100633.737813103@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Dimitri Daskalakis <daskald@meta.com>

[ Upstream commit 561175f45a23527d2853e2b745d40bf963e87dce ]

When Rx and Tx channels are not combined, each Rx vector gets a Tx
triad whose sub0 is disabled with a q_idx of 0. fbnic_set_netif_napi()
and fbnic_reset_netif_napi() don't skip it, so every Rx vector
associates Tx queue 0 with its own NAPI, and the netlink queue info
reports the wrong NAPI for Tx queue 0.

This bug was found by AI and verified on HW.

Reproduced with "ethtool -L eth0 combined 0 rx 34 tx 34", and reading
the NAPI IDs with "ynl --family netdev --dump queue-get":

  before: tx 0 napi-id 580, tx 1 napi-id 514, rx 33 napi-id 580
                       ^^^ rx 33's NAPI, not vector 0's
  after:  tx 0 napi-id 513, tx 1 napi-id 514, rx 33 napi-id 580

Fixes: cf4facfb132a ("eth: fbnic: Add support for XDP queues")
Signed-off-by: Dimitri Daskalakis <daskald@meta.com>
Reviewed-by: Björn Töpel <bjorn@kernel.org>
Link: https://patch.msgid.link/20261117215416.1901246-3-dimitri.daskalakis1@gmail.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/meta/fbnic/fbnic_txrx.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
index 623b2795af3af..b7e8e33d3b9bd 100644
--- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
+++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.c
@@ -2141,6 +2141,9 @@ static void fbnic_set_netif_napi(struct fbnic_napi_vector *nv)
 	for (i = 0; i < nv->txt_count; i++) {
 		struct fbnic_q_triad *qt = &nv->qt[i];
 
+		if (qt->sub0.flags & FBNIC_RING_F_DISABLED)
+			continue;
+
 		netif_queue_set_napi(nv->napi.dev, qt->sub0.q_idx,
 				     NETDEV_QUEUE_TYPE_TX, &nv->napi);
 	}
@@ -2162,6 +2165,9 @@ static void fbnic_reset_netif_napi(struct fbnic_napi_vector *nv)
 	for (i = 0; i < nv->txt_count; i++) {
 		struct fbnic_q_triad *qt = &nv->qt[i];
 
+		if (qt->sub0.flags & FBNIC_RING_F_DISABLED)
+			continue;
+
 		netif_queue_set_napi(nv->napi.dev, qt->sub0.q_idx,
 				     NETDEV_QUEUE_TYPE_TX, NULL);
 	}
-- 
2.53.0



