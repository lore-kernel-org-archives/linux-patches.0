Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914421;
	b=QRZKhe63JlKq4mW8Mu6LS4vqhoG3USizng1iTQCJ9ElROx5Wdv+6uJ0fTvjJN39z0BDG
	 vCZQRgHaA43E90KbsOW5U1uAPubxxXQSpFH9f+sD2inQjxH5zZ/dr0YJFLWQraVD02EO8
	 GyPSX7WEmZ+rjWelMe3GBWLbX1YPm5Vjm++WGv7erY4eFMVOERLXWMrptZpYeMkHgY08J
	 11f6GwoE22rCnnKOWLaTK4m+2z16i3TOpk1xLB1JkCvqlOx9jfYWsw+gqOHFvT78TGpF0
	 qR52/ujKScmScrZIWXRKINiu+bKm+gk1VlW0fjM8+2ipnHdpvD5U98Syu/OWjnTiQ0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=g7JtfXd+0Ine0ntzFLx2Ygax3R7jHUmgQOKELGlU44I=;
	b=u8BGUppyWkt0rTDaxuRV7FKvpA0OboWdrMFS5ubcbseW1HSqpI4B/ov158Db1uFuclfH
	 MI/AbnSv4pghj1Sa2IbqGDDXu9uXzthUcXI2Suooy4Ju4tb38vHTf/S9wYNFIxWeBylgv
	 506H3/u8vR5VL1x++rxeJ0wrYHotzo9BC9xLpg+4fJs5P55t1JWeEj7liETGWJJPgg57Z
	 hlSgP6alEMEY6tDuQ+9oO7pljzb+44i0oL1GalGXsbmQZJXwkPlL31K3luvqmE/HFFX6X
	 +qy+xfInLHcVw3W3bktyw0rQS13rnJGvhvH77z8BhiKj/uD0hJ8f10uvtMObVNInyCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RmU2jNtq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE1E4606A31D;
	Thu, 10 Dec 2026 14:53:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=RmU2jNtq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C80F1F00936;
	Thu, 10 Dec 2026 14:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914421;
	bh=g7JtfXd+0Ine0ntzFLx2Ygax3R7jHUmgQOKELGlU44I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RmU2jNtqh4QJww+7DN2wuZYI1bfM1GQQdN6T0/LxCp4ex5hKN+8hDhqZP/9AlaEHl
	 X3tgTd9C7EdSMeQL0r20KxG/y28U1X5013bdeXYbnSO878ShzBQiWd6lBdOZcJDdG+
	 dRaiyCJbH1l3z/LtvPaQG6+yi8KAWyVFM1HAdgns=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 225/592] netfilter: synproxy: prevent unbounded recursion in transmit path
Date: Thu, 10 Dec 2026 14:34:56 +0100
Message-ID: <20261210134038.176698274@linuxfoundation.org>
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



