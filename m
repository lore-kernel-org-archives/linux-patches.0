Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870062;
	b=O6vZjEc702slu3Cl4oCgnvY2sZ9JR81RmI8q9N+grOfymhixJ35xDIHl11KXORl51JaB
	 UPxL3angSsQsBc8bgW5Wx8aJhdtpBWocsEIe+Z0mhh81cNOUQW7OvjAek1akCofR9vCdb
	 G0KZkPvLim3V4ReYWRZvbr8UO7DPj6ThmgoUUevsyNyYedarXP78lmjnrsQTc53W+vo9t
	 l0ons+rDI/DlGsAfXejYfHpGQ7Zv+TY4VbwnsSvx44VCssTtoe62k2tGWE5Us3Xde8Qhn
	 XuT7/NtBqmI9ahkS0BSf5r1lM91tbBussieZFho//TM9PTX0kbJ3GhmMgCMJuqa7xMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=x+3HKNNJ5MUsqctoG1OtBC37+T9qboR2mn2dum3ro0M=;
	b=VutkPz+N7oN7dti+LmfBOGEURISMQHw0NxvmDxfQNTY7ZDOUSJ/J3qnsZXQ6QwKaWKvp
	 DW8ngB/45NCAWcRtZhuUFEv6mUTqA/otkQ0r0VOSiPUIldaYXjh/DEqOyXyxBETV7JZAA
	 x67re4CUZC/z/4r883khuzQWKGAWAC7j9CRm6/4vij5sAprRb0TkU3DgA3uPZqL50y1Lk
	 +Ydn/3NU+RtfBEqLzumN7cnR/fMv35YYCvjEKVaIMlbCldTxZn29PjPgMAHRomP+KgU0/
	 9S+1bYTcPE5Xxq29rFfe2F/19nrY9KlJrByWTav876iCwuLgiu/8Gf4+g6jxQbA2i8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WpEOrr7t;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D485606A31A;
	Mon, 21 Dec 2026 16:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WpEOrr7t
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D01C01F000D9;
	Mon, 21 Dec 2026 16:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870062;
	bh=x+3HKNNJ5MUsqctoG1OtBC37+T9qboR2mn2dum3ro0M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WpEOrr7t2Zr3tvRDy4c5VSzhpbJ8VtMNCWpJWTzPcMJrBfDbDtXz00HHYYyPLjvw3
	 Xav6kOx+V7IaVt2J/VXuXh1SIRaKN2/b3e5E/ca6eJoYJxhUmMfqrHQ5zG3TRgT+1J
	 ArQTi9IDVSszTDAGr6VyyxhwiN2QaCceLtUKRgJE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	lkp@intel.com,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 287/336] tipc: fix incorrect initialization of replicast node counter
Date: Mon, 21 Dec 2026 16:53:48 +0100
Message-ID: <20261221155110.048436817@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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



