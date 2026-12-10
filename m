Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914689;
	b=fttqIkEvlZADd9LZ5LD5Ii2O77AFjS/8UBsgkF3X5igPL2Fnbthr0paG5tTnhAMxTBsU
	 8+bdw45BGFGSAq2LF3PNHt4FTFlcuAMe7/BaxE3+rzAMRZGnssd+jSxppMxUgEABoq+IC
	 6QuG4utrSm/JIISWIqOXJx57T4sXMYq4LrqyU43UO1FXJsX1bkC54XuVcv5ZxSxNm3WcN
	 zjmJJOFjxTFoXMtNFM3JW0nS6KHGnrBwEU2hffeYzI48l0E126l1En/bholrGFod272yE
	 G2MKBgsliLFwkrIlWYDKVlQEGf3o4DF77OfvYsIYeioUL0zmBGeau4hrLI8nQ5Yntag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914689;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WlovtA/BpQLEMpkOvCdf6lVREpkHlgWHgHg0kY1tuzo=;
	b=J0/WsmskSUgkyUXqOrRhc2RWqrMHI3pJ0HmkM2GtaQQkNMXIM+ZkfFfoTUvzrs/BZQkQ
	 SUdw4nHQY447BSkxeklHIIG9sSaCq9s8eeZYj5N1eYvPH4u19wD2U06PzHdDFY6/iU5Vi
	 ZwCzkGLDJzrbquYsbUaXaAZCsm99xy9itvbqu/xS9tHjkQ0+e7lmuh2n1UFIsQmaRpR6o
	 E8oklGqY/K9m8mXIqBQsqGOkDHYTe21Rfu/9Axf4hyhWa+IDCQENCwwMtd1qC1Nr/UihN
	 dmpkIUCbPOFRjqqF+aMrq9FG2/eiCWtIZoXu7xjBNWzd2WvYIvUIz/LAtJmUc07KhMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ONPJK7Gu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFC43606A325;
	Thu, 10 Dec 2026 14:58:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ONPJK7Gu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 142AD1F00A04;
	Thu, 10 Dec 2026 14:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914688;
	bh=WlovtA/BpQLEMpkOvCdf6lVREpkHlgWHgHg0kY1tuzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ONPJK7GucMvXhZoGvCQf336o/SwyOnDSQ9RVwBy1zuzyjBYsjk2SMdgX99/AYAKY6
	 ZfuQu9QurJKEfN+14QifXPFUpwlska5pwOp/E4E+umIWgtEnHj7CB2cY4S3MidlyC5
	 WNzlB/ub6394B3zXzkmX6AB2G4bzZR3RtJjLyehY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Furong Xu <0x1207@gmail.com>,
	Andrew Lunn <andrew@lunn.ch>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 358/592] net: stmmac: Unexport stmmac_rx_offset() from stmmac.h
Date: Thu, 10 Dec 2026 14:37:09 +0100
Message-ID: <20261210134041.446518324@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Furong Xu <0x1207@gmail.com>

[ Upstream commit e62de01008bd6581788aa155ada043cba0261332 ]

stmmac_rx_offset() is referenced in stmmac_main.c only,
let's move it to stmmac_main.c.

Drop the inline keyword by the way, it is better to let the compiler
to decide.

Compile tested only.
No functional change intended.

Signed-off-by: Furong Xu <0x1207@gmail.com>
Reviewed-by: Andrew Lunn <andrew@lunn.ch>
Link: https://patch.msgid.link/20250107075448.4039925-1-0x1207@gmail.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Stable-dep-of: 6d9b7c85af57 ("net: stmmac: set XDP metadata length on the page_pool RX path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/stmicro/stmmac/stmmac.h      | 8 --------
 drivers/net/ethernet/stmicro/stmmac/stmmac_main.c | 8 ++++++++
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac.h b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
index e5e5d8b1f1d87..0827cf1256786 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac.h
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac.h
@@ -429,14 +429,6 @@ static inline bool stmmac_xdp_is_enabled(struct stmmac_priv *priv)
 	return !!priv->xdp_prog;
 }
 
-static inline unsigned int stmmac_rx_offset(struct stmmac_priv *priv)
-{
-	if (stmmac_xdp_is_enabled(priv))
-		return XDP_PACKET_HEADROOM;
-
-	return 0;
-}
-
 void stmmac_disable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_enable_rx_queue(struct stmmac_priv *priv, u32 queue);
 void stmmac_disable_tx_queue(struct stmmac_priv *priv, u32 queue);
diff --git a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
index 740d67aac0c05..b7bd3bd6c4573 100644
--- a/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
+++ b/drivers/net/ethernet/stmicro/stmmac/stmmac_main.c
@@ -1324,6 +1324,14 @@ static void stmmac_display_rings(struct stmmac_priv *priv,
 	stmmac_display_tx_rings(priv, dma_conf);
 }
 
+static unsigned int stmmac_rx_offset(struct stmmac_priv *priv)
+{
+	if (stmmac_xdp_is_enabled(priv))
+		return XDP_PACKET_HEADROOM;
+
+	return 0;
+}
+
 static int stmmac_set_bfsize(int mtu, int bufsize)
 {
 	int ret = bufsize;
-- 
2.53.0



