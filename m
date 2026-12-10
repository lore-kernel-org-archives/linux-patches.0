Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915194;
	b=mxfD66sRvDqBmDtyE9TK5vbtWG8j9RRKCayokaJC17CpUgk1nNI33PDGlumkLtcURRqe
	 q4WldaBDWZWtImb/eh10S4fvo0zVBdv8sw+T1kppNmgtWzD2jo+w0gFt8KK75A8o4FwWv
	 1/O4PRMOv3hJg0ihiAzDTWmpwRtAlXjbj5H0Kfz8Pw/me2hI5FfLWiGlI0P0fFXX9g7cP
	 dMy99dOV3L+/ugslb00vmqkS5bIVVLPWp2en+korNchW/VvoIuWn7m/hlnlwFWZ+HR26P
	 6CYKYXb9m1cnr/DvSohbvVrWUS5leiieX2bZ8RRNXlgpGB8pcPSrZQRcUExSpwZXKYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915194;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JIjj2xd2SlBQZNHqSRVB8JkTQYlHm18VAp/GKBFYCig=;
	b=TRfjAGYvUbIuHXa0G4xypag5BvVsabm1QdJqHFmv98zyRn8ESe48WVxQSTEM1oeX168Z
	 GPzA/chfpUQHRctxV1B/fKWTynjfEmlq4GIfUMi6hYZ/w+xn9Habxe7B2oD4JjoDeVQl0
	 3j4aTRRj4hmv3lD/gBoYAGDgzkKvQ/Hp1bcdfOI0HYDGxHaxt0qpXSwka3OZklXJMrC+X
	 knd7vHo2ENrbKGeyJ+t958tPT8aqdjVqgAE7Wj75qyZs6m1TB2vY5O7TMxE5+rjdxM9PG
	 nIkk4IY6oo1Qg18ohLDJ0nUrxLWW+YiSsjCX2HaYx0Tkcd7gVo43JU5S5jAun8mWrJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qhOc7YgE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03167606A325;
	Thu, 10 Dec 2026 15:06:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qhOc7YgE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 553A51F0092B;
	Thu, 10 Dec 2026 15:06:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915193;
	bh=JIjj2xd2SlBQZNHqSRVB8JkTQYlHm18VAp/GKBFYCig=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qhOc7YgEgby3XVHBtGltRQb+LM0pDO0tHTbnFgBKfoAeqoAbzk+tSUx0xgDPyCznd
	 g3gYQCTUdpAq6IOB8i+HuGP/ZMX5Y/+Dnkluhz7rcWb21PLB1ILYRL48bCZClHH8Gk
	 X3vdI+FcpFL/XRMzRb0Gj9UBfK8tR17cFCEPCwzs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chengfeng Ye <nicoyip.dev@gmail.com>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.12 536/592] netfilter: conntrack: wait for RCU readers before freeing the hash
Date: Thu, 10 Dec 2026 14:40:07 +0100
Message-ID: <20261210134045.789247334@linuxfoundation.org>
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
@@ -2456,6 +2456,7 @@ void nf_conntrack_cleanup_start(void)
 void nf_conntrack_cleanup_end(void)
 {
 	RCU_INIT_POINTER(nf_ct_hook, NULL);
+	synchronize_rcu();
 	cancel_delayed_work_sync(&conntrack_gc_work.dwork);
 	kvfree(nf_conntrack_hash);
 


