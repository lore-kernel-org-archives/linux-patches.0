Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439476;
	b=atZzJ2VBmHwqXVFFGTmYR296XvuvrLQ4ArDqD3ARXeiNCZEim520+TfBgfkiH2SzFZYF
	 vu56y6BEA63OsmiqHX6R6GvQEUWeRfGwpGHY2bF4GZ3WdPTxBnqidL06ujTInSKkfWXZe
	 5NapbTB6gWCk9u+93TjAKXF2NUvkZQ+UQRdiBcbxagxXHqiijU/EyOJV7Ktrr9yyJvmb5
	 OawH0SxIDgVGlltI0vvrFQsGr0yaUMCbqR6HSLoVacbmgc6MD2e9WdioLqFVH8mvh0WwS
	 bC2vhIG+SUXeuAottmrSVy3uQR1ySIjL+smU96uKFBGWARMtEWYR9WhgNGAeykKc4Yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439476;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OhZxiOwYoJ9dkjR9GHMUnebB9E8c8TKHk/G3VZq492o=;
	b=19thdWWQ/rP8SejZjEgI10iuc4UvLfsn8/YzYb1DDy/y4EB0BoyzswRvZFhM3hiP8Y7M
	 nXFnkFGdQMaU/kLm8+jNWA4MFDAoGKKYAuRUU1OH4jT4xwsQcumNyVp+0lGAQiHWmeI0Q
	 2Us2PDA5WDGsJOKKrGtVhUX057+UhTJqhSIaFgZfCPQrfdx6BAqpgF+JL/9ukYCdcr+0H
	 1t6nllK+BUj+LDhqLbRiyEI4rwV7Xdk295IOVQuaFP1VQ2ScX3U4+vNnyVT0mfclWKyeL
	 bfYkCMwUqaJN95eTF5dk1D2QSx4NugLCiZP3/RdhRwnYg/n10Ke1uv294dYyGzwPcJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qM+CcDGy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A518606A321;
	Wed, 16 Dec 2026 16:44:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qM+CcDGy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F2481F01565;
	Wed, 16 Dec 2026 16:44:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439476;
	bh=OhZxiOwYoJ9dkjR9GHMUnebB9E8c8TKHk/G3VZq492o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qM+CcDGyaUNRW0uM9nj8RWnJUyEmHHVZ86wZwrlLqGE+eWkGc+V4/5fS/5lJJ2h/H
	 fQELupQEO74Ju5SFo+ajEJWsvuJ+uW3HAmNXIJYnJeb6evbXilPmUHwmYqlTxo1y5w
	 RlmSIxfN7MggpYkaJU2pgtevdq+CblJNr4jf2OQ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	"Harry Yoo (Meta)" <harry@kernel.org>
Subject: [PATCH 6.18 709/986] mm/slab: dont queue the page cache work under krcp->lock
Date: Wed, 16 Dec 2026 15:49:28 +0100
Message-ID: <20261216145345.904068088@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Zhan Xusheng <zhanxusheng@xiaomi.com>

commit 0983f88e2d6d734dc35cd9ba4f4c3b4082555024 upstream.

Commit 56292e8609e3 ("rcu/tree: Defer kvfree_rcu() allocation to a
clean context") deferred page allocations to a workqueue. To avoid
deadlocks with the scheduler, it used hrtimer to queue the work instead
of queueing it directly.

Commit d0bfa8b3c411 ("kvfree_rcu: Release a page cache under memory
pressure") later added a backoff mechanism under memory pressure, but
did not consider that queue_delayed_work() with delay = 0 immediately
queues the work and introduced the deadlock commit 56292e8609e3 tried to
avoid.

run_page_cache_worker() runs under krcp->lock, from kvfree_call_rcu()
callers that may hold more, such as set_cpus_allowed_force() under
pi_lock, so it kicks the refill work from an hrtimer. Under memory
pressure it instead queues the work with a delay of
rcutree.rcu_delay_page_cache_fill_msec, which may be 0, and a zero delay
queues it at once, taking pool->lock under krcp->lock.

With the delay set to 0, calling kvfree_rcu() on vmalloc memory under
pi_lock after a drop_caches makes lockdep report:

  Chain exists of:
    &pool->lock --> &p->pi_lock --> krc.lock

A zero delay also defeats the backoff, which is there to defer the
refill under memory pressure.  Clamp the delay to [1:100000] ms, so that
queue_delayed_work() always arms a timer, and update the documented
range.

Fixes: d0bfa8b3c411 ("kvfree_rcu: Release a page cache under memory pressure")
Cc: stable@vger.kernel.org
Signed-off-by: Zhan Xusheng <zhanxusheng@xiaomi.com>
Reviewed-by: Uladzislau Rezki (Sony) <urezki@gmail.com>
Link: https://patch.msgid.link/20261120083707.296481-2-zhanxusheng1024@gmail.com
Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 Documentation/admin-guide/kernel-parameters.txt |    2 +-
 mm/slab_common.c                                |    6 +++---
 2 files changed, 4 insertions(+), 4 deletions(-)

--- a/Documentation/admin-guide/kernel-parameters.txt
+++ b/Documentation/admin-guide/kernel-parameters.txt
@@ -5632,7 +5632,7 @@ Kernel parameters
 	rcutree.rcu_delay_page_cache_fill_msec= [KNL]
 			Set the page-cache refill delay (in milliseconds)
 			in response to low-memory conditions.  The range
-			of permitted values is in the range 0:100000.
+			of permitted values is in the range 1:100000.
 
 	rcutree.rcu_divisor= [KNL]
 			Set the shift-right count to use to compute
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -2252,12 +2252,12 @@ void __init kvfree_rcu_init(void)
 			WQ_UNBOUND | WQ_MEM_RECLAIM, 0);
 	WARN_ON(!rcu_reclaim_wq);
 
-	/* Clamp it to [0:100] seconds interval. */
-	if (rcu_delay_page_cache_fill_msec < 0 ||
+	/* Clamp it to [1:100000] milliseconds interval. */
+	if (rcu_delay_page_cache_fill_msec < 1 ||
 		rcu_delay_page_cache_fill_msec > 100 * MSEC_PER_SEC) {
 
 		rcu_delay_page_cache_fill_msec =
-			clamp(rcu_delay_page_cache_fill_msec, 0,
+			clamp(rcu_delay_page_cache_fill_msec, 1,
 				(int) (100 * MSEC_PER_SEC));
 
 		pr_info("Adjusting rcutree.rcu_delay_page_cache_fill_msec to %d ms.\n",


