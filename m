Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444164;
	b=JreoPUYNVfHkIC1fRJwMmzHF8ocucrkdJKylKhWsXhorIOOrKuvSXAZ28ZRjICJIu/tf
	 PnZ4xGX6dhKsAIDt9lr0qqOat/eP/YMUfJh/6Md18p3Omde11/yefUKnYcSLDUs0BZPWB
	 ZzgEQd+f1Xa2VfSjP7w5zPxItS8qsKepDVKrlX8kblYKnCKvnKCKt2PaMRjel4jyz7PwN
	 eO3lv1XT20qSuXWEXAQPR/lxwtCQlgKmltN+uFSTBsHzXd91HCkAwCsHpeqSa557te+SO
	 6bHyLne9Opo5YYbmFIht8mhIXWzgkqNA3wrQY1D1awWbWNRJEK736RTGnVxF3G30WZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444164;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zPimDV+zOyBsAg3kXjO9QSFoul9sz9JGBrKciQCAIV8=;
	b=fhQaHTEtWia1wm7ss1s56Vgj4mAKuBGZRxmb1AGm98scqdIe6+ea9Y9EWJUozoNIXAKg
	 pcqj5ip4yxrYYcCjqbT4lx0q+ntgzSS1oq3j7yl45BxFWDQVJGDqVVOTmr8fsr1bbcMSv
	 n7MAKR3Qc3xJpvbW7xFeXXGXqM1Tmfg1Tgu7qiNu+u+eKK3sJOdYGC4x7YXHL6kwPhVsh
	 eCKTgOkZt4IuA2qJk2sFBujUzodzJ+NEwlQBEa7avK3VdwFAdwUo87AaceaR9DNIheNak
	 y+Fgso8utSQyFvg3zHk6QzOBWU3+dv4y4Wb0Z2tDmSqHuI5XahCiVkCZrp98Rbrh8oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W1p0gJ+k;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D473606A31D;
	Wed, 16 Dec 2026 18:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W1p0gJ+k
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C082A1F00936;
	Wed, 16 Dec 2026 18:02:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444164;
	bh=zPimDV+zOyBsAg3kXjO9QSFoul9sz9JGBrKciQCAIV8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W1p0gJ+kY4or2WTdPc/O6WCT/rc+RoyPIJa6i2iAkO4x1xXA0dl6L++Iq60EANIn3
	 PRWCKGPp2miU3Uq8Y+qCxXFvclKY9M6+I134mAMHlK2XbnS+DO5A53/RU236qI29uW
	 RoGDySeTKnbjMSEF5wxZm10FREbfQ/satidvTCXE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 016/540] mptcp: pm: dont let listeners pin their netns
Date: Wed, 16 Dec 2026 15:44:33 +0100
Message-ID: <20261216145246.663378916@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 724ee40d2dda521f5d558e8905d2a5d503042602 ]

For a "signal" endpoint with a port, the in-kernel path manager creates a
listening MPTCP socket with sock_create_kern(). This socket is released
when the endpoint is deleted or, failing that, by pm_nl_exit_net() when the
network namespace is dismantled.

The MPTCP socket itself holds no reference on the namespace. But its first
subflow is created by mptcp_subflow_create_socket(), which always calls
sk_net_refcnt_upgrade(). So the namespace cannot be dismantled before
the listener is released, and the listener is not released before the
namespace is dismantled: unless somebody deletes the endpoint, both stay
around for ever once the last process of the namespace is gone.

  unshare -Urn sh -c 'ip link set lo up;
                      ip mptcp endpoint add 127.0.0.1 port 4321 signal'

leaks a namespace, with everything it contains, each time it is run. It
remains charged to the user's max_net_namespaces limit.

Only take the reference if the MPTCP socket has one. A listening TCP
socket has no timer of its own, and request sockets of a dead namespace are
taken care of by inet_twsk_purge().

The sockets cloned from that listener for incoming MP_JOIN requests do
need the reference, for their timers, but inherit sk_net_refcnt == 0. Take
it when they are created, with __sk_net_refcnt_upgrade(), from the
previous commit, as this is done in atomic context, and drop the
connection request if the namespace is already going away.

The TCP listener of such an endpoint is now a plain kernel socket, like
the MPTCP socket it belongs to: it is not counted in "sockets: used" in
/proc/net/sockstat any more, and its destruction is not broadcast to the
listeners of the SKNLGRP_INET*_TCP_DESTROY sock_diag groups.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
the command above, run 1000 times by an unprivileged user. Without this
patch, all the network namespaces were leaked:

  result: 1000 network namespaces made, 0 taken down, 1000 are left

Fixes: 1729cf186d8a ("mptcp: create the listening socket for new port")
Cc: stable@vger.kernel.org
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
[ Use __sk_net_refcnt_upgrade(), from the previous commit, instead of an
  open-coded copy of sk_net_refcnt_upgrade(), with maybe_get_net() like
  rds_tcp_tune(). Shorter comments, and describe the condition: any
  kernel msk. Commit message: how the issue was found, and its
  symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-8-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Used inline namespace reference and socket count updates in place of sk_net_refcnt_upgrade(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/subflow.c | 22 +++++++++++++++++++---
 1 file changed, 19 insertions(+), 3 deletions(-)

diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
index 28f7ecef16fe8..9d60c6689bd53 100644
--- a/net/mptcp/subflow.c
+++ b/net/mptcp/subflow.c
@@ -809,6 +809,19 @@ static struct sock *subflow_syn_recv_sock(const struct sock *sk,
 
 		tcp_rsk(req)->drop_req = false;
 
+		/* Children of a kernel listener need a netns ref for their timers */
+		if (unlikely(!child->sk_net_refcnt)) {
+			struct net *net = sock_net(child);
+
+			if (!maybe_get_net(net)) {
+				subflow_add_reset_reason(skb, MPTCP_RST_EUNSPEC);
+				goto dispose_child;
+			}
+			child->sk_net_refcnt = 1;
+			netns_tracker_alloc(net, &child->ns_tracker, GFP_ATOMIC);
+			sock_inuse_add(net, 1);
+		}
+
 		/* we need to fallback on ctx allocation failure and on pre-reqs
 		 * checking above. In the latter scenario we additionally need
 		 * to reset the context to non MPTCP status.
@@ -1694,10 +1707,13 @@ int mptcp_subflow_create_socket(struct sock *sk, unsigned short family,
 
 	/* kernel sockets do not by default acquire net ref, but TCP timer
 	 * needs it.
+	 * Not for a kernel msk, e.g. a PM listener: it would pin the netns.
 	 */
-	sf->sk->sk_net_refcnt = 1;
-	get_net_track(net, &sf->sk->ns_tracker, GFP_KERNEL);
-	sock_inuse_add(net, 1);
+	if (sk->sk_net_refcnt) {
+		sf->sk->sk_net_refcnt = 1;
+		get_net_track(net, &sf->sk->ns_tracker, GFP_KERNEL);
+		sock_inuse_add(net, 1);
+	}
 	err = tcp_set_ulp(sf->sk, "mptcp");
 	release_sock(sf->sk);
 
-- 
2.53.0



