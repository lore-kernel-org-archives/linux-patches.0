Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436984;
	b=A2fugnsQORCRZjB41NuJlvle8DZWqK+hLCK8BQEWlx77/gi65uX0F+iy0TNjVM9S+xSS
	 ABGPUfNK0X1xNncUEmKeD/d9QC2Q+llRrOq35QBd6cuZkViyVUmwseFXOExDEt/gOT8Zy
	 O3oOdTEmsJOis6qNwLuIYg0t0VBZzflrVAi0K10IOohpNnys7KQAIdkxgfFmZXxclo9vk
	 lKMC/nvbv3BV8KXMf/xhN5botC4hDnuW5Znq33B4xTyht/dzdscodZPqZr0RaVSURE4RB
	 FVNor2Mf0DtJwqyP3vd4ZPX7NKaJs4PZb8fldzFnOnB/5upQpYb0fOgjx2mr5iH4jVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436984;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gAsoHpW4FctgSgf0K/Pcj3J97DIELioydDr3ZCpndHs=;
	b=T52vC7Ue0BFvLWyOtuPgjsE1Q7Q9g1zbfC/Auc0m9o4HXRLXMLE7UgVdhzkBWsf8kAcF
	 r/OVVFldS/ETJwlYZBqvjmvcqP//5AvNoTm0DR4AL7HdgNTXoPHTRCnjtnNsxPCCK0dOn
	 KKDLyvEYcgizChMeuo6yWrgPIhIGm/RBXPoGKmIWE+GlTkXe3OESNyrXLhKAB/x30cLwY
	 YwZbEyKQP+0mgZ9yo06kStvqIMt2OksR4tRuGFaq+jzglIk2Ci40oLaiBCI+dL+VId5JD
	 gVpr3e4ySRKfFxYd5Ug5wFdnVL3ON9gSXzjggcI+e3YXyLA2zOQzSbbC/NwLMzBRmQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y3GIZTfI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3049606A681;
	Wed, 16 Dec 2026 16:03:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y3GIZTfI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 45D621F01562;
	Wed, 16 Dec 2026 16:03:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436983;
	bh=gAsoHpW4FctgSgf0K/Pcj3J97DIELioydDr3ZCpndHs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y3GIZTfI2E72i6RrMJuecjDQlZv9uEbuYIOKQgeVWhnc063uR6J/GIFQpPloxZt09
	 dFx101sv0XBM/HVTI50rn5lwADraMyF337pKm4k2tjRMK7z7BX7HoPPcQl1yka6s6U
	 4jVyjKp2WzzrbF/7Mb7F0Y5n6P5uSoLZcV+xi+7g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 128/986] gtp: dont account echo responses to the ingress device
Date: Wed, 16 Dec 2026 15:39:47 +0100
Message-ID: <20261216145332.666304480@linuxfoundation.org>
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
index 52e68ce50bc88..0a971a212dac0 100644
--- a/drivers/net/gtp.c
+++ b/drivers/net/gtp.c
@@ -450,6 +450,7 @@ static int gtp0_send_echo_resp_ip(struct gtp_dev *gtp, struct sk_buff *skb)
 		return -1;
 	}
 
+	skb->dev = NULL;
 	udp_tunnel_xmit_skb(rt, gtp->sk0, skb,
 			    fl4.saddr, fl4.daddr,
 			    iph->tos,
@@ -713,6 +714,7 @@ static int gtp1u_send_echo_resp(struct gtp_dev *gtp, struct sk_buff *skb)
 		return -1;
 	}
 
+	skb->dev = NULL;
 	udp_tunnel_xmit_skb(rt, gtp->sk1u, skb,
 			    fl4.saddr, fl4.daddr,
 			    iph->tos,
-- 
2.53.0



