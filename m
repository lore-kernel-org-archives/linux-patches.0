Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445294;
	b=FReqT0MaYd21kWh/U+lOCP7UwC59LzfbSZfg4p2YJagLZujGYLESMzu3ly/esAOdmDRc
	 vMeexSAk1FDTEodtME06w8W0gem+a8uzcKvs0fkQseYn1i9BUX+pfgh5l3vlfa2ZtLEGP
	 q03wzQFASqzQpyyLckgLkrhReQbmjhzpSuNWwWxhhq75Ww2c8rQ+nXyaiLzwSq2fZDSkf
	 wXg9VTI4N0JsCE/PItfGSZwy8plUumWxcWvQSUHkxFs+/XiwPFVDYS7aMQsIIsxfxSCuO
	 yC5eGmmjOCZt3OHY8qlAOLyIwS0ovr1c1b9GO8QvUlDUHkNuArehXPY1oqH0VxfZWFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445294;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nol86Fw1nNPJdlLRhC5urBdH6d6nmd9XD7hARVrww6I=;
	b=swdazais/fEGRRdV01eyd6HYV0MUOhDRwoWErwJJUoNlTuL3sL1DJIKP6d43zaeZc7YK
	 tHRZMw16iV7ivaKhAJNaBZiu9qL+CZRHuuljc2qMNCrdvFRm53r90S38pD1Z8nCfrnbOk
	 h0pfDCg3/FRD2Me+jUJchMNcmFIDZwQnhS6jkfK4XIxYxNv8hl18E5u/jFMioLQVoiKxJ
	 AZk3lAQ3Z7oCtWCoWDAEnR07K+eDSlTUwwHttSJjXbRmjymEOON63N2vTzSawqjYYuF+Z
	 SiC01uRcS0doP8CqLCrBIvpnTta3Tm+qCtKsvkUZLN5dxUATVyJ0GuVA7Fku3+KYo0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jsRUI8Q3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEEB606A334;
	Wed, 16 Dec 2026 18:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jsRUI8Q3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A04531F01565;
	Wed, 16 Dec 2026 18:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445294;
	bh=nol86Fw1nNPJdlLRhC5urBdH6d6nmd9XD7hARVrww6I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jsRUI8Q3i+IDA15WLlG3JJ6LW+p/4mYFOhcG2nBt/AszqyDujC8lz6rwIQFoGQHdc
	 GD6t9S1Y7PAgZm5gT31Pav1WFAGC/3vkh/QVVJAvB8ZEwghxC+euODmI7qfaV8wAOc
	 qYfKXPup35YiggcAdrCyxDZ6UoDcOIvYdsH35Vqg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jianbo Liu <jianbol@nvidia.com>,
	Carolina Jubran <cjubran@nvidia.com>,
	Steffen Klassert <steffen.klassert@secunet.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 361/540] xfrm: Give GC list nodes their own storage
Date: Wed, 16 Dec 2026 15:50:18 +0100
Message-ID: <20261216145256.288753581@linuxfoundation.org>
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
[ sashal: Left bysrc unchanged because dev_gclist is absent. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/xfrm.h    | 6 ++----
 net/xfrm/xfrm_state.c | 1 +
 2 files changed, 3 insertions(+), 4 deletions(-)

diff --git a/include/net/xfrm.h b/include/net/xfrm.h
index 72341d066b3fc..362931181dd68 100644
--- a/include/net/xfrm.h
+++ b/include/net/xfrm.h
@@ -166,11 +166,9 @@ enum xfrm_replay_mode {
 /* Full description of state of transformer. */
 struct xfrm_state {
 	possible_net_t		xs_net;
-	union {
-		struct hlist_node	gclist;
-		struct hlist_node	bydst;
-	};
+	struct hlist_node	bydst;
 	struct hlist_node	bysrc;
+	struct hlist_node	gclist;
 	struct hlist_node	byspi;
 	struct hlist_node	byseq;
 
diff --git a/net/xfrm/xfrm_state.c b/net/xfrm/xfrm_state.c
index 92440bda0fa68..67d8835dfb68b 100644
--- a/net/xfrm/xfrm_state.c
+++ b/net/xfrm/xfrm_state.c
@@ -654,6 +654,7 @@ struct xfrm_state *xfrm_state_alloc(struct net *net)
 		INIT_LIST_HEAD(&x->km.all);
 		INIT_HLIST_NODE(&x->bydst);
 		INIT_HLIST_NODE(&x->bysrc);
+		INIT_HLIST_NODE(&x->gclist);
 		INIT_HLIST_NODE(&x->byspi);
 		INIT_HLIST_NODE(&x->byseq);
 		hrtimer_init(&x->mtimer, CLOCK_BOOTTIME, HRTIMER_MODE_ABS_SOFT);
-- 
2.53.0



