Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869450;
	b=Kvk6i30SSP/laIII7L0GVv0akpojAZysscoE9G/xP/7VXaOJOXXamHjOUt+ZTE0HQq4D
	 wbnx5vWwG+rAhHMWAF5pPNB/MHv10J0rZQnI1xYvM36ZsvbJvL2wCwejTAbu+jK95jUeM
	 KejuoNhlvawNIamwxcpgz4T14pzsmIjA8Un6U/Pzk+OY0n15TVPosWQVJZTNdrx63Nxy3
	 2hOtcuLY2z7/+Iecw2WP81rUepLR0hc1meUUGE6XHrsN2rhQKaTuQnS7GjWq7AenNMk/Y
	 dQfwPV4E94Si33tTGKXk8ZwpJVeixLw4KW+kO47ir6zycShM0Ru9JXYJySNedaI8Aiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=CjS/ZVc/3xCDKNY657lgmCk7zFVw2N01xSNLoN01jGE=;
	b=LQQcwpexR3Wlqf+MgqvsYv5xbILQi99NqP0ZzabPq9S53mMuPTrChaNQ+A+AJZ4THaiK
	 qwV3bK+bkCHakuJoPoCiZCJAMBp3pXYbHwfG1F+BJJwrcyTO83RQN2cR9wOaNeBILru0R
	 9QSK11erqjycVJHFejTAVbNE34D50inEs+Op0H1V2LgsERdYCKt5WUP9OoUs2Wvajf5T1
	 rY4LrIM00tjZRr3IiS2u/vhKA36ftXwN+WSqXh2I8CoHabnpdQBQJg0IQwS2cnbRauBEN
	 OzLVDuqR6aBncq7SozJh6Aq1g7tTseQelQdpg4yOGwzh9cxz/rSS1KGZCvn68Z+SN0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NISxZ88x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94196606A31A;
	Mon, 21 Dec 2026 16:10:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NISxZ88x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2EBF1F000D9;
	Mon, 21 Dec 2026 16:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869450;
	bh=CjS/ZVc/3xCDKNY657lgmCk7zFVw2N01xSNLoN01jGE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NISxZ88xWDfwTJP2kfFsQ0OfUL9jrEORK2I8QXN5DyXT8b8CCw4vE4DloZznyowa+
	 2Uv0+Vqvje+7jUdgNx69N6PB131ZwgngAYtj+bLTGsr5zJVR8xEGlLB9w5Xfcuk3uJ
	 8F+7pqM9TNWltFoVMMttJFrwq8QxXnABNt+SMb1Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?=C3=96zg=C3=BCn=20K=C3=BCltekin?= <ozgunkultekin@gmail.com>,
	Ido Schimmel <idosch@nvidia.com>,
	Xuanqiang Luo <luoxuanqiang@kylinos.cn>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 042/336] ipmr: Fix use-after-free when resolving queued packets
Date: Mon, 21 Dec 2026 16:49:43 +0100
Message-ID: <20261221155104.304326181@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ido Schimmel <idosch@nvidia.com>

commit 091fd658d7b2db6de0536e994f9ad76f1dc40731 upstream.

UDP early demux attaches the socket's cached dst to the skb without
taking a reference. Such a dst is only valid in the current RCU
read-side critical section.

When a multicast packet does not match an MFC entry, ip_mr_input()
queues it (or a clone of it) on the unresolved queue of the (S, G) until
user space installs a matching entry or the unresolved entry expires. If
the socket is closed in the meantime, the dst is freed and when the
entry is later resolved the queued packets are forwarded with a dangling
dst, resulting in a use-after-free [1].

Unlike in ip6mr, the dst cannot simply be dropped before queueing the
packet as ip_mr_forward() uses it to identify looped back packets.

Fix by taking a reference on the dst before queueing the packet and drop
the packet if this fails. Do it before taking the unresolved queue lock
since it is a global lock and we want to avoid doing unnecessary work
while holding it. This also avoids creating an unresolved entry and
notifying user space about a packet that is going to be dropped.

[1]
BUG: KASAN: slab-use-after-free in skb_dst_force.isra.0 (include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327)
Write of size 4 at addr ffff88800b852080 by task d5-ipmr-noref/328

Call Trace:
<TASK>
[...]
skb_dst_force.isra.0 (include/linux/rcuref.h:87 include/net/dst.h:311 include/net/dst.h:327)
__sock_queue_rcv_skb (net/core/sock.c:512)
sock_queue_rcv_skb_reason (net/core/sock.c:535 net/core/sock.c:526)
ipmr_cache_report (include/net/sock.h:2553 net/ipv4/ipmr.c:1154)
ipmr_prepare_xmit (net/ipv4/ipmr.c:1949)
ipmr_queue_fwd_xmit.isra.0 (net/ipv4/ipmr.c:2016)
ip_mr_forward (net/ipv4/ipmr.c:2182)
ipmr_cache_resolve (net/ipv4/ipmr.c:1063)
ipmr_mfc_add (net/ipv4/ipmr.c:1341)
ip_mroute_setsockopt (net/ipv4/ipmr.c:1550)
[...]

Freed by task 0:
[...]
kmem_cache_free (include/linux/kasan.h:239 mm/slub.c:2780 mm/slub.c:6637 mm/slub.c:6764)
dst_destroy (net/core/dst.c:122)
rcu_do_batch (kernel/rcu/tree.c:2650)
rcu_core (kernel/rcu/tree.c:2919)
handle_softirqs (kernel/softirq.c:669)
[...]

Fixes: d24406c85d12 ("udp: call dst_hold_safe() in udp_sk_rx_set_dst()")
Cc: stable@vger.kernel.org
Reported-by: Özgün Kültekin <ozgunkultekin@gmail.com>
Signed-off-by: Ido Schimmel <idosch@nvidia.com>
Reviewed-by: Xuanqiang Luo <luoxuanqiang@kylinos.cn>
Link: https://patch.msgid.link/20261208070600.821420-1-idosch@nvidia.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/ipmr.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/ipv4/ipmr.c
+++ b/net/ipv4/ipmr.c
@@ -1159,6 +1159,11 @@ static int ipmr_cache_unresolved(struct
 	bool found = false;
 	int err;
 
+	if (!skb_dst_force(skb)) {
+		kfree_skb(skb);
+		return -EINVAL;
+	}
+
 	spin_lock_bh(&mfc_unres_lock);
 
 	if (!check_net(net)) {


