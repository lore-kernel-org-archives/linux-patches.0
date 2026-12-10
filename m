Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910330;
	b=XLhWEu7zK/23nqmnWdUOFO5RJ0YPy2GReBQ77A3ur7AwMld+QnziFRzASEcdUd/3F9kg
	 inPnnJPKzm89B13/XR1daq3BqEt837N6Zdwjg0cDzCnOzSN9V3HFIVTzqe372wFr2yQyK
	 BaFUby26uxKaceVNKKotOpr3T5M+wNoNtlKIHtmNBCbdP8MBMQERs1HedSDVC6qeM9eYL
	 mXKawVr6V35gR9G2XheMrfG4McNB4jHg6jPIjI8HrcIaBq8BxENj9tsPk45f8pKhkeXPf
	 ce7dSuqDizV4bl6cX8DVe18UIrs/Whb+z8wJ/eLrjRj4kv9Ks0Xd6yAPxQ3gUITLHUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZzwUSwdqAlFNG/77QIS8o2whd3L5D40/2K9zeVmbI0o=;
	b=xSPGMX+ooROXzDkgDdYo57BGIfHHVIFMeAoozCbeJIooA575QGzNi6pFNmPjOZ+ZbGYK
	 WMIje+FE5zzBZoz+JXgQSjjRmGLWjnGVc+SBwXrtIwPvJa2SCzbqn3UQ2pQhnK3FW+EYo
	 f2JOZuhMq3eJfp6An+cJr3wzAfqvwhJETaig4BLU0zsMaL2613YWNYzs1WTPm9l41Lu+w
	 7AKqMU/yQ1R4/p0NH7JxoyoX1cnIT/EipXusqAx0GQ9Q/XX/jDqZUSJlNL0HqbVN1rBgw
	 M37Q4ZZNVCZNAF5QttSTwT1d80aFJduG20Vl2xMlCyRF6gkvjyUlr9RN9ENG4G9znNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y0KEGZss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9264606A327;
	Thu, 10 Dec 2026 13:45:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Y0KEGZss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B3E421F0092B;
	Thu, 10 Dec 2026 13:45:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910330;
	bh=ZzwUSwdqAlFNG/77QIS8o2whd3L5D40/2K9zeVmbI0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y0KEGZssL5Y5AcnKO0jJrjmrjvliKNnx70DVOl4kHq4bRhi7vTD1EQGjtiSw72nAK
	 ceH1hy++os1o1sc6+8KptgbmMl4YzqGKiPZFnRsIYBNuD2XLmIc+k7xfHyOO5cuNWN
	 O2SxoiP0RpwzL+gBfwGIB68DmT5Fyv7+IOjoONso=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 072/509] net: add __sk_net_refcnt_upgrade() with a GFP mask
Date: Thu, 10 Dec 2026 14:33:39 +0100
Message-ID: <20261210134025.254709489@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

commit fc9aa6e5c0fa57edd281f9e892e300d5c25c5b28 upstream.

sk_net_refcnt_upgrade() gives a kernel socket a reference on its network
namespace, with a netns tracker allocated with GFP_KERNEL. The next
commit needs to do that for a socket created in atomic context: the
child of a kernel MPTCP listener, created when an MP_JOIN request is
accepted.

Add __sk_net_refcnt_upgrade(), taking the GFP mask to use, and make
sk_net_refcnt_upgrade() call it with GFP_KERNEL: no functional change
for the existing callers.

The 'Fixes' tag here below is the same as the one from the next commit:
this patch is needed to fix the issue introduced by this commit ID.

Fixes: 1729cf186d8a ("mptcp: create the listening socket for new port")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-7-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/net/sock.h |    1 +
 net/core/sock.c    |    9 +++++++--
 2 files changed, 8 insertions(+), 2 deletions(-)

--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -1839,6 +1839,7 @@ static inline bool sock_allow_reclassifi
 struct sock *sk_alloc(struct net *net, int family, gfp_t priority,
 		      struct proto *prot, int kern);
 void sk_free(struct sock *sk);
+void __sk_net_refcnt_upgrade(struct sock *sk, gfp_t gfp);
 void sk_net_refcnt_upgrade(struct sock *sk);
 void sk_destruct(struct sock *sk);
 struct sock *sk_clone(const struct sock *sk, const gfp_t priority, bool lock);
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2392,7 +2392,7 @@ static void __sk_destruct(struct rcu_hea
 	sk_prot_free(sk->sk_prot_creator, sk);
 }
 
-void sk_net_refcnt_upgrade(struct sock *sk)
+void __sk_net_refcnt_upgrade(struct sock *sk, gfp_t gfp)
 {
 	struct net *net = sock_net(sk);
 
@@ -2400,9 +2400,14 @@ void sk_net_refcnt_upgrade(struct sock *
 	__netns_tracker_free(net, &sk->ns_tracker, false);
 	net_passive_dec(net);
 	sk->sk_net_refcnt = 1;
-	get_net_track(net, &sk->ns_tracker, GFP_KERNEL);
+	get_net_track(net, &sk->ns_tracker, gfp);
 	sock_inuse_add(net, 1);
 }
+
+void sk_net_refcnt_upgrade(struct sock *sk)
+{
+	__sk_net_refcnt_upgrade(sk, GFP_KERNEL);
+}
 EXPORT_SYMBOL_GPL(sk_net_refcnt_upgrade);
 
 void sk_destruct(struct sock *sk)


