Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910787;
	b=3gM4CY2gh4mIz4yFxlfxVkdcNDa5o11ZEwNEPAMwNKjM5xLpzBnm2EKY3yyaIks9DOYg
	 U1m7AhnUO+InPOLChToAs0NxrPCBfnC2wSLB2B4b/rvdxUjwmDxtE7FFBRh9fcCMlfM5f
	 Vdh35T7ZU+Jqq7fv/tY22wbMEpRCvZHstGZjCwj5/AqsFnFsIraLokIX1ZpNWEsCXOCKW
	 HoBGxHZu1EUmYNuRwJI28oddrHbn11gXNp51vNQJxAZoj6h+0j7G5iKTuND005AEFgBqR
	 V0n82R6eExjINSe/pXA2rBaHgrlLFL+bja674k/yIJJAFwllcwcVy9WL0YKSuCLFC8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910787;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LFRfJF/Va/xH7vBgnNKHtF5cpzfN4gUbg0sADUoVcYU=;
	b=xkuawdsBZfwf0edRkQ8uSFBrajC+AQrjqj+E5G5bU2gh5NHQole5XYCfeKQbWWRua2Rz
	 uRW166Euj6OL2lfw+QZM7IIcKvU1hWOPbL4OKqCmELD1nq8nsZSQ6EZzrKb5ca3YHJP5/
	 Vt+/3iXsCBGaaJ6ysP7aXFVy5hKMVK3LphbC0Mc5oStnaqruyPcm+McbVRY1T9HhEu7tr
	 FaRFDLb/uMJMORsa/7thE4c60/NrH5O5iegLZvzdivdJ3MQPd1zN76t6gIzEsq+/IvAZL
	 kRfQO8CFM0K4HG39pm1uSvg1dNf4oq6uiFhDrU3b8R9dKUGmlfjMxXN7SwpRxHatTNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bW5HTOdm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B705606A31A;
	Thu, 10 Dec 2026 13:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bW5HTOdm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F01111F0092B;
	Thu, 10 Dec 2026 13:53:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910787;
	bh=LFRfJF/Va/xH7vBgnNKHtF5cpzfN4gUbg0sADUoVcYU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bW5HTOdmYewt+/zvLzQEP6mCud+VObkJSk8KMK1nLLnSBtC9jWcpgWWBWV5ZmQd8A
	 gd4VF2+w+T7qEc9wkIdQNfXb3x260U1B6ra9BtvXlw4t7uVcyvALGtevseqw4YwgJ3
	 eeTy3vABExurbPdB89atX98PjmBXnk76ZcddEcgc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ian Rogers <irogers@google.com>,
	Elad Nachman <enachman@marvell.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 236/509] net: marvell: prestera: Fix skb leak on error in prestera_rxtx_xmit()
Date: Thu, 10 Dec 2026 14:36:23 +0100
Message-ID: <20261210134029.623531714@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Ian Rogers <irogers@google.com>

[ Upstream commit ab65bae7b4d788b83dbe349ecc0b5dd7aa902b6f ]

prestera_rxtx_xmit() is invoked directly from prestera_port_xmit(), the
driver's .ndo_start_xmit() callback, whose return type is netdev_tx_t.
When skb_cow_head() or prestera_dsa_build() fails, prestera_rxtx_xmit()
returns NET_XMIT_DROP (0x01) without freeing skb.

Because NET_XMIT_DROP (0x01) is less than NET_XMIT_MASK (0x0f),
dev_xmit_complete() returns true and dev_hard_start_xmit() assumes the
driver has already consumed or freed the skb, leaking the packet buffer.

Free the skb with dev_kfree_skb_any(), increment the core tx_dropped
counter via dev_core_stats_tx_dropped_inc() (so .ndo_get_stats64 reports
the software drop), and return NET_XMIT_DROP.

Found by enabling Clang's -Wassign-enum on an x86_64 allyesconfig build,
with AI coding assistant help to audit the warning and prepare the fix.
Build-tested with LLVM=1 W=1 (-Werror); not runtime-tested on Prestera
switch hardware.

Fixes: 501ef3066c89 ("net: marvell: prestera: Add driver for Prestera family ASIC devices")
Signed-off-by: Ian Rogers <irogers@google.com>
Reviewed-by: Elad Nachman <enachman@marvell.com>
Link: https://patch.msgid.link/20261122045305.17511-1-irogers@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/marvell/prestera/prestera_rxtx.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c b/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c
index c4ea247d24703..e62378abcffce 100644
--- a/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c
+++ b/drivers/net/ethernet/marvell/prestera/prestera_rxtx.c
@@ -817,13 +817,18 @@ netdev_tx_t prestera_rxtx_xmit(struct prestera_port *port, struct sk_buff *skb)
 	dsa.port_num = port->hw_id;
 
 	if (skb_cow_head(skb, PRESTERA_DSA_HLEN) < 0)
-		return NET_XMIT_DROP;
+		goto drop_skb;
 
 	skb_push(skb, PRESTERA_DSA_HLEN);
 	memmove(skb->data, skb->data + PRESTERA_DSA_HLEN, 2 * ETH_ALEN);
 
 	if (prestera_dsa_build(&dsa, skb->data + 2 * ETH_ALEN) != 0)
-		return NET_XMIT_DROP;
+		goto drop_skb;
 
 	return prestera_sdma_xmit(&port->sw->rxtx->sdma, skb);
+
+drop_skb:
+	dev_kfree_skb_any(skb);
+	dev_core_stats_tx_dropped_inc(port->dev);
+	return NET_XMIT_DROP;
 }
-- 
2.53.0



