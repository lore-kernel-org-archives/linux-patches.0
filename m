Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912345;
	b=hU+7f/zUiol7S6bbjEq/q4tH4jAk2DYsSiGjQWzebB2XX6Atem2lrX98DGiVabEDFLcl
	 /iwej56uYZf8hl1q1FrZ/Fk06eU8Wk3sQ59XHkdEme0ggcHeD8W69V0M87QvHrg/Kotds
	 G6HeaaHKXxLEtroZCHBkSVgohen1pIuaXmAn3Q49MoUY++9YLeN08/8x4fMaP0LYWu4A4
	 AttbrPDBWbXdP04nd+kgp4oEkNlG0mMPm3AS9eVUZZGg3ClwtgyEHDjWWCSuEZUaZvHjK
	 zKZ66lHHxCdCvz5X43a/niJVWAUzzWXnbKOlX6/PZ8T7HygdHNmK7mTFqvRxIj/KIyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PngiPo0ErMqCgk1U/gRPhGZgtb8e8FmLh16DVb+FPsQ=;
	b=x0Jrhjbz5Sf00oGW+JOUNC5APfD7LWvJ45nT9k3Z3DGqMlytPI5z0T+XBNRxgBEqJzFS
	 lyMmiOVrXrEcOXyhNlXtR87jzjyzDNDR/TbTFM9W8aF5HUd3Zev3Q7rpLXu/Z74RUiost
	 3loo/oGPOCTvZAE4WkzIOcD1i/U9+/vItcNxttdEYIEOQ7mh4g3pBUlfCGjVg01mabmrg
	 u3QpK0VBFfRYhWnpAzYEogCijS0xSJXaN9MSOkwHVFsFXHCySFNU1DqLIc4OE8CyJrthX
	 Cc4SqL6pV1p6HLEKqHW7PzYYQFGI+CJ2LzhzFUnwjk+sKRO5nbYy0iD3FDZ0+My1ToQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sDYk3SY4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 328FF606A31A;
	Thu, 10 Dec 2026 14:19:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sDYk3SY4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5701F0092B;
	Thu, 10 Dec 2026 14:19:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912345;
	bh=PngiPo0ErMqCgk1U/gRPhGZgtb8e8FmLh16DVb+FPsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sDYk3SY43aamcLoVr0ld+7NSzBZcYlqF1OBOr/AXmm/jOvJxM15cGzNHYJSShtu+j
	 ofy7GThXFJ9CwygYbgTnMTQtqt+7nyZmNoDIe4NjTSWF6TvNRL2PHHgYa8Smg1zTh4
	 d8GnDtPsPtb1agWjt8RNkEZKc1q/FuQwfy8DLLZs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	Simon Horman <horms@kernel.org>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 282/588] pfcp: drop packets until the device is initialised
Date: Thu, 10 Dec 2026 14:35:54 +0100
Message-ID: <20261210134039.326250823@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Andrey Misiurov <amisiurov@cloudlinux.com>

[ Upstream commit b6c8f45ed340f00bf2004d407cf7316fe3e24c48 ]

pfcp_newlink() creates the PFCP UDP socket (port 8805) and publishes it
(sk_user_data = pfcp, encap_rcv = pfcp_encap_recv) before
register_netdevice() runs ndo_init, which is where pfcp->dev is set. A
datagram that arrives in that window passes the "pfcp != NULL" check in
pfcp_encap_recv() and then dereferences a NULL pfcp->dev:

  BUG: kernel NULL pointer dereference, address: 0000000000000108
  #PF: supervisor read access in kernel mode
  Oops: 0000 [#1] SMP PTI
  CPU: 0 PID: 26516 Comm: pfcp_race
  RIP: 0010:pfcp_encap_recv+0xeb/0x1d0 [pfcp]
  Call Trace:
   <IRQ>
   udp_queue_rcv_one_skb+0x24a/0x560
   udp_queue_rcv_skb+0x4f/0x80
   udp_unicast_rcv_skb+0x78/0xa0
   __udp4_lib_rcv+0x519/0x5f0
   udp_rcv+0x25/0x40
   ip_protocol_deliver_rcu+0xd4/0x210
   ip_local_deliver_finish+0x86/0x110
   ip_local_deliver+0x65/0x110
   ip_rcv+0x17d/0x190
   __netif_receive_skb_one_core+0x8d/0xa0

The window is wide when register_netdevice() fails before ndo_init (e.g. an
invalid name): the socket stays live until pfcp_del_sock() on the error
path. A narrower window also exists on the normal success path.

Drop the packet while pfcp->dev is not yet set or the device is not
running.

Fixes: 76c8764ef36a ("pfcp: add PFCP module")
Signed-off-by: Andrey Misiurov <amisiurov@cloudlinux.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/pfcp.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/pfcp.c b/drivers/net/pfcp.c
index e61bf33c4ce6b..6f31cede42633 100644
--- a/drivers/net/pfcp.c
+++ b/drivers/net/pfcp.c
@@ -60,7 +60,7 @@ static int pfcp_encap_recv(struct sock *sk, struct sk_buff *skb)
 		goto drop;
 
 	pfcp = rcu_dereference_sk_user_data(sk);
-	if (unlikely(!pfcp))
+	if (unlikely(!pfcp || !pfcp->dev || !netif_running(pfcp->dev)))
 		goto drop;
 
 	unparsed = pfcp_hdr(skb);
-- 
2.53.0



