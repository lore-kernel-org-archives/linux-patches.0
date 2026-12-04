Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385354;
	b=WR4ryiEpy937pQ0b5MJ3McjV+dkOZTPz5BBMw7xOTulu9kMMRgxgxuDsKDgEeIQmKCeZ
	 BUMV64SNVOMgWnWVKXlZBzOxUKxkGo0+9VE3x2FFKo1XtDSMDgN01tRGKDaTq2X+QX3zi
	 yezMKZkIDzXTdAQn9m+gyakFR+djK2NO/97E9IHaZuRE9//jCJnND4XhWCCJZ2uxfgNS5
	 av/jtFLmrX+531VeWWSiY5ZLOcSKTNsExJXOsK+Xfl0maWyM8kAOe/tgyqY/jsap/1jIC
	 DT9+8VFIZHCcxwxaDSboS5v5SBqgLl4aprVcBsPIw0ToA6gXOK6jK+zipbCbYrXZmzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0i/keNCu1pqKjYJk4cbkHwogduUxdSVOZBy0AVjqxcU=;
	b=pIp995V/9n3on8sPOa+ARmNTTn7egOghH22xWFleK3op7myXN8HOQpffAo/P9ekplYUr
	 rSAjWr7+IsDB2zb90FkxLTgoRgAtEwR6JhZV6yjlO5dTrkpFGDCqaJhsOJM4w7Z/bki4Q
	 aEY7sbvxuugtO7v392P6NDB6ELrvT+MgeRdH4NKWseEnY4qKOQ8XIzBH8nd8jhNx9lcDC
	 pgiJ5EH/1JbYGdxeTu5LgxL8ZY4tDhtL2UDQ47E0LJCsMEktlWrd1ORMgQheXtkDGAt+/
	 bTAG/rzNJh9jA3PvLxFspGrg0Gz3HlGCajWCV3OKe+9SNF+dI7R3ZKl20KmVPnukuvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dgipyZb2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD30B606A322;
	Fri,  4 Dec 2026 11:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dgipyZb2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC71C1F000C2;
	Fri,  4 Dec 2026 11:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385354;
	bh=0i/keNCu1pqKjYJk4cbkHwogduUxdSVOZBy0AVjqxcU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dgipyZb2xHAA3mDYOxCS488zkxTIPcAodO5YNHCikHFZNGnyR0XHL4+yhy1grj805
	 PlOIWwcooV9iyBQ9p+VzWzveevsyMhRCjjNIrk2+msJ2gTsUpCEhKtKwRkgT4oLOgP
	 sadU5vOEV3XfUBl0gz37/iO7kbgf/aOllKfavgvw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chengfeng Ye <nicoyip.dev@gmail.com>,
	Julian Anastasov <ja@ssi.bg>,
	Pablo Neira Ayuso <pablo@netfilter.org>
Subject: [PATCH 6.6 0522/1167] ipvs: Defer application parent freeing until after RCU readers
Date: Fri,  4 Dec 2026 18:59:09 +0900
Message-ID: <20261204100715.656120395@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

commit 1e0808008e44d736e57a897a51d14fa995099010 upstream.

unregister_ip_vs_app() removes each incarnation from its protocol list and
uses call_rcu() to defer freeing it, but frees the parent application
immediately. An RCU reader that already found an incarnation can still
access the parent through inc->app in ip_vs_app_inc_get().

During FTP helper module unload, the following interleaving is possible:

  CPU 0 (RCU reader)                 CPU 1 (module unload)
  tcp_app_conn_bind()
    find inc in protocol list
                                     unregister_ip_vs_app()
                                       ip_vs_app_inc_release(inc)
                                         list_del_rcu(&inc->p_list)
                                         call_rcu(&inc->rcu_head, ...)
                                       kfree(a)
    ip_vs_app_inc_get(inc)
      try_module_get(inc->app->module)

The helper module is already going away, so try_module_get() would fail,
but evaluating its argument first reads the freed parent. The subsequent
rcu_barrier() in pernet unregistration cannot protect this earlier free.
KASAN reported:

  BUG: KASAN: slab-use-after-free in ip_vs_app_inc_get+0x7c/0x90
  Call Trace:
   ip_vs_app_inc_get+0x7c/0x90
   tcp_app_conn_bind+0x1bc/0x290
   ip_vs_conn_new+0x1915/0x20d0
   ip_vs_schedule+0x697/0xea0
   tcp_conn_schedule+0x489/0x820
   ip_vs_in_hook+0x7bf/0x1f40
  Allocated by task 88:
   kmemdup_noprof+0x20/0x50
   register_ip_vs_app+0x12d/0x2c0
   __ip_vs_ftp_init+0x56/0x160 [ip_vs_ftp]
  Freed by task 104:
   kfree+0x131/0x3c0
   unregister_ip_vs_app+0x2f4/0x5b0
   unregister_pernet_operations+0x232/0x490
   unregister_pernet_subsys+0x1c/0x30
   __do_sys_delete_module+0x346/0x510

Use kfree_rcu() with the existing rcu_head to keep the parent alive until
these readers finish. Successful helper references already prevent normal
module unload, and incarnation RCU callbacks do not access the parent.

Fixes: 363c97d7435e ("ipvs: convert app locks")
Cc: stable@vger.kernel.org
Signed-off-by: Chengfeng Ye <nicoyip.dev@gmail.com>
Acked-by: Julian Anastasov <ja@ssi.bg>
Signed-off-by: Pablo Neira Ayuso <pablo@netfilter.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/netfilter/ipvs/ip_vs_app.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/net/netfilter/ipvs/ip_vs_app.c
+++ b/net/netfilter/ipvs/ip_vs_app.c
@@ -243,7 +243,7 @@ void unregister_ip_vs_app(struct netns_i
 		}
 
 		list_del(&a->a_list);
-		kfree(a);
+		kfree_rcu(a, rcu_head);
 
 		/* decrease the module use count */
 		ip_vs_use_count_dec();


