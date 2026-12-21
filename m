Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869274;
	b=1tyLHqwYtT1+idMZi+UuAQIQWKBO6QbDC2ItrZrE+RSK+Xi5JnoIiHHGSoaAYbD6ZlIA
	 xqU6MogqDxSO7s5bQ/7t36eCM/ZE5Akz3oECXv/2dWkiqrtqaI9unzRZFHyJ21tT3GLEB
	 9UEoJwt3JVy+W4D22+zAv2enVuZosBEMyBTP5ughQoTmtnUCvZGRSmPftEGe7cYdQVMff
	 PyUkEYIAgrYQY6CftuSTBCHfTDuY+L+xO8fqOEwvZPaRW1bv0iAYoJJ8k5pcXa1cJDPuM
	 ggq121BNrPnle7EcCDI3FDTVM0ZQrzOYQ8cPxJjTIG+Jh2sfuOdUrqNgezUQOgvzMWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869274;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ha5QLczA6ZtSBuU+wQtQ/pfdz0y8DPIEpiVLsPouugQ=;
	b=489FvMA2uDmJYiZE+KMFh7AOrD4EaTpXxbEN3/lx8qQ11JKVwVFksRLVNhKJTUMcWGgp
	 3NQp7qXIipe6easo9QAd/91zLVxoIWbIpwcEwOKH0R0ivHscYsBWYQ9cr5ab30jY/bWsI
	 /UbvIndOPEk6DbWXvQz1Ye+wNZv5F0EtwRjYUa1Zr+1Hwekq77SUbXo6l0BuWSr5DXPAL
	 vYo9IibbsEKzvUzCI4/nwWLkKlm4joKc4bOQD0eSWiENgwxhGct7jIjkCZ1JItme5coEA
	 kleZ+A5AEDgC6VTbx2trb65fRZVMfUpLrpsNp39migPWMNEPlWS7HZbG0NxQQJU3o0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oAMLKzhk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C51E0606A31A;
	Mon, 21 Dec 2026 16:07:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oAMLKzhk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2E9BB1F000D9;
	Mon, 21 Dec 2026 16:07:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869274;
	bh=Ha5QLczA6ZtSBuU+wQtQ/pfdz0y8DPIEpiVLsPouugQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oAMLKzhkIakzdALoO3QAYrhVyuEGSsCW3A91B7TNUXExYcRz9l8USG5+F2c2y0UZ9
	 kSyDc2WdhX7hikDf7kTRzoW0cYn9nrzU8SnA+rfPepvSWYXDci5SoCrGSEqPDLhKj+
	 jzn8RdripeSgdF/dHGMxN3N/QQLi20cRQjMvyvkc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lkp@intel.com,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 332/359] tipc: fix incorrect initialization of replicast node counter
Date: Mon, 21 Dec 2026 16:53:52 +0100
Message-ID: <20261221155113.739749979@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Tung Nguyen <tung.quang.nguyen@est.tech>

[ Upstream commit 57f37cc793dcbf3dc40dd35493c128e2577eadd2 ]

The TIPC name table uses rc_dests to track the number of nodes
available for replicast transmission. This counter is used to decide
whether to use broadcast or replicast links when sending bulk messages.

However, code inspection revealed a race between tipc_net_finalize(),
which initializes rc_dests, and tipc_named_node_up(), which
increments it, as illustrated below:

Thread 1 (tipc_net_finalize) | Thread 2 (tipc_named_node_up)
                             | ...
                             | nt->rc_dests++;
...                          |
 tipc_named_reinit()         |
   nt->rc_dests = 0;         |

If tipc_named_reinit() (Thread 1) executes after nt->rc_dests++
(Thread 2), the counter will be reset to zero. As a result, two
unexpected behaviors can occur:

1. User publications are sent via the broadcast link instead of the
   replicast link:

   tipc_sk_publish()
    tipc_nametbl_publish()
     tipc_node_broadcast()
      if (!rc_dests && tipc_bcast_get_mode(net) != BCLINK_MODE_RCAST)
       tipc_bcast_xmit()

2. nt->rc_dests can underflow to -1 when the node goes down. As a
   result, publications are sent via the replicast link even though no
   replicast nodes are available:

   tipc_publ_notify()
    nt->rc_dests--;

Fix this issue by removing initialization of nt->rc_dests in
tipc_named_reinit().

Fixes: cad2929dc432 ("tipc: update a binding service via broadcast")
Cc: lkp@intel.com
Signed-off-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/20261214015608.87129-1-tung.quang.nguyen@est.tech
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/name_distr.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/net/tipc/name_distr.c b/net/tipc/name_distr.c
index ba4f4906e13b7..1dfe8475a75dc 100644
--- a/net/tipc/name_distr.c
+++ b/net/tipc/name_distr.c
@@ -415,6 +415,5 @@ void tipc_named_reinit(struct net *net)
 		p->sk.node = self;
 	list_for_each_entry_rcu(p, &nt->cluster_scope, binding_node)
 		p->sk.node = self;
-	nt->rc_dests = 0;
 	spin_unlock_bh(&tn->nametbl_lock);
 }
-- 
2.53.0



