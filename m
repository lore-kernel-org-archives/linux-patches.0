Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912536;
	b=NGOwNFxJIOE06qFg4iOTvuwx1GZTe+TMXLKxB8hagGBLPSlbB8SQ9JCBiFqckQmX2/T0
	 KcOndVsb5IUzWu5wkxzDse87xsx9efcZtHJcosqgHCmjv7tbdxon8TKcTI8Gxiwyvdk7/
	 8ffQET6F+36e+SSHGHZmXpVHwyXFZkfKfC6jwq62KwEDGREZr7U8EpHL3hL5AGKLS+Rjw
	 az91G71v8Q7BvwQIrvsDvmifzW2eN+Tnm3EBVn8ONbKzNgtlXBzUYfIjC5jlKHgXpTnpm
	 YIQewJaFQciz2JT3SE3x3NpmolR36YvDNyKP0IrWu/k9vkFtVKOhRfnyPZylXvuAoiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912536;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=i6le8nE7ALa07Epc3N6eZDof/ESXN5cZKSSKR2CXS4A=;
	b=1qI09XQG3rEsJL/1FCfHQKZC8PQbqsCi1MQ0kDt9xkpTMRUX03dmrL0DU63Y/CqePbOt
	 i6HVj7YchIQDGElZjKUgXN+ZarrmnWrhl1dKTjK/9WXEqA+tz+EoSWqGBX17XI7x2BReJ
	 zb8/v9uH668tRpZCbSBMMbGazvqTR7OVk1sxLQFFQVaqciNwtcX3P4OUjeFJBDoGrlS4n
	 EBFUr5mZNPByXk3TR+BaH9Kg7gida9bshek4z55gZZ7vWASL20RRY+ltMSDYfU8OZJQGj
	 nvB1CBDBm+NrH23gZ3A9+YqoczAFahk4YCt5+Nn/rBHi62BWszwY4oOohSbXVpsedAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vyIlNQpT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77944606A32D;
	Thu, 10 Dec 2026 14:22:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vyIlNQpT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7AED1F00A11;
	Thu, 10 Dec 2026 14:22:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912536;
	bh=i6le8nE7ALa07Epc3N6eZDof/ESXN5cZKSSKR2CXS4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vyIlNQpTV/9uMmkPEuQO9l/DPEkPLmyOz89PHx4g0rmywgzU3GbdFG8YNP4MS98x0
	 zzYG7RGJK9ADn4PbIkMg0oOnTE1svnDGnwcM0ZHvTYIef5rWV6Ucw4UWupX9FfKoY7
	 0ovmkS4Ni8kXo8Fhs895HlKH/ZHZ6JtLRDZPVRcE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Joseph Kain <jkain@nuro.ai>,
	Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 341/588] net: stop defer_count outliving the deferred-free list
Date: Thu, 10 Dec 2026 14:36:53 +0100
Message-ID: <20261210134040.755948948@linuxfoundation.org>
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

From: Joseph Kain <jkain@nuro.ai>

[ Upstream commit 241dec6f9ab74d8c3ef246764f3611666b96b9e1 ]

After the llist conversion, rejected frees retain their counter
increments. A producer racing the counter reset and list detach can
also leave a count for an skb already drained. Deferred freeing can
then remain disabled while the list is empty.

Undo rejected reservations and subtract only the number of skbs
drained. Allow admission up to the configured limit. Retain the
halfway notification and also notify when the reserved count reaches
the limit, covering reservations published after an earlier purge.

Fixes: 844c9db7f7f5 ("net: use llist for sd->defer_list")
Signed-off-by: Joseph Kain <jkain@nuro.ai>
Assisted-by: LLM
Signed-off-by: Dave Miller <davem@davem-thinkpadp1gen8.ibmlond.csb>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/dev.c    |  8 +++++++-
 net/core/skbuff.c | 17 ++++++++++++++---
 2 files changed, 21 insertions(+), 4 deletions(-)

diff --git a/net/core/dev.c b/net/core/dev.c
index 5a20fcc1c30b3..3aa9333579313 100644
--- a/net/core/dev.c
+++ b/net/core/dev.c
@@ -6888,16 +6888,22 @@ static void __skb_defer_free_flush(struct skb_defer_node *sdn, int budget)
 {
 	struct llist_node *free_list;
 	struct sk_buff *skb, *next;
+	long n = 0;
 
 	if (llist_empty(&sdn->defer_list))
 		return;
-	atomic_long_set(&sdn->defer_count, 0);
 	free_list = llist_del_all(&sdn->defer_list);
 
 	llist_for_each_entry_safe(skb, next, free_list, ll_node) {
 		prefetch(next);
 		napi_consume_skb(skb, budget);
+		n++;
 	}
+	/* Subtract exactly what was drained. Never store an absolute value:
+	 * mixing one with the relative updates in skb_attempt_defer_free()
+	 * lets the counter go negative, and it is read as unsigned there.
+	 */
+	atomic_long_sub(n, &sdn->defer_count);
 }
 
 void skb_defer_node_flush(struct skb_defer_node *sdn)
diff --git a/net/core/skbuff.c b/net/core/skbuff.c
index 7983ce7454f7a..8cc351b665fd3 100644
--- a/net/core/skbuff.c
+++ b/net/core/skbuff.c
@@ -7384,8 +7384,14 @@ nodefer:	kfree_skb_napi_cache(skb);
 	defer_max = READ_ONCE(net_hotdata.sysctl_skb_defer_max);
 	defer_count = atomic_long_inc_return(&sdn->defer_count);
 
-	if (defer_count >= defer_max)
+	if (defer_count > defer_max) {
+		/* Undo the reservation. An llist_add() does not release one --
+		 * the skb stays charged until a flush subtracts the batch that
+		 * contains it -- so a rejected free must undo its own.
+		 */
+		atomic_long_dec(&sdn->defer_count);
 		goto nodefer;
+	}
 
 	llist_add(&skb->ll_node, &sdn->defer_list);
 
@@ -7394,8 +7400,13 @@ nodefer:	kfree_skb_napi_cache(skb);
 		return;
 	}
 
-	/* Send an IPI every time queue reaches half capacity. */
-	kick = (defer_count - 1) == (defer_max >> 1);
+	/* Half capacity, plus the skb that fills the queue. Equality alone can
+	 * be consumed early -- if the producer holding the kick value publishes
+	 * first, its purge drains only that skb and the reservations published
+	 * after it match nothing -- which would leave a full queue with nothing
+	 * pending.
+	 */
+	kick = (defer_count - 1) == (defer_max >> 1) || defer_count == defer_max;
 
 	/* Make sure to trigger NET_RX_SOFTIRQ on the remote CPU
 	 * if we are unlucky enough (this seems very unlikely).
-- 
2.53.0



