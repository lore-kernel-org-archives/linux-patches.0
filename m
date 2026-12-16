Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433313;
	b=laOtiuoqxakdGiONQTf93YUp+AGuViMGexef/AXNRm49cmUmwFjCMrbyjIVpvMWUrGPm
	 SVhfyGy1hY9KIyBJJuCiEhqngOHOW13NRUguWaxDyHMLy13vj392szdx39+ZPZDJgSlPK
	 7jIL5qhWdpY2zEGk7pe3D1DIKUMPpgcdSVeopWOd0XjU7/CAfYWtoMUaRk/Z0nz7yFHxL
	 V4b6o717/uiWycdJ2H9yG9SG3IqdRSDk9My5FZOhUFO/e26UvGIt/LbWyvrWA1RVwQ1PK
	 0UOmcsIeBOs/M7tVBFRoh+nHr3zEz2GI01aO5Re5WnrC6vFKuWzhcn82UH67P3iQ/tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433313;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7JfvthFwCV9eA8Sb0L889xthjoNjYCmRHVM0eZvBBgU=;
	b=tFR2RTa9aKDAFNfrS/nsQAVoz0ASD1ANBwEBteJdc8Ogd6Ixe0kgVHXqncTVudsNKbQh
	 fe1F+hKS4w8EtO+KeN2ZkZa2D5YNYevgT+dAisVVBmae2/yIAqCChO+ey152BGVGJDESS
	 nd9qNKl2ZvvTtUHvzyG6L4U0Tn9L2EdDmlAeedrVKH6ITjEPtoh84A+D3k9L2p048ed9f
	 LfrYKoYUNA8cbyxqjSKU1k61zIFHXZEyswv+82cTnkkUpsLkBeCuDSacis0aLKIoTViaP
	 YDlUjXZN2y4QZQ+4D6fLOH7KOz8FoivTSt+rX8VwEtC31uJLJeXc/wHEOEO9M/PPcxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pXsEfTbD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2873F606A31D;
	Wed, 16 Dec 2026 15:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pXsEfTbD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AE0F1F00936;
	Wed, 16 Dec 2026 15:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433313;
	bh=7JfvthFwCV9eA8Sb0L889xthjoNjYCmRHVM0eZvBBgU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pXsEfTbD0C1lIBgFAG9OGQGdo3huCHFENBxn7WkpqUZjzH+REmOZQszv0sXjLYe+s
	 MaEjwZN31PrBn+XK6Kt6ARr4r+ncUjxrW6hdwfgEPsKFlaTIqtp6ysT4zlYyqNE8X5
	 dbPWvjTH/gMxzD39FsDPWBYp4oXk0zU9I9gvIX7w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0121/1124] gtp: dont account echo responses to the ingress device
Date: Wed, 16 Dec 2026 15:37:42 +0100
Message-ID: <20261216145345.641247255@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 88c8d9831aaa1..4fff66288e949 100644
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



