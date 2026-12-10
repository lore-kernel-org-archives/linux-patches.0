Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914345;
	b=rTVSe0+ba3hg0b2DzJwwxm1E7c5zBLU8/6UDSIyp2e3Xi6fVmXyd1DX5YwMoH1TJi/mN
	 9c5ZVBAn4iY8SI6MYHtW+Ly5ZC9NOjfo6/JhWgp0SiS1dYSywHu/V22mmJqyrVhhNBguf
	 gF1b2rN4VthpfTP/1UrdOZIB9OTSS7CnGchLe5LYvJfuirwiRQ8Pvwt4SL8eI9fZLlBwX
	 SJcgcQJIJaRfpf9I4exmeqogfDcuUbjr0CPQuC9zdprbfxumlrxslIh92XN0SKNAifTA9
	 +Hd8MdcF1AnzABmIrdTveq8zEE6FptnZjNnseedcUtTsoBN2UwBRgO8SZy8N0Ch9VsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914345;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/VNjVcKeLFPVaxjKlG9ArArgpwdUaZVbo2S7xqWbStw=;
	b=JyErVePzUT/S6E8FwAqfC9RvAgjW1KeJ1SNpgzlAEFCDXFk0nI0Or2m8jdJPrAuAiqCx
	 t5M+NECzQS7BSAQLBCF/tWwwE0ypTMrUkQrqItP00ex8KtGKFWzJUb/ag5FB7ZnKDDq2Y
	 t5Bvgj9qDZElLt2ZBTIv+taTT2vxE0uJGS4NJ2ClhWnyF2C7A3zB/+xAa8FTsRsgz12+x
	 41pFSDi4NtIne6eBAwV7voMhRtdcDUI6/Cg1ejOFP9yqbX0dVcYnByumTdxVc8zWygEQD
	 AM8xmo9/V10iKIyU/8wygWyPXXP2+IxBzzIKEL42pcCvu2HwTT5qdu4kEzHpJvXaDsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="a/Ii3NtO";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA238606A31D;
	Thu, 10 Dec 2026 14:52:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a/Ii3NtO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 376D01F00936;
	Thu, 10 Dec 2026 14:52:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914345;
	bh=/VNjVcKeLFPVaxjKlG9ArArgpwdUaZVbo2S7xqWbStw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a/Ii3NtOAg84ttt2xvJ8CX+Lij5lM+RxCz5fm4T1Scm9HMN2j+6BpX3xHzVCNXTJN
	 rb5qov6R+kD/jhXZOMreRL0BfK/2DbP/EBQq18amNL0/dS1nuM+kj0YDYPExm5Nhtm
	 SkG+J58STJwLXaYmUvZR+9gOy607RoDnS9dnIR0c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 236/592] xfrm: Give GC list nodes their own storage
Date: Thu, 10 Dec 2026 14:35:07 +0100
Message-ID: <20261210134038.461566608@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 208270ab654ff..b3d43c0772f5b 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -174,16 +174,14 @@ enum xfrm_replay_mode {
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
index 701b5163b6b15..0d726727d880b 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -683,6 +683,7 @@ struct xfrm_state *xfrm_state_alloc(struct net *net)
 		INIT_HLIST_NODE(&x->state_cache);
 		INIT_HLIST_NODE(&x->bydst);
 		INIT_HLIST_NODE(&x->bysrc);
+		INIT_HLIST_NODE(&x->gclist);
 		INIT_HLIST_NODE(&x->byspi);
 		INIT_HLIST_NODE(&x->byseq);
 		hrtimer_init(&x->mtimer, CLOCK_BOOTTIME, HRTIMER_MODE_ABS_SOFT);
-- 
2.53.0



