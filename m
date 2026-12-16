Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440681;
	b=3TKShd2G3caJQy0xhcjC0H06AeY68Wl9SbBGrvdCcH4YIlmsy9tV3uQJFhhQGXeu4Kmh
	 UPQg3xoWhRX36NDVu59ODaUAJOWBhjDOwGfdFapZwKs/OaVzhxd2DPJ8dKG9IobPeh5PO
	 kQcTWQihETffHXN0+yCqfHCX8GufU9MgfNCNHvPKC728M0eBjpoLMsnYVz5q4fvQfLkwB
	 +TqopALFvEYYnlGXVSb2PE0ThqYgQs9fuqMV/bAfWVNkJEviv4ZihyTBfx0DAZkBUElkE
	 fcgvwbyplyXGni7hMwpW8eCTXGB2X7O266mMj0D72bK/54bVVJf7ZZWR9P8f9Pl+4sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440681;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xlQmXuIap6Ta+p5BNl79hZpD7AdfMfgxm8zNNOE1Wig=;
	b=Yn5ODv97HtSq+4Sp29bfR/sT5+CO5IVUYrrPWF5b0AizdF30snQeuLIglTcf2NV9OOKU
	 C1SjtaX9fxNfmz5W0ceLc+0LpFsh46vbU1wuTtR7WMl/p/4DfhkIU11ZdNpJp8RKFqeS3
	 jetnWpelE/4d7yCYZr3vDYJlbYLYlPdBcWOqUzdk9MQxxcdb1fcJFPTEesLRZeqeszzy7
	 Baw80/KmZJTy7a+joKxbvFA9Y9WQiVsuA2XhPiGJEtNjSvpReBszya4k1RXVERgKUc+eB
	 DTXrHeWyiFbyEOeSYEF57Bp+B6Ri7xJAM+9ij6kZqtgSAAQ0jUu3gTeLQUQ9tlL6rjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J7TZS13+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8FE606A31D;
	Wed, 16 Dec 2026 17:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=J7TZS13+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AFF51F01565;
	Wed, 16 Dec 2026 17:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440680;
	bh=xlQmXuIap6Ta+p5BNl79hZpD7AdfMfgxm8zNNOE1Wig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=J7TZS13+0aNr60DWxnIY57Ag1r0BsdmStXxPpcRRGCrVU/broWmT7HdNouhlCP2lf
	 G0azkayJPrAvwFyKqjAe7/Z+PZ4BxeXOyUbvryW3FtadNi+oy22AGa/IUlfUQ5NvyW
	 lbOyYxjh3Yq+KluanDCD+SZhPaZz/6JBXu//bx3U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 156/747] gtp: dont account echo responses to the ingress device
Date: Wed, 16 Dec 2026 15:43:46 +0100
Message-ID: <20261216145309.891030555@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index 616419de43386..e7daebca7e48a 100644
--- a/drivers/net/gtp.c
+++ b/drivers/net/gtp.c
@@ -447,6 +447,7 @@ static int gtp0_send_echo_resp_ip(struct gtp_dev *gtp, struct sk_buff *skb)
 		return -1;
 	}
 
+	skb->dev = NULL;
 	udp_tunnel_xmit_skb(rt, gtp->sk0, skb,
 			    fl4.saddr, fl4.daddr,
 			    iph->tos,
@@ -709,6 +710,7 @@ static int gtp1u_send_echo_resp(struct gtp_dev *gtp, struct sk_buff *skb)
 		return -1;
 	}
 
+	skb->dev = NULL;
 	udp_tunnel_xmit_skb(rt, gtp->sk1u, skb,
 			    fl4.saddr, fl4.daddr,
 			    iph->tos,
-- 
2.53.0



