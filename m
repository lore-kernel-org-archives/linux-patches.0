Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438388;
	b=ZjQX1g/yLM7e2EY589QiZIKCbr9U088I54zmG0caUAbU+NepnbPKJYAEbdDbcOT7RfKm
	 weR1CkDszM505lSJBLwBvrEVwmaBxZ8N63Dh13MxiQAae4yYIFU7I3j9wtIlxyCyX5Cfe
	 IABzXgTCQZUD68eK2RSW/4a3rUqkMWKDks1h69PU5U4lw7wJZ0qHEscS4BoZWt8+1LfpN
	 7FIKrXxNQEKg8gi34jsR7kdNYMnqzX4SMd48lK77YcBDmXg8245ROBKw3gD+Vcjk5XtTl
	 LNAlp+Ph/katgDsXXH9gQEBKVasnH1oZjbq376/Aj6yMub5/tXMLnkyPwjGaQ/n/3WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438388;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3dLqArrWvmWfSBuaUmrOpH55pqX1AEHs5koTLrHyLNQ=;
	b=5PF5rCQ0NWALXg8RwqVPDgPeKlMHFuWNqeAszsLjXSjo64D7ZWjUC9Jvd6CLiJb8YPL3
	 RB5ORChljLRGXiDceX7rLD5eE7Fm//LftdSteKXfz4NvDr4MLW3rPA5Xd0TmoOuwgfY03
	 SInooJ/ozXf2GiLqC/R8Iivdc4jHspH+HLY/wIAqHPV/G5mLUHB2Po3kccyI/WRwGtVZs
	 A62y71ntkt/6oDX5KXca3UrezPvDNOl/V98e1hwlu7UjfEwJdMDW0NF7fkchazOieabV4
	 wXc1i6Icv06u2nG1sUV2gobYPH9GdCsffEfa+rAD3eY+O2/ZEOiSSJ1ab65CLKKPG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JCo9yTF3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93E1A606A31D;
	Wed, 16 Dec 2026 16:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JCo9yTF3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7BD61F01569;
	Wed, 16 Dec 2026 16:26:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438388;
	bh=3dLqArrWvmWfSBuaUmrOpH55pqX1AEHs5koTLrHyLNQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JCo9yTF3ZXr0+R8aC9yXotXq0hrMtG162HW7rJploZWRmYWVAc9nsHsQIZBzjJamE
	 qO8QBCESEWpMcHqiw3P3kr+KSmUSuxTMTKpIaFJY+dJhSCl6r+SRKKkUm5Q4HW8iwV
	 reC8xTKcYg04yrFtNIoH20pWK20Ybw2LRfBB0jmA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhang Hewei <memoriaru@foxmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 308/986] net: lan969x: fix RX ring stall on frames from inactive ports
Date: Wed, 16 Dec 2026 15:42:47 +0100
Message-ID: <20261216145336.735861374@linuxfoundation.org>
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

From: Daniel Machon <daniel.machon@microchip.com>

[ Upstream commit 1a47bc214d00fbfaeb9a963a8aac2e4e58d36e71 ]

If the source port of a received frame does not map to an active port,
or build_skb() fails, lan969x_fdma_rx_get_frame() returns the page to
the page_pool and returns NULL, and the NAPI poll loop breaks without
advancing past the DB. The DB keeps its DONE bit, so every following
poll returns the same page to the page_pool again, and RX stops on all
ports.

Drop the frame and advance past the DB like for any other frame, and
replace the WARN_ON() with a ratelimited error, as the source port comes
from the hardware.

Confirmed on lan969x (EV23X71A) with a kernel modified to give received
frames an out-of-range source port, which stopped RX on all ports. The
fix was tested the same way: only the bad frames are dropped.

Fixes: d84ad2c0d80c ("net: lan969x: add FDMA implementation")
Reported-by: Zhang Hewei <memoriaru@foxmail.com>
Closes: https://lore.kernel.org/netdev/tencent_ACC296C1F221C304053BD0F1F4B0D2C2BA06@qq.com/
Signed-off-by: Daniel Machon <daniel.machon@microchip.com>
Link: https://patch.msgid.link/20261116-sparx5-rx-inactive-port-v1-2-343d8bab58bb@microchip.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../ethernet/microchip/sparx5/lan969x/lan969x_fdma.c  | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c b/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
index f8edc077bdd40..d2f03678b2f6d 100644
--- a/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
+++ b/drivers/net/ethernet/microchip/sparx5/lan969x/lan969x_fdma.c
@@ -113,8 +113,11 @@ static struct sk_buff *lan969x_fdma_rx_get_frame(struct sparx5 *sparx5,
 	sparx5_ifh_parse(sparx5, page_address(page), &fi);
 	port = fi.src_port < consts->n_ports ? sparx5->ports[fi.src_port] :
 					       NULL;
-	if (WARN_ON(!port))
+	if (!port) {
+		dev_err_ratelimited(sparx5->dev, "Data on inactive port %d\n",
+				    fi.src_port);
 		goto free_page;
+	}
 
 	skb = build_skb(page_address(page), fdma->db_size);
 	if (unlikely(!skb))
@@ -260,10 +263,8 @@ int lan969x_fdma_napi_poll(struct napi_struct *napi, int weight)
 			break;
 
 		skb = lan969x_fdma_rx_get_frame(sparx5, rx);
-		if (!skb)
-			break;
-
-		napi_gro_receive(&rx->napi, skb);
+		if (skb)
+			napi_gro_receive(&rx->napi, skb);
 
 		fdma_db_advance(fdma);
 		counter++;
-- 
2.53.0



