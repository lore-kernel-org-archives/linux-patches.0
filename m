Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914180;
	b=Dxv2Ajqh7obusSZl1M4zbbbGdMuWokLIYuKv7q+t7NYadPn2/7eXitoywluVeQ0ibFPl
	 T2vBaFICzpS5pUlZwIJiMn3zCDCq7WiDQpmEwoVX3/3A+78WifNVTKA3CJYYdirdG6pwb
	 6uFZ941cVNZJkUlcHJU79uEoQuwah5KlOClXc3DPfVS8QC2rgDWe7IQlh3ZnbdtkeiDmp
	 WBn0yli8GYB6ofjJpQ0MDVqhDX+a2wP35luGU+88BVp8tKaKyZocqXpZUvZygoW2WNN4E
	 NEgOTpnGqRdmmwb9NDiRG1OqrPXToW8sre1rEaQ5JgQuozAwKo2ZxSQV3XjK7a2BGGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914180;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q1zZmIWnZsrnLBVH9iykrlOs0yZ165R+6LfaqEnOpos=;
	b=Y7EwBSLkmD9QnRs6WNmunZot5J7war9S2fIJljc8dtqWZT/R97XazfP7BHvSPgbqZo/7
	 IwZkC7bIYxamPMpPzqMzhbxskPjLK9jSbaM7zYlWI7anfI6HtSTtysXAtRJCmjmdd8MDE
	 aNIubhQsKdv5AUSAEO0pxOa9Ef5/Znt9TbLJ5P0sVG2nVFdM98wQrcXgLKT1T8OQE18NP
	 ivSbeKDKrM9d6LoJIivOUX4sHLyU/d/MWxGYgVC4LSHQUbJIPxqIuGsqdnplcIL+U2sIy
	 /BPZ4N+vtThlX1/YT2gOHi7EMvht1jN2RQMPxw9R0rn17fuxGgdek5SjBeSmstKUJTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IYwDDjim;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66FD606A31D;
	Thu, 10 Dec 2026 14:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IYwDDjim
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006811F00936;
	Thu, 10 Dec 2026 14:49:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914180;
	bh=q1zZmIWnZsrnLBVH9iykrlOs0yZ165R+6LfaqEnOpos=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IYwDDjimFSvxPf5sBvw8TXvvSiAwQshup3AS+pse+xu1O1+1qqk5eP3V6GX2KkPEb
	 tk9ENaZpOa8YY3iQuGXtIHsYg7roUjyoPOO9ArFB1w4+DCcPSoPvYYn6DFS7xno6n7
	 SAm7L437QwL/7bQNxCxvPpluW/MuIVO91NpZrO7I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eduard Orehov <e.orehov@ideco.ru>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Paul Moore <paul@paul-moore.com>
Subject: [PATCH 6.12 175/592] selinux: initialize sport/dport in __ad_net_init()
Date: Thu, 10 Dec 2026 14:34:06 +0100
Message-ID: <20261210134036.926169420@linuxfoundation.org>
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
@@ -237,6 +237,8 @@ static void __ad_net_init(struct common_
 	net->netif = ifindex;
 	net->sk = sk;
 	net->family = family;
+	net->sport = 0;
+	net->dport = 0;
 }
 
 static void ad_net_init_from_sk(struct common_audit_data *ad,


