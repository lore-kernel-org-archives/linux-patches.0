Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436793;
	b=b4m9K+WDCTfz+XI/GTNqfYTtzYvSpnzcdQp85ciFTbtgIAb6UKcbKG/Huc+4uwtG5tre
	 as/sLg08BDCHagz+UeLgdZyikyMLi5/ibQfOo4foco0PIaSd3jwr4Z1L/G1qJIovBWdv2
	 RmOSl3ISKTRP4rLni00TIwXDoTudNJoPlm8d3hm4/MEtA6G2q2LEvtklLdSmwxBqAhn5w
	 KOG6ZEbV1b/DngyeQj0OSmKwN327pqcUpyo8/YQO3UazDmTJvAS4/UEhMwDTKd9ZdL0wG
	 U639lOFmKuKd9jHtSdIsef9Wj84yb/jE9xbLkfUzSEonXh7Jac3giISzZ4DFLop4m0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436793;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=RIJdupn5GYAu0zrbKG+eGWT1GQj6Zo51x45N8WCAeNE=;
	b=gnq26sjR/6KE91ZwtPgGdxiaI15a8cok/1F+8fRcvYIutqe3w/eUdP3N88YCeRvlv2Cs
	 oAzoL39HXzMHxPOXQkaPHlt6HBzeFKxmOZtGoPMqIVwHC7wvYFAf0W2BfefuoRwcTjK+d
	 aTUL7BkheqjAcJX0h7/NYezHyo7yCxgM2r1Haf1nky5rb6OBgKQf33wZW8IsLCQM+OSzX
	 YvINg80ibHzMpuNdIrSaLyWFSi+XUP4P8NQoD+QdlHJT6mNJS1+JdDZLYZH4vk7iV1qXn
	 t90ZzQBW0muGWb2bSjfzM8tGiLjLLrzukxy56vd9ObEq9wkir7tNw9jC1dvNvd5G56g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PcJEfPgY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD3C8606A338;
	Wed, 16 Dec 2026 15:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PcJEfPgY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24AB11F00936;
	Wed, 16 Dec 2026 15:59:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436793;
	bh=RIJdupn5GYAu0zrbKG+eGWT1GQj6Zo51x45N8WCAeNE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PcJEfPgYHEFZhg6sHM9FamhBWFUeuhYoA8X74t/p/jY9wXajMA7RndNTIVoYIODKz
	 Uh3oGjHtBVZpgyrK9P4SPfX0URJfTdIW2UuljJYZYDDXrJM2EBV0FeBz86pFFqEluh
	 hQvtlJv1b1JKrRIZgNCs3zmHMHIJK9V4zxouJv0c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 022/986] bpf: Factor out __do_call_rcu_ttrace()
Date: Wed, 16 Dec 2026 15:38:01 +0100
Message-ID: <20261216145329.974465516@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

commit 47f4f695cec1eb82d961fdb466cd7c99d2865b7c upstream.

Move the part of do_call_rcu_ttrace() that runs after
call_rcu_ttrace_in_progress is set into __do_call_rcu_ttrace().
The next patch will call it from __free_rcu().
No functional change.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://lore.kernel.org/bpf/20260930095920.601738-2-alexei.starovoitov@gmail.com
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/memalloc.c | 27 +++++++++++++++++----------
 1 file changed, 17 insertions(+), 10 deletions(-)

diff --git a/kernel/bpf/memalloc.c b/kernel/bpf/memalloc.c
index ed69c895cf865..2ae1cad68f8d2 100644
--- a/kernel/bpf/memalloc.c
+++ b/kernel/bpf/memalloc.c
@@ -309,19 +309,10 @@ static void enque_to_free(struct bpf_mem_cache *c, void *obj)
 	llist_add(llnode, &c->free_by_rcu_ttrace);
 }
 
-static void do_call_rcu_ttrace(struct bpf_mem_cache *c)
+static void __do_call_rcu_ttrace(struct bpf_mem_cache *c)
 {
 	struct llist_node *llnode, *t;
 
-	if (atomic_xchg(&c->call_rcu_ttrace_in_progress, 1)) {
-		if (unlikely(READ_ONCE(c->draining))) {
-			scoped_guard(raw_spinlock_irqsave, &c->lock)
-				llnode = llist_del_all(&c->free_by_rcu_ttrace);
-			free_all(c, llnode, !!c->percpu_size);
-		}
-		return;
-	}
-
 	WARN_ON_ONCE(!llist_empty(&c->waiting_for_gp_ttrace));
 	llist_for_each_safe(llnode, t, llist_del_all(&c->free_by_rcu_ttrace))
 		llist_add(llnode, &c->waiting_for_gp_ttrace);
@@ -339,6 +330,22 @@ static void do_call_rcu_ttrace(struct bpf_mem_cache *c)
 	call_rcu_tasks_trace(&c->rcu_ttrace, __free_rcu_tasks_trace);
 }
 
+static void do_call_rcu_ttrace(struct bpf_mem_cache *c)
+{
+	struct llist_node *llnode;
+
+	if (atomic_xchg(&c->call_rcu_ttrace_in_progress, 1)) {
+		if (unlikely(READ_ONCE(c->draining))) {
+			scoped_guard(raw_spinlock_irqsave, &c->lock)
+				llnode = llist_del_all(&c->free_by_rcu_ttrace);
+			free_all(c, llnode, !!c->percpu_size);
+		}
+		return;
+	}
+
+	__do_call_rcu_ttrace(c);
+}
+
 static void free_bulk(struct bpf_mem_cache *c)
 {
 	struct bpf_mem_cache *tgt = c->tgt;
-- 
2.53.0



