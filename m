Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915886;
	b=09Jl49aHegR0A85WgYhHu9LokeplQagoH9BpnOzAoIIZ/2Pv+1TTuxU6WbQ8yLCFg9An
	 OulbXosX9GQIxMkRd0t8WUDPnZaC237Bmjm/+sgnlLVPjgigMVXcf1Z2LdvJHlWIzU6WV
	 xcYW04+vgDahnfcS0RpryFRdocOBzVZS3KZeqge2Ts83aNsMa82Ri9P2/u1whtZzjBuHz
	 Q7sFu+4ncTok6NEW7Ki9F3Adh8/Ibe/+ZQasjd/fD/MX5i4jVkJPfPlu0yUX+cbJ0Dxiq
	 DBvd+hMNNCFZCV2OKITahVfBAcYCf7uMWBv+gvLPQAz2nItugFi/V0HRmuAfIBpri7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915886;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ngKvk3jMaU/RrMffhd3AwhmHfofX8r7DdNaXXY5QtYQ=;
	b=BbWMunYZp4CsS16jNZOwHaaSHuE+bl0sgq+OYHPtKX6lnDscxFBAxtto7wdk1qskJ1Kc
	 lClmZI81kc+OvAyIbd57XSeojRES+YkdWtOwdrCyazZFTZKDnIbJrSdPNNYdfv+V29ml7
	 072S3LXaoDftYelt2YRaNth57bZrplZctkgloZlXy7ZZ0PgcnDuwnkBMbcSRxFbBRBVC5
	 p04bxh39j9jI3E5B71qrbC9D3p/SL8w0Hsf//Iw/0bwgrTykxTSOkPa+yAU4uVplKytJN
	 DVOKlN04eCHXhlcbibWWHXVwi6f/7Q9P6NaU5zaXIq66WWPit+h6CWZD9d3h2LaTAAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IcPY6OQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24837606A31A;
	Thu, 10 Dec 2026 15:18:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IcPY6OQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3675F1F0092B;
	Thu, 10 Dec 2026 15:18:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915885;
	bh=ngKvk3jMaU/RrMffhd3AwhmHfofX8r7DdNaXXY5QtYQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IcPY6OQ5ODInZifVBAzVLZ2/xRhO9D8a/iElsSQrNmkR0WrXimhpgUlxVhPe5MVQY
	 AYHU0u43aFN+8gRSdRDSN/ELadJt9O0Y5BwMZbyuyf3DGann2vpuwtgJBAA7Xl3l7k
	 riyLpnUs9AaQAH3F3wZKRZQKzWVIfUtDjn1ibKTc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduard Orehov <e.orehov@ideco.ru>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.6 149/502] selinux: initialize sport/dport in __ad_net_init()
Date: Thu, 10 Dec 2026 14:34:57 +0100
Message-ID: <20261210134027.159434990@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Eduard Orehov <e.orehov@ideco.ru>

commit 930025b8606765079d168e3b2451151f03ed8e3e upstream.

Since commit dd51fcd42fd6 ("selinux: introduce and use lsm_ad_net_init*()
helpers") the struct lsm_network_audit used by the SELinux network hooks
is no longer zeroed; __ad_net_init() sets only netif, sk and family.
The addresses are always filled in by selinux_parse_skb(), but sport
and dport are set by selinux_parse_skb_ipv4()/selinux_parse_skb_ipv6()
only for TCP, UDP and SCTP. For any other protocol (e.g. a raw
socket with IPPROTO_IGMP, UDP-Lite) and for non-first fragments they
are left uninitialized.

When such a packet hits an AVC denial (e.g. with NetLabel or secmark
peer labeling enabled), dump_common_audit_data() passes the garbage
ports to print_ipv4_addr()/print_ipv6_addr(), which leaks up to four
bytes of kernel stack into the audit log as "src=" / "dest=" and is
reported by KMSAN:

  BUG: KMSAN: uninit-value in common_lsm_audit+0x2196/0x2ff0
   print_ipv6_addr security/lsm_audit.c:178 [inline]
   dump_common_audit_data security/lsm_audit.c:373 [inline]
   common_lsm_audit+0x2196/0x2ff0 security/lsm_audit.c:458
   slow_avc_audit+0x17f/0x1d0 security/selinux/avc.c:773
   avc_has_perm+0x2d6/0x360 security/selinux/avc.c:1191
   selinux_inet_sys_rcv_skb+0x116/0x280 security/selinux/hooks.c:5326
   selinux_socket_sock_rcv_skb+0xaae/0x1270 security/selinux/hooks.c:5408
   security_sock_rcv_skb+0x79/0x120 security/security.c:4853
   sk_filter_trim_cap+0x18b/0xa60 net/core/filter.c:151
   sock_queue_rcv_skb_reason+0x46/0x1a0 net/core/sock.c:522
   rawv6_rcv+0x1b17/0x1c20 net/ipv6/raw.c:371
   ...
  Local variable net created at:
   selinux_socket_sock_rcv_skb+0x118/0x1270 security/selinux/hooks.c

Initialize sport and dport in __ad_net_init(). Zeroing only these two
fields keeps the cost low, which was the point of dd51fcd42fd6.

Found by Ideco on behalf of Linux Verification Center
(linuxtesting.org) with Syzkaller.

Cc: stable@vger.kernel.org
Fixes: dd51fcd42fd6 ("selinux: introduce and use lsm_ad_net_init*() helpers")
Signed-off-by: Eduard Orehov <e.orehov@ideco.ru>
Acked-by: Stephen Smalley <stephen.smalley.work@gmail.com>
Signed-off-by: Paul Moore <paul@paul-moore.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 security/selinux/hooks.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/security/selinux/hooks.c
+++ b/security/selinux/hooks.c
@@ -235,6 +235,8 @@ static void __ad_net_init(struct common_
 	net->netif = ifindex;
 	net->sk = sk;
 	net->family = family;
+	net->sport = 0;
+	net->dport = 0;
 }
 
 static void ad_net_init_from_sk(struct common_audit_data *ad,


