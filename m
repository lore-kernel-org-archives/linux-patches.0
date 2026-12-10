Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912298;
	b=kK71INFDLBc1Pse38fWw1iFl5vfGWupNlXg6QIDFpot5nEy0pq+Bgn3DF2hIpj9Tahwf
	 kyD64wl0U6tl72uLR/qJOJErz1BBcpN7aC80k/MXdl+QeVP8xZNhV3zn4T6s0EEgzzane
	 6PiBR2Khf4RSMwH95IIpYP8ieUwlCyjnRIj36ZYR0lnBmsl5S69D4V+0BZhxSqgv6en1F
	 1M1B+7dAOLYprjJQ6FDSpJSOaN8+cuVNS+8nJBjkhPDRODWBAB4/Dp32hXS9nJr8pb1AI
	 9YUG3fou1CMuCeWgXiuroM+bEnNR2ZQAVpc5BXw04OFr4C6H7ND8IpYQoCTj21/y/4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912298;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mDfVFayPDjefk00ynevwevESPZFcW2rhHTrJMhkBTVg=;
	b=4oZRQXdyX0kSrKmthz+fhQsJNTCC4H9XrEVEL7tdzdMisdsE/m0qRfqc9U9Tdeg5sX5F
	 VFE2VVZjjMeLBWSs++n4U9ChKVFuruj65GxvJXvvhUVEstCf7wnI8XH0HWcCJAAyX4b+x
	 B5X9JmtXNTQg7AxQY6T9dfCzAdwfGd6iVU+OZCDGL5pu1qbEcfKddBqr0NUjZuX3L9w2W
	 AR7E/WrmpoWvmHj2NlXeLe4tFDnTlvir2myX4INZGZJla8eNGh7bG6XCbsTbHlkzRhYZD
	 MjKo1L/1qcFdfEEeyDFtF/87/BWsnZOYO7LWeOovU3+pfpOLIiiVY+3T2/Al38o+0Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJ7SeEHu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD28F606A31A;
	Thu, 10 Dec 2026 14:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IJ7SeEHu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E2381F0092B;
	Thu, 10 Dec 2026 14:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912298;
	bh=mDfVFayPDjefk00ynevwevESPZFcW2rhHTrJMhkBTVg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IJ7SeEHuH7tNpp103CRS8BENgo1A9l4/Wn9JsRpg3mczbVT+tw3Lw6fX5eBQGl5n+
	 uI20D/yQbL5+FIBGxm0Felv0izYavnXHwVWuioaXAYf8M0W7A3Q55LCLKwfu9vgTw/
	 R+Y8AzAqXtGIXzjgE/79ELKkva9dGQJ8KDTKPZT0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 228/588] xfrm: Give GC list nodes their own storage
Date: Thu, 10 Dec 2026 14:35:00 +0100
Message-ID: <20261210134037.947584609@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Jianbo Liu <jianbol@nvidia.com>

[ Upstream commit ae12bd0175b218deb33f013587d56e17dcd7d2bb ]

gclist currently shares storage with bydst, and dev_gclist
shares storage with bysrc.

This is unsafe for bydst and bysrc, which can be traversed under
RCU without holding xfrm_state_lock. __xfrm_state_delete() unlinks
these nodes with hlist_del_init_rcu(), so a reader that started before
the unlink may still be following their linkage after the state has
been removed from the hash table.

Later, when the last reference is dropped, __xfrm_state_destroy()
adds x->gclist to xfrm_state_gc_list. Since gclist and bydst
currently share the same storage, adding the state to the GC list can
overwrite the bydst linkage while an RCU reader is still using it.
The same issue applies to dev_gclist and bysrc.

Give gclist, bydst, and bysrc separate storage so their hash-list
linkage remains valid for outstanding RCU readers. Share dev_gclist
with byseq instead. byseq has no RCU readers, only
__xfrm_find_acq_byseq() under xfrm_state_lock, and the state is
unlinked from byseq before dev_gclist is used. Sharing keeps the
growth of struct xfrm_state at 16 bytes rather than 32.

Fixes: d737a5805581 ("xfrm: state: don't use lock anymore unless acquire operation is needed")
Signed-off-by: Jianbo Liu <jianbol@nvidia.com>
Reviewed-by: Carolina Jubran <cjubran@nvidia.com>
Signed-off-by: Steffen Klassert <steffen.klassert@secunet.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/xfrm.h    | 10 ++++------
 net/xfrm/xfrm_state.c |  1 +
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 806a7ec18d801..8fde258d1eb24 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -187,16 +187,14 @@ enum xfrm_replay_mode {
 /* Full description of state of transformer. */
 struct xfrm_state {
 	possible_net_t		xs_net;
-	union {
-		struct hlist_node	gclist;
-		struct hlist_node	bydst;
-	};
+	struct hlist_node	bydst;
+	struct hlist_node	bysrc;
+	struct hlist_node	gclist;
 	union {
 		struct hlist_node	dev_gclist;
-		struct hlist_node	bysrc;
+		struct hlist_node	byseq;
 	};
 	struct hlist_node	byspi;
-	struct hlist_node	byseq;
 	struct hlist_node	state_cache;
 	struct hlist_node	state_cache_input;
 
diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index f8e1715a03098..4476f11a6b8f3 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -751,6 +751,7 @@ struct xfrm_state *xfrm_state_alloc(struct net *net)
 		INIT_HLIST_NODE(&x->state_cache);
 		INIT_HLIST_NODE(&x->bydst);
 		INIT_HLIST_NODE(&x->bysrc);
+		INIT_HLIST_NODE(&x->gclist);
 		INIT_HLIST_NODE(&x->byspi);
 		INIT_HLIST_NODE(&x->byseq);
 		hrtimer_setup(&x->mtimer, xfrm_timer_handler, CLOCK_BOOTTIME,
-- 
2.53.0



