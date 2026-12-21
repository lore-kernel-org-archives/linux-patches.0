Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870070;
	b=vlMKqhvaVTXkZ6CBoePSP41OvHtMajjQyC8RyiABSijJkCDmpump20DU1jhGlBLBJ+AT
	 J49cV+IXZoqBii10QYWxugKq0EKTXyPRNF/wNHb4+db1Nd/9yXxuY7ShMhbmFILZs7aIJ
	 ZivjfmY1Z8fgvMm0y+eRnmIZtLI03KJbwROJob4TLX6D/rRjINrH4SsjNw1sV/DqT4MHh
	 YUA/ozh8rPcUWfPH2g9LpCxVO4rUJN0a2cFPfrzTdh1T//ZZ6iJBcyxW7reehcncqLKa2
	 Pv9kJrkgz2NY/zSf7ifXAZvfv39WJtLgHgbcD0YHebK2p86gqqirS+Ln11PdU9K3oHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870070;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zHxcB0azUGfaN73KwlyzK4l1xhTvb3a0Hf0u8n+SEpw=;
	b=NzW8Ts9FHryLBjwL4G3NLm1x1rpzkkzJT0yPD7O51mZ7Hk8jVobeY614E8xeOTJOpC6B
	 khiM4gaSXiT7jq2szJbVXddP3wxav3/7SgZFgv5e3Y+iexcPnKTR97t2JYvsddL/QTFQI
	 dpTiES88KEXMm2HubbAxyDiNLIGjOgtBDO9Ywhr+vV7qYAv0E5G4g9Qhh95B2tOTvC3gw
	 VP/sUjqb1C8WIMby0FDcCoyfj84oVTO+ma5Nx68LzwIY+CpB6JwFrINLK9k28OXq63+S+
	 Pu8Qhfduk9fTi31YOazuAxiJzdfX/TOB0kCk+9WwbFaDQ53v3JtQKEIHS/g2A3k6lZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rgLHtN4o;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A36606A31A;
	Mon, 21 Dec 2026 16:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rgLHtN4o
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67B2A1F000DB;
	Mon, 21 Dec 2026 16:21:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870069;
	bh=zHxcB0azUGfaN73KwlyzK4l1xhTvb3a0Hf0u8n+SEpw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rgLHtN4otMoju72p0ItNZaxanovE+tAjJEfvhyHAWhkxxTPOfPtuD77TKfoNbjYI+
	 ENTAOggrVGQCMmc7w8GWevBN9rhfrRRmY7Re9Pz6KoYZpvDw/rXqCzZUl5Puy6Z8rr
	 gwt2sfSKTh/YgncwjkSzj7wlLQYGzmP3gmnEA+i4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 289/336] veth: wait for in-flight XDP before unregistering rxq with GRO on
Date: Mon, 21 Dec 2026 16:53:50 +0100
Message-ID: <20261221155110.095661130@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tianyi Gao <tianyi@cloudflare.com>

[ Upstream commit 41c6ccdec670217047a390d35c2c86289a7cb470 ]

veth_disable_xdp() clears rq->xdp_prog and then calls
xdp_rxq_info_unreg(), which sets rxq->dev to NULL. RCU requires a grace
period between the two steps. A NAPI poll may have loaded the old
program before it was cleared, and the program still uses rxq->dev. With
GRO off or the device down, veth_napi_del() calls synchronize_net() in
between.

But when GRO is on and the device is up, veth_disable_xdp() skips
veth_napi_del(), so nothing waits for a grace period. Then a program
that reads ctx->ingress_ifindex, or calls a helper that uses rxq->dev
such as bpf_fib_lookup(), dereferences a NULL pointer.

Call synchronize_net() in that case too.

Fixes: d3256efd8e8b ("veth: allow enabling NAPI even without XDP")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/all/sashiko-outbox-206173@kernel.org/
Link: https://lore.kernel.org/all/20260917185814.0f944e78@kernel.org/
Signed-off-by: Tianyi Gao <tianyi@cloudflare.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Link: https://patch.msgid.link/20261210185239.38424-1-tianyi@cloudflare.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/veth.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/veth.c b/drivers/net/veth.c
index 5da631449dbde..9bb89936663a4 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1231,6 +1231,8 @@ static void veth_disable_xdp(struct net_device *dev)
 
 	if (!netif_running(dev) || !veth_gro_requested(dev))
 		veth_napi_del(dev);
+	else
+		synchronize_net();
 
 	veth_disable_xdp_range(dev, 0, dev->real_num_rx_queues, false);
 }
-- 
2.53.0



