Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444601;
	b=XeBEZtes0pXiZtMholj42vuqMulUMI7g1UjtVlDavUZHuax2Qwas6pH8ayfI9V9pLC9t
	 2NIOmaEoNtvBibLFSQZm86soG2u0vIJFFcSSjWL9QoKDT3/7WJEmKT9HjMDrybF0Db1Bs
	 cfx8tECfZCZuFzEr0mhHind51c/0y0WmryslD+knjrcKDmTMxD/m2nxfD+g2+8g04CmgO
	 G0wx55d9J+fPzSNEDn5x8tilqsMI7wONHxnbOeq7xFAb/bixTlfYyXFxVuqTIxvtLfKkK
	 FGkqY1vA6EXFPQxChOAammJHqwMLieg6gA5gxxG3vRsrGllZOuubeGNqATRILFrmtjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fEqfU/P2QXTDeTEfNY5Z3FHULIfDa3j+QV+QFeAoKbQ=;
	b=n30mpem7vRprG1IJ9IAa9PBsNzbBDYqlftME4iFfmHHlRIxEazV5RaijWqzpN+x552wu
	 gbXmoUX7otZU0/JkUL/wFDqr2dqb0eim77m3G9BWmB46fdEegmb0gV+sW8HsN+LZGoXvw
	 ovqMlhaFknuh3k5HAwSpqd9/v0mY92NuMGsBvob1ljVYhsbzdb6fFZ8ajobTg519ZhruS
	 Jd3/qzcjjUo/t4zdxgpr+CebFsf29Coy1GJ3GBCBduxQ419YBThl+0iFIE25w8thKRJOz
	 G1QWd2jMIumodnzT+PJhxYkA+zyoETWooVAcnbauP81BtLsOCCmsT4e3mEg01AduIig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZUnMTMQ3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A5CE606A681;
	Wed, 16 Dec 2026 18:10:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZUnMTMQ3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C33CC1F00936;
	Wed, 16 Dec 2026 18:10:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444601;
	bh=fEqfU/P2QXTDeTEfNY5Z3FHULIfDa3j+QV+QFeAoKbQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZUnMTMQ3DyVhhMg6j3zoyRde3V9JYDeOUFSA+a17HcwNNCxiHvwtHeiUBQ3oSC3yO
	 7gcSQlZl6Z7f/j2z5eqeG7ilghEmZQzvtXnTjIPQj2aCkkgihO1igonCjiJcX/GcXL
	 0+jH/FFU0CZ+VjZji17AmcPuEUmE95kJfK+ykg6Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 118/540] gtp: dont account echo responses to the ingress device
Date: Wed, 16 Dec 2026 15:46:15 +0100
Message-ID: <20261216145249.282643750@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit a9b43e10b3b7747fcd25598537cdbfd0699fbbba ]

gtp0_send_echo_resp_ip() and gtp1u_send_echo_resp() turn the received
skb into the echo response and pass it to udp_tunnel_xmit_skb() with
skb->dev still set to the device the request arrived on. iptunnel_xmit()
then calls iptunnel_xmit_stats() on that device, which only handles
NETDEV_PCPU_STAT_TSTATS and NETDEV_PCPU_STAT_DSTATS. A request received
on lo, which has NETDEV_PCPU_STAT_LSTATS, hits the WARN_ON_ONCE() there:

  WARNING: include/net/ip_tunnels.h:701 at iptunnel_xmit+0x646/0xb50
  Call Trace:
   <IRQ>
   gtp_encap_recv+0x14ae/0x22e0
   udp_queue_rcv_one_skb+0x60c/0xc50
   udp_unicast_rcv_skb+0xc1/0x2c0
   ip_protocol_deliver_rcu+0x1e6/0x360
   ip_local_deliver_finish+0x35a/0x5b0

Before commit 8431c602f551 ("ip_tunnel: adapt iptunnel_xmit_stats() to
NETDEV_PCPU_STAT_DSTATS"), iptunnel_xmit_stats() updated dev->tstats of
the ingress device whatever stats type it had. On such kernels, such as
linux-6.1.y, a request received on lo writes 16 bytes past lo's per-CPU
pcpu_lstats.

The response is not traffic of the ingress device. Clear skb->dev before
sending it: iptunnel_xmit() skips the stats update for a NULL skb->dev,
and ip_output() takes the egress device from the route.

Fixes: 9af41cc33471 ("gtp: Implement GTP echo response")
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Link: https://patch.msgid.link/179607412886.627476.9845250289077797086@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/gtp.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/gtp.c b/drivers/net/gtp.c
index 318ef7b2a88de..766e7a86e06d5 100644
--- a/drivers/net/gtp.c
+++ b/drivers/net/gtp.c
@@ -322,6 +322,7 @@ static int gtp0_send_echo_resp_ip(struct gtp_dev *gtp, struct sk_buff *skb)
 		return -1;
 	}
 
+	skb->dev = NULL;
 	udp_tunnel_xmit_skb(rt, gtp->sk0, skb,
 			    fl4.saddr, fl4.daddr,
 			    iph->tos,
@@ -562,6 +563,7 @@ static int gtp1u_send_echo_resp(struct gtp_dev *gtp, struct sk_buff *skb)
 		return -1;
 	}
 
+	skb->dev = NULL;
 	udp_tunnel_xmit_skb(rt, gtp->sk1u, skb,
 			    fl4.saddr, fl4.daddr,
 			    iph->tos,
-- 
2.53.0



