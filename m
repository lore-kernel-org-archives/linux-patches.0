Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440666;
	b=NcziRc0tn9+Z5nyX4UVIQdwkNCFxitLGpRVg82b1rdxbUiF/hicCBUiL5GR3moNG4n8B
	 ZoAJqmlgdN2BeCcIZ7x+3YalVIzuP4SZZc8CUsYtMCAQWYynnJ6nN2yrpY51GUPSgTS0S
	 YYvdLNATR0lW5wCbbaVQcwrJpDJIF4mQHXL0EL0QAxN24kLkqggZmkGBWm9noG7qPoqnP
	 /NiSYSvJk7F7j++JDrpw3Xw3RRiBy8gYTlM3DPc4wpEBZaZ7mQwef3C5FFMUvrnjqDrAm
	 riKFXhi1i/5zCsB+5YX+lwAucAfw8wTid8mS8hEofMVX3oIv66TgEzLCGW1BwtTwq5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440666;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZFvxDwMOWGqSVnz1L2Nt7FI62twi9wEtDaC4p+sSOsA=;
	b=TD/N6GnsXT/VCdCrK/T+KJR8c0U3yMEtSJhRvHGbA+TupLqeVfbRo6v1tequ46Rq9Y/X
	 4j5Hp2DNBb5gyhrH9FK4QcX+DzvUMT55Ziew6+VRkl8MGUwXSaU7LeWQJteUAUbNXJV1l
	 jS98c94Kk+pwZJ9FGFvtBi+Jsnxf8esLPMHA8BDxhF3V7Guxrt79Y6l/plPb1EyTcNnCx
	 5LwQn1+VmXIjb0bWDMAv3SwpDgR/uzjHY6rB+pq1O36hbKouS/wJWVbqID4w7IuGFd8ki
	 0DyL7G37fGfwTI7CHYoLvf/mjE6QjHv8eVBNySvYpB9UQNtJ041QAVVpRO6oPi8sLeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UhNzomgO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C333E606A322;
	Wed, 16 Dec 2026 17:04:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UhNzomgO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DBC811F01562;
	Wed, 16 Dec 2026 17:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440666;
	bh=ZFvxDwMOWGqSVnz1L2Nt7FI62twi9wEtDaC4p+sSOsA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UhNzomgOsDrubLKWt8fIjfpdD/i+7HyoyofMo8sbxmGfVXcuK1H1CHcAz2Jehd16A
	 awADmoCUoaNz+aPqnAwX1ihSF4lXOwBE/nPac9VzCADHd93IQSa4Nad7K4CjaI6T+W
	 IqF3GPYWmIyswKcjPjRyHlIXYAHpCBwdHafHqmlc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	Junyoung Jang <graypanda.inzag@gmail.com>,
	Florian Westphal <fw@strlen.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 151/747] netfilter: nfnetlink_queue: drain cleanup work on netns exit
Date: Wed, 16 Dec 2026 15:43:41 +0100
Message-ID: <20261216145309.750953013@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Junyoung Jang <graypanda.inzag@gmail.com>

[ Upstream commit 60c6d3f41fd2dc22e1782f2a1ba9cf1cd498cb1b ]

NETLINK_URELEASE unlinks an NFQUEUE instance and schedules its
destruction through queue_rcu_work(). The RCU callback queues
instance_destroy_work() on nfq_cleanup_wq. Queued entries retain
entry->state.net, but nf_queue_entry_get_refs() pins only their
sockets and network devices.

A migratable device can return to init_net as the old namespace exits.
cleanup_net() waits for the RCU callback but not the work it queued.
It can free the namespace before instance_destroy_work() calls
nfqnl_reinject(entry, NF_DROP), which dereferences the old state.net
in nf_hook_entries_head().

A reproducer on unmodified mainline with KASAN and lockdep enabled
reported:

  BUG: KASAN: slab-use-after-free in nfqnl_reinject
  Workqueue: nfq_workqueue instance_destroy_work

The free stack included cleanup_net(). The trigger used
initial-namespace CAP_NET_ADMIN and a migratable virtio-net device;
it required no kernel modification or fault injection.

Drain NFQUEUE cleanup in the pernet exit batch. rcu_barrier() waits
for pending RCU callbacks to enqueue their work; flush_workqueue()
then completes that work before cleanup_net() frees the namespace.
The batch hook avoids a barrier for each exiting namespace.

Fixes: 936206e3f6ff ("netfilter: nfnetlink_queue: make hash table per queue")
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
Reviewed-by: Florian Westphal <fw@strlen.de>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/netfilter/nfnetlink_queue.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/netfilter/nfnetlink_queue.c b/net/netfilter/nfnetlink_queue.c
index 1d827858155f9..589d57b6d2d19 100644
--- a/net/netfilter/nfnetlink_queue.c
+++ b/net/netfilter/nfnetlink_queue.c
@@ -1911,9 +1911,17 @@ static void __net_exit nfnl_queue_net_exit(struct net *net)
 		WARN_ON_ONCE(!hlist_empty(&q->instance_table[i]));
 }
 
+static void __net_exit nfnl_queue_net_exit_batch(struct list_head *net_exit_list)
+{
+	/* Wait for RCU callbacks to queue instance cleanup work. */
+	rcu_barrier();
+	flush_workqueue(nfq_cleanup_wq);
+}
+
 static struct pernet_operations nfnl_queue_net_ops = {
 	.init		= nfnl_queue_net_init,
 	.exit		= nfnl_queue_net_exit,
+	.exit_batch	= nfnl_queue_net_exit_batch,
 	.id		= &nfnl_queue_net_id,
 	.size		= sizeof(struct nfnl_queue_net),
 };
-- 
2.53.0



