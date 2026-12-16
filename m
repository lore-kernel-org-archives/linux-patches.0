Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436629;
	b=NtofLK8ovrA1jGg4ZDEczE/y05uPcWqnPY0BEkQR9ZY7s3Y2oER3uZIZpv1XXcfW4hbR
	 3JzYuxvoKDNwvt671gh3spgvbQO7vZZ0+h278BjdXolpP//7kIj+pXcvRjOSu5hiv9Epr
	 6/YBy+61aCljhSL59t/5F68e0YzNdYoCocjSn6n9UaC/A5Xj7gRE/TPAH8rKDwizH949h
	 tfSwIZRlgEnU5yHQc6KiozEL5/euBwkeZpFlMhu/7mzLgbl9ZLrqTAY4aZ9PYxwS15G1Y
	 fcEspR4pxGIh9ACFKL5xKCVW4i0urMUO1add8TGKaXYf4ufZO9V44CXRr9cxqb/3CHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KUW9RM9VyRW5Wz5lMCi0Tq30L83hOGb6AOVq8zpWg2M=;
	b=4EmOdpXmmNCQpl/L+vAXWlPPowp4O7W1KDBeU8dMC74dP57IZMItR8ci30/uF+bWvnKb
	 GCHrDBpsjYY4tyokvaHmu36JwCTQV4z2DiIVlFxeVOT+veeZ92GuAZ5Nz8kThujwCTtO1
	 p306z6LoXVbuOJRNqBcO9czNxBNAmfx0CTB5jVBA7kRsJ3vZabtupaCKOVgAil/tL7v7+
	 6OC68NV79jXXsKeawkcRhZBeJXZe9joxi/X6iV/iN7wzG6PnPgvTov4FOzhPvrkJ1KXzJ
	 4x1PC/ozGV2EM5PrLC9wlc8IlaZFm8s+R2IBtDy6SzvyQ/bXsijLMUv6PCBLAN5BEUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1xla5kZe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9272B606A31D;
	Wed, 16 Dec 2026 15:57:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1xla5kZe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72981F00936;
	Wed, 16 Dec 2026 15:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436629;
	bh=KUW9RM9VyRW5Wz5lMCi0Tq30L83hOGb6AOVq8zpWg2M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1xla5kZeFrDdai4DDFiHsDoxiXfI+pVZIJSF+m9dw0T+UazpmggWDVSoHnQJGu1Zc
	 L89WgMQkZ2BSmkDYqt/nLAIkD9hLqTM7N7xmfLlHwueRF7FdtkAPkXMrIoBA9BQ96t
	 HBSB8jzHEP0NB9/yoR/bg6NcGMFmOStB9MJjtk30=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Bannister <kernel@cbannister.uk>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1124/1124] rtnetlink: look the device up under RTNL in full rtnl_getlink() requests
Date: Wed, 16 Dec 2026 15:54:25 +0100
Message-ID: <20261216145411.039554075@linuxfoundation.org>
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

From: Chris Bannister <kernel@cbannister.uk>

[ Upstream commit 6bdcf4b4e99daa87108245eaf5b37b80497ac037 ]

