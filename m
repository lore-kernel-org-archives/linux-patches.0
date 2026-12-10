Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910826;
	b=JvGsnmQtaNdzJKjpPn9gxSDIwnGBjGmUtOv6el2k2yFpqjOhuMopcqxswUb8HjYrGjPU
	 GLNPNVp4b56XrhblBTI/ymtkRn9VQT5v+Ss5fCfzNcOivfsUgbGwcdBZO82hHL2Incm4A
	 8Wc7otDS7L/Jx+esOwtZdqhSJ0tYQEPpZnfzHw0cD0k8cc92SImofaAQl0a03mtLJJNj8
	 HDtBcZPdZ0lgwZ2d9kPzKxsOH8/Z31qm7kCrmhROd6iw8I0/OCnSjIPi/ifzV78KQ269l
	 xsOgUSuR0XyfMdrgBHYCXL+4wlATrmcqrR5Aqvw2EtpRtS5WJaIXQLewSje5m58vLyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PeNELIJrx00ZU21TZS4JHWw9DiwvVuQJlRpN8vn91bY=;
	b=iCPqNUzH+ZHj3mAtfN1TqDMRF49exaN2ycpxkQyHYXTKtfQ1/wl0R/5e3APthnGAqXo4
	 Xm77eMPSdxPQkylQPoe9lXMR7vewQoAvZC9QALFRQxYylJrlLIrGYg+h28NEFXm45TZyB
	 fRPggNITDWxWK5JU8bUr3Vpf4zXjeoMqw+Qqowkt3nfpqIBpe8iAAbfcmAP+RirWK8l5x
	 brHVSh4GWq3dlGNXr8+MMf1LrkVm/VKI45nMhw48T2gPUCDlGzToa49WTWxKgxYXLFwt4
	 igpQsZnCJUHRPDJ5kMyKdfvRWTqYhMTXICYoYw8zAyJCfN4sTyovn5MOjshXa9zWVow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PblopS1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2036D606A31A;
	Thu, 10 Dec 2026 13:53:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PblopS1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 718321F00936;
	Thu, 10 Dec 2026 13:53:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910826;
	bh=PeNELIJrx00ZU21TZS4JHWw9DiwvVuQJlRpN8vn91bY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PblopS1z6wkdLX81yVKOFxf9REWKGkEbmvHucnbxxdzkjAh/t3+uQ1AjJH7vhbhMe
	 DN5ewNHuTkCFYJYahJzDukU2/1CEnjIVhH2aI4zmJOpBNjbqTKnWVvpZ2TUn0YqqFD
	 hAAmlSOd0I9VMcemFd6U/PGfM6fL2kDbj69saKeI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 251/509] xfrm: Give GC list nodes their own storage
Date: Thu, 10 Dec 2026 14:36:38 +0100
Message-ID: <20261210134030.023565864@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
index 1866e5a3b911b..e5461f42bb061 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -189,16 +189,14 @@ enum xfrm_replay_mode {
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
index 16a10c1068024..a3fc5c1204c67 100644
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



