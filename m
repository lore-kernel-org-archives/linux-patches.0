Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435840;
	b=HCenkJJmb2tv17OMF2xgBDtii2xZcCN/u52F9NyQVmxd4nbq0wSZNeeN16Mi6n7X0aUx
	 5CzbfkCdQJgeG8yOPVajEgrt8XlKb5P6xhHfu4xO6SjjljNy9aFTdpZwX+HHK3WTvwTHI
	 L4+aE0Zi2tR5dyNcuDv54vCJZJB5BjLqALP2cN80vEgTgifDa+uKqmYj5RoOeXq8G/tNo
	 p7lglVMPnn4YptCUkWyCcqi6FvZEITtyGW1jodnOsXHTkvEwnJoFU6Cwjc5YFdbClIVJw
	 5OQBB3+L3FehIOEUifBzQz5TsSg6l9Hs5LMYrMM4G9M8aNRPaI4o16kJvjSXC7SiW4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UDo4imFbUADu1HUteygekztV21A+KtVVIfTRQaUhOS4=;
	b=ci30Nmo7BhecBkoAEqwkVrTQNyS0KyLTTpmf2Uv1y+75slgVAueX6pprQda8aEy8PLsh
	 bymu9KEhLTliwIjvY6bkFIaMOLb7I/l++tdv7ArLb4P33G2n741BXoTSlJneWuD1aPsmF
	 h4KQth4f1dTaQTJC6qngprTZVooN5zkvxUTNUC1OLPzjR/Ny4fedc5os0Pc0D/9NTAaUz
	 JRx8jHDF/rHF8rnzpXEJdR4xXldq7YPrT2a7Irt3tYMCdefDWPaeydgwBJwhwi9lBkUWx
	 9Lh5/PJ/Epp7NXMEX8JQWVT5Ai0EeAaObBebzl+5JEAeYahq1zdkznr0zw96+nDiupw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1VZUPPUL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 287F8606A320;
	Wed, 16 Dec 2026 15:44:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1VZUPPUL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 762511F00936;
	Wed, 16 Dec 2026 15:43:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435840;
	bh=UDo4imFbUADu1HUteygekztV21A+KtVVIfTRQaUhOS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1VZUPPUL8wcT0OuhewOSEGVK7Ksnj45SuK9Ret403de+00wSDcMTsS6wjHcmaZy2C
	 fNpYnKgCojq2WuAr0OA0wRf36medXDitV45oslNraZYIvr+1eeHJr5S566Byp5kiGZ
	 SV14imk/nJzWuRClXKtfZ99NJyVl/57OTgajRaRs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhan Xusheng <zhanxusheng@xiaomi.com>,
	"Uladzislau Rezki (Sony)" <urezki@gmail.com>,
	"Harry Yoo (Meta)" <harry@kernel.org>
Subject: [PATCH 7.3 0842/1124] mm/slab: dont queue the page cache work under krcp->lock
Date: Wed, 16 Dec 2026 15:49:43 +0100
Message-ID: <20261216145403.928716162@linuxfoundation.org>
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
@@ -5770,7 +5770,7 @@ Kernel parameters
 	rcutree.rcu_delay_page_cache_fill_msec= [KNL]
 			Set the page-cache refill delay (in milliseconds)
 			in response to low-memory conditions.  The range
-			of permitted values is in the range 0:100000.
+			of permitted values is in the range 1:100000.
 
 	rcutree.rcu_divisor= [KNL]
 			Set the shift-right count to use to compute
--- a/mm/slab_common.c
+++ b/mm/slab_common.c
@@ -2258,12 +2258,12 @@ void __init kvfree_rcu_init(void)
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


