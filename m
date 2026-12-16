Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433238;
	b=FjG6zTt6G6R/Kazn8DN21yoiiJy9ACMiiuG8Clu9Yt8U3dWtmb4E09DzPtORg3Y25l9k
	 KsuQGy2uyNOKh/EI22Ox4psZ3D1aHjEYEqn5AXZreu4+8yNIJC7ef07ziwWJC5EWR91YI
	 GN8/LExo4zUJZ/epZC5ljzArASgXztHWx/QvpwvvUNunBeHPw3xO3iRS/fhTJU3CzLwY/
	 NVOn8QYIUTiNW+rNh04LPq1nTAo8UZm5ntU3NvIm8axAasJmAxN5plsbPRaZwpWMxYFGm
	 EdzjlWe/kU1C3m4+6jaOf5xIdafBYJLrzjRxYtjoHiMn5JBSE8MVqX8E5X2EptFgMkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433238;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xm88r8EhWVSU53MGk1JV8x+/JD+t4IUS5jM+c16OEtQ=;
	b=qyM+F3ZGtwgGU9NsgQq/mS5yWjNTI7D2oTnka8ask0kqEOHp3lTJoEh6MMvt2m23/PK4
	 zJ+oy34CgTOpsgH5PEooAUflNPHH70KIKMkzY8nHbwSTNMKyhq1aBsTGREGBwuYxg85a9
	 TsI1PYrRRLBbGn+Kv2V3jbUAD//EDcCMzb61UcAU29hDZuP+RuyFzVfINlqc0eb+B936J
	 nyHK3f9jSpRQeGYfnwTs4WDDW9kiOp/EHUw2Njvl8SaWVzYZF9TStQoWWw51bL0wTtsi7
	 sCgqHD0WysE93NXZUQ+vm9x9pwyzWw/N/K2gAFolL7hGPwzwa+ozUse5DeUiv1+V1PQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ZDVh/+md";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216C2606A31D;
	Wed, 16 Dec 2026 15:00:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZDVh/+md
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2A3551F00936;
	Wed, 16 Dec 2026 15:00:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433237;
	bh=xm88r8EhWVSU53MGk1JV8x+/JD+t4IUS5jM+c16OEtQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZDVh/+mdF55VuoGkmi9zMdJKCztqGA42UGyDg0cDfRB/8kaGsXCu5yasGrdTByOJ4
	 vCtYDPB26sGJ4YEWzkobAF3jZ3rXHKmFto2yLpwYclovwIcQ8o/UKV8K+Qmp1vr1su
	 AgSKi7okiDxYptUa6Em5es+BLkzRunUhJl+yMwhg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	Junyoung Jang <graypanda.inzag@gmail.com>,
	Florian Westphal <fw@strlen.de>,
	Pablo Neira Ayuso <pablo@netfilter.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0116/1124] netfilter: nfnetlink_queue: drain cleanup work on netns exit
Date: Wed, 16 Dec 2026 15:37:37 +0100
Message-ID: <20261216145345.519470413@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index 90eab03572b64..ec40bf5e94559 100644
--- a/net/netfilter/nfnetlink_queue.c
+++ b/net/netfilter/nfnetlink_queue.c
@@ -2164,9 +2164,17 @@ static void __net_exit nfnl_queue_net_exit(struct net *net)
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



