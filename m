Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386905;
	b=AcXkekIpL5aour13rO8ydjA1dE3jJ8EU48KhS5Py4PNwsCqvQDaF1+lWJph4Hf5M8xdh
	 vrAIJno7qWGYSKkPq12hIFyny47PZQ2bsOS8+waIS6G+8Z+1Q9demIgYiBibgaFBYlYh9
	 U49tc+AKVsJNrPA6l3viQyuKdd/TNSidAuBC9zz8G69sM07H1GdUF/xsgJubGeyHQbC4e
	 FPkwcwnn40oE28OUktMMiGApGkXcXwHzBdzS6EAW+elh/lPNXen6zSkUNJlmyIrnvHZ2b
	 i1EgB2NS5n6LoJMyh4AUhMCbBWsp/QAg0NdMGU9k0vgaZmwxC76RwNAIBDmD/h/RRqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386905;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vxdKNagtfzAKg7ILia5SPk+NW46O0wlzEWRP6UvHBiU=;
	b=X7OHSEdTaBfj4K8Hc8QSXz6gy6FY55rV2Ms/ysyTU3Yl8RgsA1Jqo4ntxO7m4kO4jIRQ
	 k3e7O5f0LdZ2cTdHe/2c/sF8JkagXQKfFtpy/AufFuQewqlK2uhCuUY1/UxvBmbNNL1BR
	 TXy+pCpEdHD3OJ+vA/AdQcgRyxY9VvLakZdmuBCaXov1A5qAuPQ0cPYk2Ybbt0Hpv7cUZ
	 LtPu5F2B3OWcz9sKooVW1IddxcTns5BNH7AQWDORQbja8EvRnNf+/qMVpQyBtLUVg8hG1
	 P7lklaoe/tkRSyQoBNE1TmO+1eCHVwTrg15WHntbeFpKyuCQvZm+7SMetxD9X+pjF5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dh0fdh+T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6660D606A322;
	Fri,  4 Dec 2026 12:21:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dh0fdh+T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EA2A1F000CE;
	Fri,  4 Dec 2026 12:21:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386905;
	bh=vxdKNagtfzAKg7ILia5SPk+NW46O0wlzEWRP6UvHBiU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dh0fdh+TwmDWmllht5wH7wgjbKit/jnvQEAiyQSXaVK9DI68DJIz7jIu//o8oX7K7
	 sdwL9s3+o6AIW4mTGh64fyFAdNk2GNkGjG08jQ5v/02LzQ2mvfaoIDHHIne4qpl+02
	 wG6lfuXw4OLk3YOGYJDKsFAzDGaCW9bw5XfCs/UQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Shao Mingyin <shao.mingyin@zte.com.cn>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.6 1111/1167] nvme-tcp: require the R2T offset to match the data sent
Date: Fri,  4 Dec 2026 19:08:58 +0900
Message-ID: <20261204100731.125499687@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Shao Mingyin <shao.mingyin@zte.com.cn>

commit 347d50d92e25d4b9c50c5f5c1d8b727b9c88d12c upstream.

nvme_tcp_handle_r2t() rejects offsets below data_sent but accepts
larger offsets.  The send iterator still points at data_sent, so the
next H2CData PDU carries bytes from that position while advertising the
larger offset.  A target that accepts the PDU can place the data at the
wrong position; the Linux target rejects it and fails the connection.

Require the R2T offset to equal data_sent, rejecting the invalid request
before transmitting data with a mismatched offset.

Fixes: 3f2304f8c6d6 ("nvme-tcp: add NVMe over TCP host driver")
Cc: stable@vger.kernel.org
Reviewed-by: Christoph Hellwig <hch@lst.de>
Signed-off-by: Shao Mingyin <shao.mingyin@zte.com.cn>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/tcp.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/nvme/host/tcp.c
+++ b/drivers/nvme/host/tcp.c
@@ -752,7 +752,7 @@ static int nvme_tcp_handle_r2t(struct nv
 		return -EPROTO;
 	}
 
-	if (unlikely(r2t_offset < req->data_sent)) {
+	if (unlikely(r2t_offset != req->data_sent)) {
 		dev_err(queue->ctrl->ctrl.device,
 			"req %d unexpected r2t offset %u (expected %zu)\n",
 			rq->tag, r2t_offset, req->data_sent);