Until commit e896e5c0734b ("rtnetlink: do not acquire RTNL in
rtnl_getlink() with RTEXT_FILTER_NAME_ONLY"), rtnetlink_rcv_msg()
held RTNL around the whole of rtnl_getlink(), so the device lookup
in the target netns and rtnl_fill_ifinfo() shared one RTNL critical
section. Unregistering a device, renaming it and moving it to another
netns all require RTNL, so a successful reply always described the
device that the requested ifindex or name resolved to in the target
netns at the time the reply was built.

That commit made the handler run without RTNL and moved the
lookup, for every request, into an RCU section that ends before
rtnl_lock(). A request without RTEXT_FILTER_NAME_ONLY now sleeps on
RTNL holding only a reference to the device. That commit checked
nothing once it owned the lock. Commit f3c496105472 ("rtnetlink:
use dev_isalive() in rtnl_getlink()") then added dev_isalive()
there, since renamed netif_is_alive(), which tests reg_state alone.
__dev_change_net_namespace() leaves reg_state at NETREG_REGISTERED,
so when the device was moved to another netns in the meantime, the
reply is built for a device that is no longer in the target netns. It
carries the ifindex and name the device has in its new netns, along
with its addresses, statistics and remaining attributes, and the link
netnsids are computed against the requester's netns. In the same way,
a request by name can be answered with a device that was renamed while
the request waited and no longer has that name. The rename case was
found by reading the code and has not been reproduced.

Do the lookup under RTNL again whenever the reply is built under RTNL,
which restores the previous guarantee for every reply built under RTNL
without enumerating what may have changed across the lock. The RCU
lookup and the device reference remain for RTEXT_FILTER_NAME_ONLY
requests, which are the ones that avoid RTNL, and the reference is
dropped as soon as the reply is filled.

This makes the netif_is_alive() check unnecessary: a device found in
the netns tables under RTNL is registered, since
unregister_netdevice_many_notify() unlists a device before it marks
it NETREG_UNREGISTERING, without releasing RTNL in between.

A RTEXT_FILTER_NAME_ONLY reply that is built without RTNL still comes
from a device that can be moved or renamed after the lookup, and this
patch does not change that. It does change a name-only request that
falls back to RTNL after -EMSGSIZE: the retry looks the device up again
like any other locked request, so it describes the device that the
ifindex or name resolves to at that point, or returns -ENODEV.

The netns case was discovered by an AI code review agent reading the
series that contains e896e5c0734b, and was then reproduced on
unmodified kernel.org builds in a VM, with no kernel change and no
error injection. The reproducer sends RTM_GETLINK by name in one
netns while a dummy device moves between that netns and another, and
counts successful replies that carry the ifindex the device has in the
other netns. It counted 6 such replies in 5,000 iterations on
the regressing commit and none in 5,000 on its parent. The
reproducer is at [1].

Testing: on v7.4-rc4 the reproducer counted 47 such replies in 20,000
iterations, and none in 20,000 with this series applied, with the same
config, host and binary. A build of the series with lockdep,
PROVE_RCU, KASAN and DEBUG_ATOMIC_SLEEP ran the same reproducers with
no lockdep, KASAN, RCU or might-sleep report and stayed untainted. The
selftest added in 3/3 failed in each of 20 runs on the regressing
commit and on v7.4-rc4, and passed in each of 20 runs with this series
applied. No other kernel selftests were run.

AI assistance: the investigation, the reproducers, the fix, the
selftest and these commit messages were produced by AI tools directed
by the submitter: Claude Opus 5.5, Claude Fable 5.2 and Claude Sonnet
5.5 (Anthropic), and OpenAI gpt-6.2-sol and gpt-6.2-astra via Codex.
Claude Fable 5.2 found this bug in its review of the series and
designed the fix, and gpt-6.2-astra reviewed it.

I read rtnl_getlink() and __dev_change_net_namespace(), reproduced the
regression on a bare-metal machine with a separate C reproducer, and
reviewed this patch.

Link: https://github.com/zariel/linux-rtnetlink-getlink-regressions/tree/main/nlrace/go-netns [1]
Fixes: e896e5c0734b ("rtnetlink: do not acquire RTNL in rtnl_getlink() with RTEXT_FILTER_NAME_ONLY")
Cc: stable@vger.kernel.org
Closes: https://lore.kernel.org/all/20261129215752.251291-1-kernel@cbannister.uk/
Signed-off-by: Chris Bannister <kernel@cbannister.uk>
Link: https://patch.msgid.link/20261129223628.2167924-2-kernel@cbannister.uk
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/rtnetlink.c |   41 +++++++++++++++++++++++++----------------
 1 file changed, 25 insertions(+), 16 deletions(-)

--- a/net/core/rtnetlink.c
+++ b/net/core/rtnetlink.c
@@ -4288,9 +4288,9 @@ static int rtnl_getlink(struct sk_buff *
 	struct net *net = sock_net(skb->sk);
 	struct nlattr *tb[IFLA_MAX + 1];
 	netdevice_tracker dev_tracker;
-	struct net_device *dev = NULL;
 	struct net *tgt_net = net;
 	u32 ext_filter_mask = 0;
+	struct net_device *dev;
 	struct ifinfomsg *ifm;
 	struct sk_buff *nskb;
 	int netnsid = -1;
@@ -4316,29 +4316,25 @@ static int rtnl_getlink(struct sk_buff *
 		ext_filter_mask = nla_get_u32(tb[IFLA_EXT_MASK]);
 
 	ifm = nlmsg_data(nlh);
-	rcu_read_lock();
-	if (ifm->ifi_index > 0) {
-		dev = dev_get_by_index_rcu(tgt_net, ifm->ifi_index);
-	} else if (tb[IFLA_IFNAME] || tb[IFLA_ALT_IFNAME]) {
-		dev = rtnl_dev_get_rcu(tgt_net, tb);
-	} else {
-		rcu_read_unlock();
+	if (ifm->ifi_index <= 0 && !tb[IFLA_IFNAME] && !tb[IFLA_ALT_IFNAME]) {
 		err = -EINVAL;
 		goto out;
 	}
-	netdev_hold(dev, &dev_tracker, GFP_ATOMIC);
-	rcu_read_unlock();
-
-	err = -ENODEV;
-	if (dev == NULL)
-		goto out;
 
 	need_rtnl = !(ext_filter_mask & RTEXT_FILTER_NAME_ONLY);
 
 retry:
 	if (need_rtnl) {
+		/* Look the device up under the lock the reply is built under:
+		 * RTNL keeps it registered in tgt_net, with the requested
+		 * ifindex or name, until the reply is complete.
+		 */
 		rtnl_lock();
-		if (!netif_is_alive(dev)) {
+		if (ifm->ifi_index > 0)
+			dev = __dev_get_by_index(tgt_net, ifm->ifi_index);
+		else
+			dev = rtnl_dev_get(tgt_net, tb);
+		if (!dev) {
 			err = -ENODEV;
 			nskb = NULL;
 			goto unlock;
@@ -4350,6 +4346,18 @@ retry:
 		 * already report carrier on, even if it doesn't work yet.
 		 */
 		linkwatch_sync_dev(dev);
+	} else {
+		rcu_read_lock();
+		if (ifm->ifi_index > 0)
+			dev = dev_get_by_index_rcu(tgt_net, ifm->ifi_index);
+		else
+			dev = rtnl_dev_get_rcu(tgt_net, tb);
+		netdev_hold(dev, &dev_tracker, GFP_ATOMIC);
+		rcu_read_unlock();
+		if (!dev) {
+			err = -ENODEV;
+			goto out;
+		}
 	}
 
 	err = -ENOBUFS;
@@ -4359,6 +4367,8 @@ retry:
 				       RTM_NEWLINK, NETLINK_CB(skb).portid,
 				       nlh->nlmsg_seq, 0, 0, ext_filter_mask,
 				       0, NULL, 0, netnsid, GFP_KERNEL);
+	if (!need_rtnl)
+		netdev_put(dev, &dev_tracker);
 
 unlock:
 	if (need_rtnl)
@@ -4379,7 +4389,6 @@ unlock:
 		err = rtnl_unicast(nskb, net, NETLINK_CB(skb).portid);
 	}
 out:
-	netdev_put(dev, &dev_tracker);
 	if (netnsid >= 0)
 		put_net(tgt_net);
 


