Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911026;
	b=SmzcKX16DrynETULaA12LT4Q6on6TlLFpYo40ONWEaEZafXx7wptRE6YidpaMEKQwlua
	 RPiEUtKnQZc43s5/DjQ3VsDftY0813FjV75T9M1xN57mJWG7pmH/h4HtWprl3Tj4tzhLC
	 NFgi/MqmmOepk9TLodh36LGDL801GvPVthk6xuL/iCcH0epVYBHZ+HZ0TPBh/kRdthm4d
	 rIxlzFI31XnFxjLv0jMxvQPe1xQgKjVFyiTuL5ZEtGLuABZofUi3cMzIlARBMGsyBOA+d
	 J5oJfJA9B8tBWsSOzbNz+FD/7dT3Mkj5ONbIiV2ULavLKMPwlTYwwzlOwwlIvUGtUug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qaS5JrOXaL3pQqNnQNI8aA/+cUFmA7phfNRt3ooNZxg=;
	b=Oawdx3rBVKhZrT6s806Rq+p4ZBKEoOmjfVgEx8YxTFQh8FgoOqlS6helzy6NbvAq5Mej
	 qE6tgA986WqZjjjMOImkbr0BN7SEnhIj0c7Zb6adormTpY2vNMFg4LrwvpJYkI8ZXO1CT
	 C88UjU+OsJNBu8jWtzrMJHsTif/DXmiSaJguCIsNMicQ++y4qc6MzDxWrqoJ1POspQFUk
	 WPEJfe+kOkkvFUjvmHAnjXjc79MVFmqvc7BWMQxZlt3O1mGkzLDn6WUzq0S24g28a8f87
	 vIg8/HAO/MUtnOfzz82KOetUBHfHjBaV6aoD4gSOS77QduCKgVRBcq93aJQcVxGwFbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="smxtrV4/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB642606A31A;
	Thu, 10 Dec 2026 13:57:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=smxtrV4/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 342C61F0092B;
	Thu, 10 Dec 2026 13:57:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911026;
	bh=qaS5JrOXaL3pQqNnQNI8aA/+cUFmA7phfNRt3ooNZxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=smxtrV4/OIJhIqJyw8ExbJfUBy1+54MQbaEiTwbE6zojP5Xg/BV432jpsQBWMzBfR
	 22kNh3jpmLkbcR1Zi45Q+PoIJGY+z+8op6V2XEjDGC0TocJ8qEjPW+Y9Bkihg+aUaf
	 8dcXi1cwQ5jkOOwZ2U6ZQPyJ1wxse8yzB5fYdVVc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	Simon Horman <horms@kernel.org>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 320/509] pfcp: drop packets until the device is initialised
Date: Thu, 10 Dec 2026 14:37:47 +0100
Message-ID: <20261210134031.833810759@linuxfoundation.org>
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
index 51c67c914fad1..dc9b5a60fbee5 100644
--- a/drivers/net/pfcp.c
+++ b/drivers/net/pfcp.c
@@ -61,7 +61,7 @@ static int pfcp_encap_recv(struct sock *sk, struct sk_buff *skb)
 		goto drop;
 
 	pfcp = rcu_dereference_sk_user_data(sk);
-	if (unlikely(!pfcp))
+	if (unlikely(!pfcp || !pfcp->dev || !netif_running(pfcp->dev)))
 		goto drop;
 
 	unparsed = pfcp_hdr(skb);
-- 
2.53.0



