Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914487;
	b=J/Niked9U2rqOj5JvAS2UfOtmXf6SaoGOM7FAKJhwiBL4BvBz1T60QA/SLJRxspclIES
	 OKyakYE+1TbOyZC8WBBFwn1ig/+GUj7SkHJo/QmgY4mG6xzpqOgeuPEcHnxqdUTqkik6n
	 A9aQpbYJPsV73Do5lH86+E/+nZ1TGHA5dLm1IyM04FhH6ACN2oximumZaXkOm0tF74JMD
	 tIhSnVSkFgUq43Y+HVdqMzfilAvE6JsHQGB7pEj+htv6W6nSqKSu94LBsVF8eM/cBLpxw
	 y0zDotGrP8Vz4fLT+F6awFCkqE76vaqeaf2UyBJ6W4bNmxwqG7ZUJhgtdQ/QV/TrQEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P1uExCMeitr460lYpwYqrvfr/NY4C/X/I/nK3LZKfn8=;
	b=bxkjFIfNPhkc7YxAEcKumCA6iOu6rMFByunNHQkFRbiV1L+RnHTnwKbpdgFe3bFyoG3P
	 Ff9VmSIDCePzj+Zjzo/7kxCvVpkT71TUByBUuD62w0Qp3V6kYNaSTALdHc3StlzN5mfsR
	 kbbRNp91zvQHSTjoev65dgi51uuic7VtgCky3i8ILno3QJ2/aIMFXZhxF41yJzRB8YTN+
	 KGReCU1nIGWbuxRRWR+He3gypBBjQQ0+0wmRE64/Z3QKIBjDW3ZeTtuU59hfEiOsSIkhy
	 1DLBqmjOs3c1oiwSWaxy9aj439IOM195ajFH6DZfMEcLUSa7G6+Q9q7A5NhYbRLzVVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bv4P6k/E";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5CDE606A325;
	Thu, 10 Dec 2026 14:54:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bv4P6k/E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5B4D1F00A12;
	Thu, 10 Dec 2026 14:54:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914486;
	bh=P1uExCMeitr460lYpwYqrvfr/NY4C/X/I/nK3LZKfn8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bv4P6k/EmPa5ernhXkM59h+L1LZDmQwjkqrOxmifs/Bs8BPsDU7nUylHM06cgcl3l
	 Y2FpNc3M2ePDzUnYrClOR7QmOGDMM4Oht6gJti8qeKE+nmB3MxL81S98Od5eENq8TR
	 u02i0pXDbUZkmLf2aEpWIQnXuatle8lGx4EICAQ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Andrey Misiurov <amisiurov@cloudlinux.com>,
	Simon Horman <horms@kernel.org>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 285/592] pfcp: drop packets until the device is initialised
Date: Thu, 10 Dec 2026 14:35:56 +0100
Message-ID: <20261210134039.678606857@linuxfoundation.org>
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
index 91837fc970821..6f959051eb28d 100644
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



