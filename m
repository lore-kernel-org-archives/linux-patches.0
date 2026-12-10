Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916678;
	b=wi8RG8cBCCjpuRQf1hEcqX/kDoH5q/daqCsGVqXZpElgQZlIYLbfhYnttvZJURhT8j8A
	 SrbArHSfYNlKxJsaWenmUmScgRA1X3FQyHyt1BTbgVMPv+TgF3zNp8A86V3C95Udt24Gd
	 hghWg7E/XeQgeY+1lZLY+vfQj08aNMRwpE/+emOPDMjf/3UC9TnSLe9wUTQm7we/bHt8H
	 WVgRr33rZ/3ISXMO9XBgg7Fqc8cYmmdQuOsr08jyyslYUZWx9695Uiw891/viaX6VV4Nt
	 ZQl7pwCMtYWLwW2FuqAL8ZKAdStoXjI9Nt3gGGxyy2k7hdcahVSwFqlDa4nUIb1i/BA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916678;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ot2IPi9uzVA6OqxvFB+3oT2pJMGhkrAzYi4WVxzrahE=;
	b=KZIED8falW++Z9oEMdo8Acwci/gY/4pMuiIBILNxJvMQnGSUq3E4medPoyrpM4mXZkwU
	 0+ySBHBV96La6T45pfABrZeMw73kCPbi+7gxubF5j3C/cqCOFrUE7zljo0WatYDSnG39E
	 +SSZVAM9PTfLvLt7KLf/VtZXRvktRNMsZC46kmSVkYIaihsPAD4FnJpVk1YeFLZXKT5EY
	 ZHm828OrraGF3Dd5KB4LxWR85XyosyIJfAj9GmeXWnrI9Nmbmvyx83RqrlPdwZUTF+JWp
	 UPnzTYn4t+ZCWYROIT8luCbTy6igDYON1xcQIXxHRNAlGvnqE20UVn2CW9zvHzGBtVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="oJib/q/q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C785606A331;
	Thu, 10 Dec 2026 15:31:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oJib/q/q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7842C1F00936;
	Thu, 10 Dec 2026 15:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916678;
	bh=Ot2IPi9uzVA6OqxvFB+3oT2pJMGhkrAzYi4WVxzrahE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oJib/q/qsugxWAcfDX0RqBHwO4LLunRqFOkz53GYc4a19sDuLDLXb/LiJG+a0igix
	 HG0SHs33MuQwqdZjqUgUkdUCRjxw2AEhnK3Tj7xwnbNMBwWrHaehzH33xwPklXRPym
	 9jWHxCW3fuwNwk23v+JAejaUlXBVOnVtUDyhpjYY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chengfeng Ye <nicoyip.dev@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.6 460/502] netfilter: conntrack: wait for RCU readers before freeing the hash
Date: Thu, 10 Dec 2026 14:40:08 +0100
Message-ID: <20261210134035.305008929@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
@@ -2505,6 +2505,7 @@ void nf_conntrack_cleanup_start(void)
 void nf_conntrack_cleanup_end(void)
 {
 	RCU_INIT_POINTER(nf_ct_hook, NULL);
+	synchronize_rcu();
 	cancel_delayed_work_sync(&conntrack_gc_work.dwork);
 	kvfree(nf_conntrack_hash);
 


