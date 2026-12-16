Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443444;
	b=U/i2fMroUqph2/YwboRGJHxL0r1VrFzzoMP1U81JYjixbYOue3RKk3Y/woJlOonLK/e/
	 93w62yjnJ6EmOtWoxDfr45zyW1OTPR0v0D+VA3ilgKl4ptlWroFSTY0tPv+tVdCQ/kbI1
	 HdtzwsgKjYRUJlkimUSkG0NwT/VclDAGwzp0cVPNZh1OzpMpjFqMW/fk2F705phnefNJ3
	 7a/d2XGDltO4OeKp8gAFQ8JU/OLUIikQRUQX++/h1HgYr9KZzM2o7djuFYkFGprIkDbCX
	 3lKgUtHrmUwkz4PaV+hs1QTI5Q7+HBpxomOpQ/Z3FFDc8cPm4m7dweZO6YK7z1L9Avw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443444;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9KUSZj2Z/wtiGeGFBagsOpZcJlIsfQYmHRZiPGIrzNY=;
	b=f7APLGr3qIvCibfr+wNH+LK3pdK9y1D7bFsV4uvQbNJF2QpxKFWb6/e+OWhHGeZfGr+J
	 FdekMC/Z/UoYHEt66ZPqWujvS7+/uRbeX3vfep91vbFmNELydLSvA1o9De7GAmVDYjSJ+
	 ilsqOxK2F/2q0nveM0fVgWQcroSdc2pXvmDu+dZV6YMYQN4IfVKKn6sIvNakiL/V+IvGg
	 6Ki16ZWe1+5PfcypoNIdIySvzhxFYDCV2x4GWM7mvP2RTVabAp6au48MMOOBybKI5/uMu
	 3duJrcc76GgBVvf94S2fw21XAVNy2BPDtnYostWhW9I5YufYHjYmZDdtT7ax3C0WqBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qP0DoE+h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD61C606A31D;
	Wed, 16 Dec 2026 17:50:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qP0DoE+h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 17A061F00936;
	Wed, 16 Dec 2026 17:50:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443444;
	bh=9KUSZj2Z/wtiGeGFBagsOpZcJlIsfQYmHRZiPGIrzNY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qP0DoE+hENsN+yA6l1OMoTimrjFPjXY5CTwPpu0/PsaKL6FgAzU6dIs0K79yrnXDJ
	 HsHdibBqnCFhKoLzSZQWiJtbdPdmWVSmCt9TX92Kz1HcPI+IWZq51SWpgpgk4kGkHk
	 JRIj9ZqkWkYxZ7Qxew/8zbOdgkMwGFUVC8jWcnVo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 388/631] xfrm: Give GC list nodes their own storage
Date: Wed, 16 Dec 2026 15:49:24 +0100
Message-ID: <20261216145304.350494415@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adjusted context for the missing state_cache and state_cache_input members. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/xfrm.h    | 10 ++++------
 net/xfrm/xfrm_state.c |  1 +
 2 files changed, 5 insertions(+), 6 deletions(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index b4b8f764accee..5b2afa6c6013f 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -172,16 +172,14 @@ enum xfrm_replay_mode {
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
 
 	refcount_t		refcnt;
 	spinlock_t		lock;
diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index f4520f60bc442..15807c1ea6983 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -682,6 +682,7 @@ struct xfrm_state *xfrm_state_alloc(struct net *net)
 		INIT_LIST_HEAD(&x->km.all);
 		INIT_HLIST_NODE(&x->bydst);
 		INIT_HLIST_NODE(&x->bysrc);
+		INIT_HLIST_NODE(&x->gclist);
 		INIT_HLIST_NODE(&x->byspi);
 		INIT_HLIST_NODE(&x->byseq);
 		hrtimer_init(&x->mtimer, CLOCK_BOOTTIME, HRTIMER_MODE_ABS_SOFT);
-- 
2.53.0



