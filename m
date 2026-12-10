Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914945;
	b=kknjTFk7d7svCaoTaNXKiN8Gvc5oU7PXAxjQwbP2jv0YoS8XyiBRKDh646kzjiXXvrQr
	 IoxKdfkWhxF3L28/nQNQLqOsF4gt8sLaEB5RiZF7/I5WH1qaL7qwxB4aAeE8bU8pKoqij
	 4qpzdlqvNx2/4jZlqY2h63KL4c/BeihVCStf9y4PV0mp3Hx/kXI8pHwKh5THVBr2PkBuw
	 8VBxhTE/ngolO1RrzgCY09ghQ/C2RUcMVlT1ESSCMntPTH4976TmtyYKxphgyfvvghKQA
	 0yf1socUBoMheBPo/m1TkB6lPzKIN37Pb3Hl/Mx0jpittsRc4MLXuaYnQqX+jUSCCHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c8i0YyTPZ78xY581sxN8tQyYGRhMxKNwa0VW7upbZ+o=;
	b=cxA2+ap0hs/aEF588sZq6F1JY95EIy0QHUB2xhQ9x8b6v2MgOhqEPs4J5A69GHLk3lQ8
	 aWS2v99cUcmxEYNQ/f8Myiq3rw8ilFuirMk40ZGQwxhRp81ZoyMXzZzhQHmjo6cXEAzFM
	 pPnziGEYz5SPYHWYDHzKqNysB3WuImeaOlsqlSEjRDyjV2QYFhH2MVr+afPMFoIFbfqiM
	 9yKzVIP6opcfJe3UUkEp8WwzN7BJDxsax2p+xzGuRKfXqcCtbmqNi1YLiMI62ZiK0prmJ
	 jz1uq9f2Xon4bjw+4IQdfqZRyTeD7OfvUA5TOH2ed6VEaQ7twLG8BuBST8IFrxo2IZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qDOZQBVn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA2FB606A687;
	Thu, 10 Dec 2026 15:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qDOZQBVn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1B5B51F00936;
	Thu, 10 Dec 2026 15:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914945;
	bh=c8i0YyTPZ78xY581sxN8tQyYGRhMxKNwa0VW7upbZ+o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qDOZQBVnC50KtjSg28Dc5OR+/FrOJ6UrILsz9mYvTZogcfc8vWTvmxxkqUTQaEcyD
	 Y4yOqR22sD8iQO0KumuHkERpSuovn4z8aoII9W79OOdafRN0I/wV58+vUsKJHnLYMk
	 TyDN1YwHIZhW59ZxgiFbMQUST12zawonxBiEXH3k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thaison Phan <thaisonphan@google.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 431/592] tcp: initialize ir_rmt_addr and ir_loc_addr in cookie_v6_check()
Date: Thu, 10 Dec 2026 14:38:22 +0100
Message-ID: <20261210134043.189438948@linuxfoundation.org>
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

From: Thaison Phan <thaisonphan@google.com>

[ Upstream commit 7411fb1929075884648e9db0b9ec7e424c095185 ]

Commit a3a128f611a9 ("inet: consolidate inet_csk_clone_lock()") moved
the LOOPBACK4_IPV6 initialization for passive IPv6 TCP sockets from
tcp_v6_syn_recv_sock() to tcp_v6_init_req().

IPv6 SYN cookie connections allocate a fresh request_sock without
__GFP_ZERO and call tcp_v6_syn_recv_sock() without tcp_v6_init_req(),
leaving ireq->ir_rmt_addr and ireq->ir_loc_addr uninitialized in
cookie_v6_check(). inet_csk_clone_lock() then copies uninitialized slab
bytes into sk_daddr, sk_rcv_saddr, and inet_saddr, exposing them to
tracepoints and bpf_sock and causing inet_daddr != LOOPBACK4_IPV6 checks
(such as IP_OPTIONS in do_ip_setsockopt()) to misclassify native IPv6
child sockets as IPv4-mapped.

This was originally noticed via an out-of-tree socket hook observing
inet_sk(sk)->inet_saddr != LOOPBACK4_IPV6 on KASAN test runs. KASAN
enables SLUB_RCU_DEBUG by default, introducing an RCU grace period that
prevents cookie_v6_check() from reusing the warm request_sock initialized
during the initial SYN. Upstream, with tcp_syncookies=2,
SLUB_RCU_DEBUG=y, and slub_debug=P, sock:inet_sock_set_state shows slab
poison instead of 127.0.0.6:

  ... sock:inet_sock_set_state: family=AF_INET6 protocol=IPPROTO_TCP \
      sport=59839 dport=41050 \
      saddr=90.90.90.90 daddr=90.90.90.90 \
      saddrv6=::1 daddrv6=::1 \
      oldstate=TCP_LISTEN newstate=TCP_SYN_RECV

Initialize ireq->ir_rmt_addr and ireq->ir_loc_addr to LOOPBACK4_IPV6 in
cookie_v6_check() to match tcp_v6_init_req(). Tested against a QEMU
reproducer checking inet_sock_set_state and IP_OPTIONS, as well as the
packetdrill syncookie selftests.

Fixes: a3a128f611a9 ("inet: consolidate inet_csk_clone_lock()")
Signed-off-by: Thaison Phan <thaisonphan@google.com>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Link: https://patch.msgid.link/20261118210933.2477423-2-thaisonphan@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Placed the transp_v6.h include after tcp.h because tcp_ecn.h is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv6/syncookies.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv6/syncookies.c b/net/ipv6/syncookies.c
index b60bbc119c518..906498c805fca 100644
--- a/net/ipv6/syncookies.c
+++ b/net/ipv6/syncookies.c
@@ -16,6 +16,7 @@
 #include <net/secure_seq.h>
 #include <net/ipv6.h>
 #include <net/tcp.h>
+#include <net/transp_v6.h>
 
 #define COOKIEBITS 24	/* Upper bits store count */
 #define COOKIEMASK (((__u32)1 << COOKIEBITS) - 1)
@@ -204,6 +205,8 @@ struct sock *cookie_v6_check(struct sock *sk, struct sk_buff *skb)
 
 	ireq->ir_v6_rmt_addr = ipv6_hdr(skb)->saddr;
 	ireq->ir_v6_loc_addr = ipv6_hdr(skb)->daddr;
+	ireq->ir_rmt_addr = LOOPBACK4_IPV6;
+	ireq->ir_loc_addr = LOOPBACK4_IPV6;
 
 	if (security_inet_conn_request(sk, skb, req)) {
 		SKB_DR_SET(reason, SECURITY_HOOK);
-- 
2.53.0



