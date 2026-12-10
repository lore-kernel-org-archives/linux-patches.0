Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913439;
	b=yuP/F7eHSAUqC0U14vmV1O3hqL/F8IS4vsgl3YNsXD6eambHPYkmhr4l5U3u1sWjlQgi
	 g7tHXJIqM0pHGKtg9x0/z56Ll7BoeA+emXFWDUBAdQYE3xPia3TtEdjpYCFyPiw5/3d1r
	 csNflC3Bl60NdU+BspNyQU2T9x5/YIe+lEPNM3HaCDB5eq6uzv+8v8nB33yPQSVCyRnAK
	 KGwZpyv5TBZlD3YxGJKGOIPiGPXJw54T/YxbNnf6ZeUbYiu4lHdBWn5UcRzfGcGIf/R0x
	 OJ6jIDbRJvkiJ1fgjLH1kceakKodfFTtOX1UdypKZV79iuyqeD1VKMccHJoPA2PTmEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hdlTvbX7D3ENGpZrGraU07VPGcW5YxFJ2hvX3zfZdG4=;
	b=WoqM9ZpmOlATq3ORfxvQYyPQ+WcycxaHKV+BFgeRgVlGO3pPHSvMLrkLKQQ0v8UirNLd
	 CAYQCTssLfn9zXatXJJcx5rgUWhhxMx4w2S3rgYdSSnMyRe9E0zTJN7LtbHS4O6IM5Aa6
	 zxQhzCkJLdn8mbCv+jVfuiy/dTLwwRiWQ4O6d9PUQmYiqILbWKKoc74DYYHvQSFngd93q
	 HEjkrkbvJF16auQs7k7La/bvZDvNtgpeqGvfsE6mHqOYVfkpyfuYoE8sxgootsLXu7aYa
	 RCC6o/5uVfV7tQwc/UH3zTnrELLSz4jDHiH/C+Q5VT45B6gSJCw8FJYQPAUVclGD7Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e6vLTzX4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06DE606A31A;
	Thu, 10 Dec 2026 14:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=e6vLTzX4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8E481F00A11;
	Thu, 10 Dec 2026 14:37:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913439;
	bh=hdlTvbX7D3ENGpZrGraU07VPGcW5YxFJ2hvX3zfZdG4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=e6vLTzX4OIMap5op5Jx1782OCdBArOqDERkU9qf8y6dGrPbt9AtFntpH7IRUTO9fB
	 VFa4ZvY3NnGb5uHuVgBcAAUMEm7KhHhnVWc14CJl1FsG09n+sjkAv+Kdd8u9yY3z5A
	 LH/WLEuyd8xQmWaOWGuwJg3KeHZ98KE/dbtUZTMo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Xin Long <lucien.xin@gmail.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 497/588] net: Add sk_clone().
Date: Thu, 10 Dec 2026 14:39:29 +0100
Message-ID: <20261210134044.589630663@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 151b98d10ef7c3174465e409b99d8762e7e8de60 ]

sctp_accept() will use sk_clone_lock(), but it will be called
with the parent socket locked, and sctp_migrate() acquires the
child lock later.

Let's add no lock version of sk_clone_lock().

Note that lockdep complains if we simply use bh_lock_sock_nested().

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Xin Long <lucien.xin@gmail.com>
Link: https://patch.msgid.link/20251023231751.4168390-5-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: ff73a2bb558f ("net: initialize sk_peer_lock in cloned sockets")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/net/sock.h |    7 ++++++-
 net/core/sock.c    |   24 ++++++++++++++++--------
 2 files changed, 22 insertions(+), 9 deletions(-)

--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -1814,7 +1814,12 @@ void sk_free(struct sock *sk);
 void __sk_net_refcnt_upgrade(struct sock *sk, gfp_t gfp);
 void sk_net_refcnt_upgrade(struct sock *sk);
 void sk_destruct(struct sock *sk);
-struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority);
+struct sock *sk_clone(const struct sock *sk, const gfp_t priority, bool lock);
+
+static inline struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
+{
+	return sk_clone(sk, priority, true);
+}
 
 struct sk_buff *sock_wmalloc(struct sock *sk, unsigned long size, int force,
 			     gfp_t priority);
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2454,13 +2454,16 @@ static void sk_init_common(struct sock *
 }
 
 /**
- *	sk_clone_lock - clone a socket, and lock its clone
- *	@sk: the socket to clone
- *	@priority: for allocation (%GFP_KERNEL, %GFP_ATOMIC, etc)
+ * sk_clone - clone a socket
+ * @sk: the socket to clone
+ * @priority: for allocation (%GFP_KERNEL, %GFP_ATOMIC, etc)
+ * @lock: if true, lock the cloned sk
  *
- *	Caller must unlock socket even in error path (bh_unlock_sock(newsk))
+ * If @lock is true, the clone is locked by bh_lock_sock(), and
+ * caller must unlock socket even in error path by bh_unlock_sock().
  */
-struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority)
+struct sock *sk_clone(const struct sock *sk, const gfp_t priority,
+		      bool lock)
 {
 	struct proto *prot = READ_ONCE(sk->sk_prot);
 	struct sk_filter *filter;
@@ -2495,9 +2498,13 @@ struct sock *sk_clone_lock(const struct
 		__netns_tracker_alloc(sock_net(newsk), &newsk->ns_tracker,
 				      false, priority);
 	}
+
 	sk_node_init(&newsk->sk_node);
 	sock_lock_init(newsk);
-	bh_lock_sock(newsk);
+
+	if (lock)
+		bh_lock_sock(newsk);
+
 	newsk->sk_backlog.head	= newsk->sk_backlog.tail = NULL;
 	newsk->sk_backlog.len = 0;
 
@@ -2589,12 +2596,13 @@ free:
 	 * destructor and make plain sk_free()
 	 */
 	newsk->sk_destruct = NULL;
-	bh_unlock_sock(newsk);
+	if (lock)
+		bh_unlock_sock(newsk);
 	sk_free(newsk);
 	newsk = NULL;
 	goto out;
 }
-EXPORT_SYMBOL_GPL(sk_clone_lock);
+EXPORT_SYMBOL_GPL(sk_clone);
 
 static u32 sk_dst_gso_max_size(struct sock *sk, const struct net_device *dev)
 {


