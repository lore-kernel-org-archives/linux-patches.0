Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913622;
	b=UIee22JjGn1tKYbnz9f3WUYBvK0EW4tH28JdtO7aT1tgSGNjso6pKWmvO6+tIcNFJDTW
	 bAFWZZYCO+fngm+V4yAyzKqU2P8C7bBCOu1DzOYYr483ctyIK9liHTNAtZSQBHqT1Z9DX
	 asFD0u99odSnWPGVXo/iEpwInomVYPBc04SuSuCtmsbUQPM2xcpJEUX5zpsf0jNw9SC4q
	 eBFOIh8eJuaLQGWLROnxkaSdzpGN6CkD9NusKl9SNK1b0d8cFm1BUiy5uzcL4Zcb+LzWo
	 r3nliAZ3HJHfIqxcCAQWBILO4wo8qgEiuq+GycvlTC3MUrOM5VcmfYy0bhH9RvyJFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913622;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mz6ujkIgjv0QQmuXU/3UY0rprv+X+D/CY2aw0vHlS/0=;
	b=YTi/ua/B0rBvJzazRR7pemZYlSsTIFYt59OTL0XBg4ix1FKopG6H67Rgra0ujyPE0AHU
	 LmUhuSR8AzFTWYlTflzGqs8BFsnkixioWeJEtGUlADvWZdi5ROC5UIJGy9XEw5qqdlH0Z
	 N8s2rAMrevOxyD3SgQvV2Zp/Y5UoXFp6CCyAcgBKx0pmLewSFguvIxrcK9va2Vm6YzNil
	 p8q7MmOFtB8/oFAO8G8wtW9rHjKpO7JsrV4VtlodfN4Z06LzWf16UNamIUCPuYIlg/OGJ
	 mkhLYB1I8SXUKhSBQayxIR+eFtEqWvzyR5B/iONUMVx5Wwayixiccp5/uY/mR/OEALA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1WU9UsMj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F03AC606A329;
	Thu, 10 Dec 2026 14:40:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1WU9UsMj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F0B1F0092B;
	Thu, 10 Dec 2026 14:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913621;
	bh=mz6ujkIgjv0QQmuXU/3UY0rprv+X+D/CY2aw0vHlS/0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1WU9UsMjMHg2k0PXMMKdxUZuY6OdTZI+NClhOlfEZYrEyqFxxHLRitGZoCeBL8xL/
	 Yh0/8n4udW3zA1i/gBne3UdjFcusyPvte7HSzXgPQK06+vHbgeolZh6gjLo+xmZ+R5
	 Aoxa4tgSfzHjOk3F3TOQ9nwY/dfnJiyrrjXXelA0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chengfeng Ye <nicoyip.dev@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.18 523/588] netfilter: conntrack: wait for RCU readers before freeing the hash
Date: Thu, 10 Dec 2026 14:39:55 +0100
Message-ID: <20261210134045.211108033@linuxfoundation.org>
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

From: Chengfeng Ye <nicoyip.dev@gmail.com>

commit 46a9489976c3f23338e140608c0eb2db877d7df7 upstream.

nf_ct_get_tuple_skb() calls into conntrack under rcu_read_lock() without
holding a module reference. CAKE can use this hook to look up a packet
without an attached conntrack, even during nf_conntrack module teardown.

nf_conntrack_cleanup_end() clears nf_ct_hook but frees nf_conntrack_hash
without waiting for existing readers. The grace period in per-net cleanup
runs while the hook is still published, so a later reader can race as
follows:

  CPU 0 (packet path)                 CPU 1 (module teardown)
  rcu_read_lock()
  ct_hook = rcu_dereference(nf_ct_hook)
                                     RCU_INIT_POINTER(nf_ct_hook, NULL)
                                     kvfree(nf_conntrack_hash)
  ct_hook->get_tuple_skb()
    nf_conntrack_find_get()
      access freed hash bucket
  rcu_read_unlock()

The same missing grace period affects initialization failure after
nf_conntrack_init_end() publishes the hook. During module teardown,
KASAN reported:

  BUG: KASAN: vmalloc-out-of-bounds in __nf_conntrack_find_get.isra.0
  Read of size 8 at addr ffffc900012e2ae0 by task poc/90
  Call Trace:
   __nf_conntrack_find_get.isra.0+0xf87/0x10c0 [nf_conntrack]
   nf_conntrack_get_tuple_skb+0x255/0x400 [nf_conntrack]
   nf_ct_get_tuple_skb+0x75/0xb0
   cake_hash+0xfdb/0x1e10
   cake_enqueue+0x5cd/0x36e0
   dev_qdisc_enqueue+0x40/0x170
   __dev_queue_xmit+0x1e90/0x3110

Wait for an RCU grace period after clearing nf_ct_hook, before releasing
the hash table and the remaining conntrack resources.

Fixes: b60a60405fb9 ("netfilter: Add nf_ct_get_tuple_skb global lookup function")
Cc: stable@vger.kernel.org
Signed-off-by: Chengfeng Ye <nicoyip.dev@gmail.com>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/netfilter/nf_conntrack_core.c |    1 +
 1 file changed, 1 insertion(+)

--- a/net/netfilter/nf_conntrack_core.c
+++ b/net/netfilter/nf_conntrack_core.c
@@ -2455,6 +2455,7 @@ void nf_conntrack_cleanup_start(void)
 void nf_conntrack_cleanup_end(void)
 {
 	RCU_INIT_POINTER(nf_ct_hook, NULL);
+	synchronize_rcu();
 	cancel_delayed_work_sync(&conntrack_gc_work.dwork);
 	kvfree(nf_conntrack_hash);
 


