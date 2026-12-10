Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912148;
	b=aF8r8NrvfgR1TP1tNxmJ7Tc+8aa2R9IaJne1wmfyp3x03AsU22xTIcmcJ8L0mHrP6Sgh
	 9DizhPN4wnBq5XilEgbFgKW2tRDhEnQQ4cRiNKg683UXXbXivr3Rt0XB4/E2SqxEJP8qe
	 1+5zOJo0PV0nBsf5lkhX4vqHUXiPo0OJ3lWoKjS+XqPb1BXIwBnkYrbUgKI2aHBySQP0M
	 np+C2eVB+c6j4FaRz9x7C44HC2pEEWddP3oqUfUf5f+Yyd6QvTN0tM6/atakq1N7NZPX5
	 4dUa+ph1VYMfMWoAuzD+HpJUOh1ROBtnxjXuUULSZNy4RiDtyr2CqP+6KJADA93EWbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912148;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gbC2Yjzo0gOQxQREkyb0MMkdR6Kdi9RqsdYUox6Euco=;
	b=xkcJ26lgAv1gUiVjsLm2uOJTyFor8HdANxPmrh/eWKGrGeG6B+gszLfeotnen0rd7PdB
	 Ymi7hdlb3f8a/LI7i0clh6k5maI7j3uTdl0l+eFcxT2g088q/RFCpBy+xmEK+BIaxNMyH
	 ODGKqGIkMduJJQPhGGvQw7FXRYDF4Nt6iLIWrFPxDda8AE3mxcvrdQvY12K128iTLc7kb
	 CnbDLuoUbzqqadRL3XPSgqnqx0p/ilhBrOwg6q9PgxrGCDGf28rpascWt01x1Q6e1D6Ln
	 DLG7gDh1ATlfg6Wi6VT6MTXmh9IxZjLlomaDNS6rh6ZPL/RcLaIgM0PixadsHs774CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="0ywD/yGK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08147606A331;
	Thu, 10 Dec 2026 14:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0ywD/yGK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C72E1F00A07;
	Thu, 10 Dec 2026 14:15:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912147;
	bh=gbC2Yjzo0gOQxQREkyb0MMkdR6Kdi9RqsdYUox6Euco=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0ywD/yGK1lAio9NSsa7g95Nik+v5whIxgPakYINGWrLkrP7vDmAbH/AhHcF26Y39g
	 D3UvQzf3QjqgrsZI92ihJW/caBjRQMOjj3TVzeMa73w2KejpZLZSB90YUyhl/dEZRC
	 2UEX24rpOcPOAIgPWd//1K1OrNsImN2WO/Y9quag=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 211/588] netfilter: synproxy: prevent unbounded recursion in transmit path
Date: Thu, 10 Dec 2026 14:34:43 +0100
Message-ID: <20261210134037.544215449@linuxfoundation.org>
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

From: Fernando Fernandez Mancera <fmancera@suse.de>

[ Upstream commit 62d0ccd038ec03544d10da71ce8115a252ca9d88 ]

Packets generated at synproxy_send_tcp() and synproxy_send_tcp_ipv6()
are handled by ip_local_out() and ip6_local_out) which traverse
LOCAL_OUT and POST_ROUTING. As SYNPROXY hooks are registered on
POST_ROUTING, a payload mangling rule at OUTPUT with priority raw can
rewrite the generated ACK to SYN|ACK before conntrack sees it.

This leaves the conntrack state in SYN_RECV state and synproxy sends two
more ACKs repeating the cycle until the IRQ stack guard page is hit:

  BUG: IRQ stack guard page was hit
  Oops: stack guard page: 0000 [#1] SMP NOPTI
   synproxy_send_tcp
   ipv4_synproxy_hook
   nf_hook_slow
   ip_output
   ipv4_synproxy_hook
   ...

Fix this by applying the per-CPU xmit recursion limit. Note that this
cannot be triggered with iptables as it is not possible to modify the
TCP flags from raw priority.

Fixes: ad49d86e07a4 ("netfilter: nf_tables: Add synproxy support")
Signed-off-by: Fernando Fernandez Mancera <fmancera@suse.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/nf_synproxy_core.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/net/netfilter/nf_synproxy_core.c b/net/netfilter/nf_synproxy_core.c
index 309bee4e1ed65..3da11279cd100 100644
--- a/net/netfilter/nf_synproxy_core.c
+++ b/net/netfilter/nf_synproxy_core.c
@@ -20,6 +20,7 @@
 #include <net/netfilter/nf_conntrack_synproxy.h>
 #include <net/netfilter/nf_conntrack_zones.h>
 #include <net/netfilter/nf_synproxy.h>
+#include <net/netfilter/nf_recursion.h>
 
 static DEFINE_MUTEX(synproxy_mutex);
 
@@ -438,7 +439,16 @@ synproxy_send_tcp(struct net *net,
 		nf_conntrack_get(nfct);
 	}
 
+	local_bh_disable();
+	if (nf_dev_xmit_recursion()) {
+		local_bh_enable();
+		goto free_nskb;
+	}
+
+	nf_dev_xmit_recursion_inc();
 	ip_local_out(net, nskb->sk, nskb);
+	nf_dev_xmit_recursion_dec();
+	local_bh_enable();
 	return;
 
 free_nskb:
@@ -857,7 +867,16 @@ synproxy_send_tcp_ipv6(struct net *net,
 		nf_conntrack_get(nfct);
 	}
 
+	local_bh_disable();
+	if (nf_dev_xmit_recursion()) {
+		local_bh_enable();
+		goto free_nskb;
+	}
+
+	nf_dev_xmit_recursion_inc();
 	ip6_local_out(net, nskb->sk, nskb);
+	nf_dev_xmit_recursion_dec();
+	local_bh_enable();
 	return;
 
 free_nskb:
-- 
2.53.0



