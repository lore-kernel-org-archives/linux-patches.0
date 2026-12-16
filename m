Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443430;
	b=qqB/ffhtKgw+v3wV7ZgqJdKaF2U+6A+AWr/JOl+fXV3S5DQUsod2YN21R2kRgcLcK30s
	 Jl0C4pmkvDStE6mrDtxtLOVrAEB8fShNsx5xfI/d6GGS1Q4BLj53GPGqfXDTVzx55/23Y
	 L+pSXRKw6YgzfxJplBq0hhziBtCz3MkaCDM1MVfRAYQNL8HqSHzKr2Z9L0fAglsz6URJC
	 2LoUvGlbqJV/FrK6/dAzMWrGiQ4wA7qfSMOEeWNV076CXyRKXcwIp3dIzj5VbDOh7mtKW
	 n5VdCi80jCjyu3fNkZ6MsRd/FDZBzrW6AHaeBdaYcGQUUOZ1zuOtwpXXoIE68osLUaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443430;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K5b9wS2TKhbItW8QPrJF7MBuoMD6UZBv975XPCaGDl4=;
	b=boQ+eQz/G3bzhfjTYzMeLrT/1IVkZazy29z2IRdb/ObJy1WmKHFlHyKhRJ80bpFMs+H8
	 ReYmHRjkW2T0VzjqJ5VBUakunRMZONQYq+mA0QwlHP+PXISZRTsAOyre2D16lbqnq6M0W
	 JJIoARx5WL2DoU1PlXr85BtubMRxSDt+K1iUi950WI92PT45bBpFJDkfpJ1mCB6dowB/9
	 GFrHeSNuqS1rbrjrtcTIpohkVto5m953pF58f4Hl5+7K11VI6bD8nTwRe40d7zagjAf6V
	 jUgjZZBAS96Jj/ivjIPIM4mnxPyEy8CyM4AhMyUoLc2xH9OhQi/7ss+0ds8moeW7tYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="raz/YpnG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3DDF606A327;
	Wed, 16 Dec 2026 17:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=raz/YpnG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EAFE1F00936;
	Wed, 16 Dec 2026 17:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443430;
	bh=K5b9wS2TKhbItW8QPrJF7MBuoMD6UZBv975XPCaGDl4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=raz/YpnGZhePbka/3VrWLUiTPDOM6NOVnkQ2vRHhnyeLODuv0qBcErswrVFEd+yV+
	 fk68nIUCtGEEhtphIYw4LAW3NuYptmZAIocxaJZ+3SYY8cNE2bQxQWto5aKbdWxX14
	 oc4Z8YB/ftF7Ln9lHpTpLj5IUgdNL8kxRdhD46lI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 383/631] netfilter: synproxy: prevent unbounded recursion in transmit path
Date: Wed, 16 Dec 2026 15:49:19 +0100
Message-ID: <20261216145304.228007179@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
[ sashal: Replaced missing recursion helpers with a SYNPROXY-private per-CPU counter shared by IPv4 and IPv6. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/nf_synproxy_core.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/net/netfilter/nf_synproxy_core.c b/net/netfilter/nf_synproxy_core.c
index 5dd97d60e2c38..ac7f25e534a10 100644
--- a/net/netfilter/nf_synproxy_core.c
+++ b/net/netfilter/nf_synproxy_core.c
@@ -21,6 +21,9 @@
 #include <net/netfilter/nf_conntrack_zones.h>
 #include <net/netfilter/nf_synproxy.h>
 
+#define NF_RECURSION_LIMIT	2
+
+static DEFINE_PER_CPU(u8, synproxy_recursion);
 static DEFINE_MUTEX(synproxy_mutex);
 
 unsigned int synproxy_net_id;
@@ -438,7 +441,16 @@ synproxy_send_tcp(struct net *net,
 		nf_conntrack_get(nfct);
 	}
 
+	local_bh_disable();
+	if (unlikely(__this_cpu_read(synproxy_recursion) > NF_RECURSION_LIMIT)) {
+		local_bh_enable();
+		goto free_nskb;
+	}
+
+	__this_cpu_inc(synproxy_recursion);
 	ip_local_out(net, nskb->sk, nskb);
+	__this_cpu_dec(synproxy_recursion);
+	local_bh_enable();
 	return;
 
 free_nskb:
@@ -863,7 +875,16 @@ synproxy_send_tcp_ipv6(struct net *net,
 		nf_conntrack_get(nfct);
 	}
 
+	local_bh_disable();
+	if (unlikely(__this_cpu_read(synproxy_recursion) > NF_RECURSION_LIMIT)) {
+		local_bh_enable();
+		goto free_nskb;
+	}
+
+	__this_cpu_inc(synproxy_recursion);
 	ip6_local_out(net, nskb->sk, nskb);
+	__this_cpu_dec(synproxy_recursion);
+	local_bh_enable();
 	return;
 
 free_nskb:
-- 
2.53.0



