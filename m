Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436970;
	b=aDeTCXT88+CkL0ECOBW97iPDm2gPKaNO5dQNRoP+NETN/ZAu3/DJimwxcwDqSG6WF7ws
	 aKcnfgaXD5TNo4veCWNK2V0p24nVUmHHl6SAiJKD03odzMkyW7iOjeW01me4nTXfx9lV8
	 AJw55Ozo4DW77B6JwCgTgd0R5FZOR5Wu2yEAyLb321UWFUhjkCoyjdBCB/SkMCHn56JdL
	 jscvmT7ZLr+LWZdRD2jIBFJbQ//9dYXZwykHvwtDEPyrttWPA9qzegX7NgXRwzvRde3ix
	 p8BHWltqFVLysWPok+TMt97lmwGQOw3n6xM0J5Te0k0ZTwemTqdMuvElP6L/GnMPNGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436970;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=a4/TpYdTBSgA5MtmQaj4wWi4AYd8BgXIgywBdqnWrEc=;
	b=FPExWmsobpFB0DyWMljEoEnCXDLCE/EW+6JmQ+4qstMP8JQ2wpu5/23v+0cH70IIfI7E
	 3ncml+WLLsZOjewOAFoylLnVym3g4TORU+TzqMXmkBIrK3Xor++6+W3T6NOlJGv9g83dt
	 mgb1xxNL3U5k8aygRNIWoEiRsz1a0C+YeDZvC1TMFF3/NFTNMr0rCDMtpjop87wGxXO26
	 Jh5+9DJ8CxnYpxREdu3dkngjD2QQBiT3DCLJXrNvZ10SlO8bnjUAQTbUVrr3VYtB5fuK1
	 uPYxW/4sU7t+TKcOKOqBwDjfY4QVf1523VVBfUhwTPlkpT6uV3l64aIzChGZJgXFmZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ib55VO0F;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A0660A261B;
	Wed, 16 Dec 2026 16:02:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ib55VO0F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 708561F00936;
	Wed, 16 Dec 2026 16:02:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436970;
	bh=a4/TpYdTBSgA5MtmQaj4wWi4AYd8BgXIgywBdqnWrEc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ib55VO0FYOhMRYWZS1cZrReAWsZCY9FBdSU5zswUQqtwV9pQqutZCJbv8REyQTUVK
	 ov80xMVswo3ryPyI7W/5LWSIgJXHXgoJQPdYB+u5L1oZCyiyjTWjaWRxIRI1ODu/zW
	 BfB1uhvL2ZOGcnJzj9SkbnCyPoU3h1lQTuVL00tw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	Junyoung Jang <graypanda.inzag@gmail.com>,
	Florian Westphal <fw@strlen.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 123/986] netfilter: nfnetlink_queue: drain cleanup work on netns exit
Date: Wed, 16 Dec 2026 15:39:42 +0100
Message-ID: <20261216145332.550562951@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
index d8cfae6fb0393..d2b95060934b6 100644
--- a/net/netfilter/nfnetlink_queue.c
+++ b/net/netfilter/nfnetlink_queue.c
@@ -2151,9 +2151,17 @@ static void __net_exit nfnl_queue_net_exit(struct net *net)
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



