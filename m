Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869282;
	b=qQRJx7NucEFmdwR+w0HsPkP7Ad3t8YxmyQsSsPMJGNNKqGiVPl2E8ylzAbaN59/XqXER
	 GUgB6czT1xksaHVnFk8oAh3ybxb5NMRcl1N8R45SSLyOjjXVoYpZUmtwJPtvRmxDBd/Ub
	 mcKYUXSkE0je0CYtZs800R15lIjhokWlHKDlBjcKBAK0CA3ZTZktp4ZCI1bWLwqh8QOh8
	 ngDRd1DkLi99qEJycOq5XzKN0SYK497hoarhtfcq1E1lirVG58smYU7ofZNRrE3b1r0Qs
	 dmRsYFRQZ5jM1plZl5Va9EeXUN/s1dIV+JLy9IAtfCDcTdMiSEQuzvz7242Jg09EgOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869282;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nPQMCz85UR/4vhcRbjXo1IjjMGNXTmpV5SffvXl1JQ8=;
	b=qVOmauR0Vl3LUf2k9o1gMei6Pqq6o+/j6nLwyHUHhuYiWHBD0wH9l5lM/suc/1TmwFos
	 BINu60jYtYLX7lTSXNZgvYZ8tphs07tb+xiuEhmIHekGbP9iX89u4vxlTZGZK8fRiLgV0
	 ZmiPngSjLC1qaOUNzJKCM3f24gMhrAxtJ2vxq11WAV7xFA+BiqqKoio9vs+sBdtZ9MmNC
	 EktDYNqW2aaiLQon2W2DP4aa2MPj09qadTC6r1ys6TCfkmLsUUXd5vy8/RHritoASNzbG
	 TmxBeeerfCBITFBlDrbrCioPedXlRmepLGanrhl2f0FOXFkDFtrApocFo3+csPlhQKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lLjRkHsc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D32B606A31A;
	Mon, 21 Dec 2026 16:08:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lLjRkHsc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE5911F000D9;
	Mon, 21 Dec 2026 16:08:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869282;
	bh=nPQMCz85UR/4vhcRbjXo1IjjMGNXTmpV5SffvXl1JQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lLjRkHscjjdViXk0ONr07WjhEORIswWCmttBzlXKUJt64Au20qE7dp1BIzzlA5rIc
	 j2ympQWrHsKcIdN2RpD75uE7u8IV3Ni2i+s5SQVv/PncPM3A/W1nyZm3fnl5HJNYWj
	 OX7cqGjqnuH8a0taA9jAS24pHj1UBb8z+KcZwbCM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Tianyi Gao <tianyi@cloudflare.com>,
	Simon Horman <horms@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 334/359] veth: wait for in-flight XDP before unregistering rxq with GRO on
Date: Mon, 21 Dec 2026 16:53:54 +0100
Message-ID: <20261221155113.783877444@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index e28158001183d..279fb2889b859 100644
--- a/drivers/net/veth.c
+++ b/drivers/net/veth.c
@@ -1232,6 +1232,8 @@ static void veth_disable_xdp(struct net_device *dev)
 
 	if (!netif_running(dev) || !veth_gro_requested(dev))
 		veth_napi_del(dev);
+	else
+		synchronize_net();
 
 	veth_disable_xdp_range(dev, 0, dev->real_num_rx_queues, false);
 }
-- 
2.53.0



