Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910779;
	b=QTX8TiXrrz1WnGP97s3st0g4CzZWyFmq6BVbmALWHLJNEOtPKCX/6t+kmesfvVTGyjtr
	 V/3n9IWcHTVAhjB1EIFXTgEzz8KuIcXvAzoRFpMXvylgQPBAYoZDTg7FB1rrDmNVidhkH
	 BKL92FGZxFgRKS70RRrwfngbSYlf2TZoLqsaKjcRgrBGi+Bm3zsvag8XVowtYWj6yJBqd
	 1gt2s7Mj1iPbcR1sgOL9XN6yglj9DkK6Hm2G/fXM6/S4KDpk/8KXUahQit+632ad1hj6+
	 cCSKzPYzP52UDMR7XOsDvO7bX51xy7xEyzstulR1eyiGGfDSYbx8X/UP6hds5TcfvYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YYkpii151Swhr6HPRv8eg1iG6Ii9eD5FThemqJ0/HwQ=;
	b=tZFeaBdQ2LEVjmmqDUk1My2Gd2EfN36FuWb2C3/NIuPOkGuj4uoH9R0pta5HNtN2tMBu
	 xznYdqX13zaPudQPXuOEvrQ+6DtaCaXxsan74q7eA0aV56iSxMe4jpGfITVnt4ATDvf2f
	 afkg+cRPv0TytR1KrMJKuIUG5CV9713/yY4PZmO5U7aFxWjdopo+wPWF/5Qe58nSgGxjO
	 c46QyD5HwEx1IZDW5aUkljuLuWQeo0gsoTCaPIqpyg80uPLsHQs3Xyb+BE4ssOVYFodG+
	 BnWytoHZwHUmbR90lVpHO24/RW6y0DlI4KFro/NBywecv3ROhWyJeyFNWQhAeVaT/rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nbV1a2xE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5DC606A31A;
	Thu, 10 Dec 2026 13:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nbV1a2xE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63BAB1F00936;
	Thu, 10 Dec 2026 13:52:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910778;
	bh=YYkpii151Swhr6HPRv8eg1iG6Ii9eD5FThemqJ0/HwQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nbV1a2xE5WXW7qFzG6ZWmKQl5O2cjw0RxEAIViHdcNs04EIC2VeHNx+Sfd545mI7f
	 4l+9u2M6t1fD3LPLWoOE/Hd3YtNvUQF304Zdvs+Rq3C1vomoVknblV4ewzfWJkctZE
	 7BSNC1dgKa/FMBb7J528rosFxfgqMgZKD2a3Wn0M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fernando Fernandez Mancera <fmancera@suse.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 233/509] netfilter: synproxy: prevent unbounded recursion in transmit path
Date: Thu, 10 Dec 2026 14:36:20 +0100
Message-ID: <20261210134029.547917508@linuxfoundation.org>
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
index 37f88702980a6..695c08705ae1c 100644
--- a/net/netfilter/nf_synproxy_core.c
+++ b/net/netfilter/nf_synproxy_core.c
@@ -21,6 +21,7 @@
 #include <net/netfilter/nf_conntrack_synproxy.h>
 #include <net/netfilter/nf_conntrack_zones.h>
 #include <net/netfilter/nf_synproxy.h>
+#include <net/netfilter/nf_recursion.h>
 
 static DEFINE_MUTEX(synproxy_mutex);
 
@@ -439,7 +440,16 @@ synproxy_send_tcp(struct net *net,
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
@@ -858,7 +868,16 @@ synproxy_send_tcp_ipv6(struct net *net,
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



