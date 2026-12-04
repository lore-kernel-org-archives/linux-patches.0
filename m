Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388072;
	b=GvpDvB8NCRPMmVP3ddbZi2PaZiBCar8fhNIdXxz53LsjKSv3n9aeuxG3Xe3PJH6wcSxp
	 Yj7BvqyKKisJn67qLbCrkIOXwSaoa5S7133cjIYgAdmCPgSuzyfGxrryKBIpULs49Bcjo
	 gHTKnRR7CI1h13WMqtbubO/YuFY5pzR3ZSroUvjFLX8bshCWV5cLZhKwDO260Loz7Wt6o
	 tcqzPtEyutEln15CpUW4sboLQzTF3W3JE3+41jmeIu903/HAq0CHhRBS0VaLibYMPCGuw
	 Jg6wAVxyVNEHggAcnBtTYuX8J28NZSJHYavjsuQO3UKN7l0quK0mMcWtg2T6r0u5Igg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388072;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t9qriOexZf2RrsRQWCIrggA6NG4vfNZ+Tguga0v0GJk=;
	b=kqNGhYg6EtRp/vTxWTndgkXLPlx4MPdAiLKxNYZZIp8o9yhKg6aBulTC1qwyobxt8I4m
	 grKCqGde0+cbxmaamLsPssYtZgbesrM9WtHlrnqVzIs9bJYqciahLbRDOBRKKT8TwXi6T
	 g5epL1nXYQdyBUeKdmIJXnE/51Jhgkl5c7NtwKvYQ5hZr3jsNgybXKv+HQR0juSj225ok
	 G+nCy0TnB1XD1AHqq13HEMJKf/XnSmLlJbIq/PYqarTthfazsXuvQTesWVZj/d82D4Gqi
	 V8/5F0R22NG4QjAxsHo41Rns2aXuxbGDCz6Lr88NgYT+HfSeDXhR9RVsODsAf9MV04w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="mR/5HZ7p";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1843606A32D;
	Fri,  4 Dec 2026 12:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mR/5HZ7p
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 825451F00939;
	Fri,  4 Dec 2026 12:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388071;
	bh=t9qriOexZf2RrsRQWCIrggA6NG4vfNZ+Tguga0v0GJk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mR/5HZ7p8g0kjXFAraxNcRF4tdC+UsYET4xUYe3KdzQ7EmWXkeukvPuicZCKpE/bR
	 oDzMVg381aFoLWiEIgvtu7uNf2oRQCJDQYbMFzMor+M4zjaGnUCbYvPQuIc48G+WD6
	 fluhYw424hlwK/XDVyAY9zFJ28S396VLRijImNSs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Anfernee Cao <anferneemelokc5@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 0473/1059] mmc: mmci: fix DMA channel leak when mmc_add_host() fails
Date: Fri,  4 Dec 2026 19:00:04 +0900
Message-ID: <20261204100656.507162292@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Anfernee Cao <anferneemelokc5@gmail.com>

commit 2d8927fadbf95e2d2dfa95bcc73882d6e19c2ce4 upstream.

mmci_probe() calls mmci_dma_setup(), which acquires the RX and TX DMA
channels via dma_request_chan(). These channels are not managed by
devres, and are released only by mmci_dma_release().

If the following mmc_add_host() fails, probe jumps to the clk_disable
label, which only disables the clock. As probe then fails,
mmci_remove() is never called, so both DMA channels are leaked.

Release them by adding a dedicated unwind label, reached only after
mmci_dma_setup().

This issue was found by manual code inspection.

Fixes: b38a20f29a49 ("mmc: mmci: fix return value check of mmc_add_host()")
Cc: stable@vger.kernel.org
Signed-off-by: Anfernee Cao <anferneemelokc5@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/mmci.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/mmc/host/mmci.c
+++ b/drivers/mmc/host/mmci.c
@@ -2259,11 +2259,13 @@ static int mmci_probe(struct amba_device
 
 	ret = mmc_add_host(mmc);
 	if (ret)
-		goto clk_disable;
+		goto dma_release;
 
 	pm_runtime_put(&dev->dev);
 	return 0;
 
+dma_release:
+	mmci_dma_release(host);
  clk_disable:
 	clk_disable_unprepare(host->clk);
  host_free:


