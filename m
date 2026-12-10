Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911805;
	b=tRFZBS3nHLeaRPZcC17Nn2KrLzYoIWek2r6IduC8ScQh222JsM7nDr5qOuTtXgDz1xM2
	 2Yo4dRxGDg82BCsHNESL5dGY5BfTtUX7d/0XZxFC4LhbPuPHZ2rKT3vCaMXLqMM11qKE0
	 8xvfYlJmvG+b5jfReasPpidi3s4uBFxlVN9nmZaILCydhcVdTFHuqpCi/dAGXNdWzb69a
	 Nlb7zQLbfwE8xtcrplY7tyvaD5VimMFYEvaLEG/02Cg+uwGAkW8IWUG0qbN6M8G8SG+VF
	 Yr0E2Je6bBEhHpp5AOIeay4v1AIRTPXx/MmaElIDFYSw7EcfO5+5IE7WayY+pPGH/Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911805;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aIB41n84RowvWeaXiSUT6fxcE4vnNLPPXF8HJAWgfoQ=;
	b=nITVDBYLVKh8vtALiB8y5W/uDNyVuq0ap8KryFn7L2hIzwougt58/0zYg6xdUwaw4ijD
	 olRl1mLgCAQkzwrcPA/5UZvGk2rBguU5l0M+qEQPpAkCpS65bA21obqyuSfRCGh9xHmbI
	 o7juKSsMWGVeYqEKR4vYdHjEBk84Ru973fSukO3ODbdoMRrwK2rJmS5aIExQZVb86mzIv
	 OnbdQ6+4JRaucD+T5lRpTQIipDHOhtJ7k0bcWgtPaatl45meoCAiIG6glFDbfTkOd8KBm
	 LML7TumiNVTzm7SFQA38XfHhfR3U/Q0H55oRxvb+12S58pme6smCF01lHYlRQ7gDctQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="DBWZS/Uu";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BB64606A325;
	Thu, 10 Dec 2026 14:10:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DBWZS/Uu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF4571F0092B;
	Thu, 10 Dec 2026 14:10:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911805;
	bh=aIB41n84RowvWeaXiSUT6fxcE4vnNLPPXF8HJAWgfoQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DBWZS/Uud8eL4MP/s0uz4QMcDsZxjWCMryjPURDf32zjjC8ysKbXcXx/KtsLEHBEJ
	 aZ+Rh1U/xJ3cL5ADJN7zgRLhPdsy2Ie6QWPoLPgop+C+3QI9nfw7gQCKqnthHjgNiF
	 nA0sz4aL7hiuu/0mdVyCoszp2WwWwHlPrFRb4Aew=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 088/588] net: add __sk_net_refcnt_upgrade() with a GFP mask
Date: Thu, 10 Dec 2026 14:32:40 +0100
Message-ID: <20261210134034.342318511@linuxfoundation.org>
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
@@ -1811,6 +1811,7 @@ static inline bool sock_allow_reclassifi
 struct sock *sk_alloc(struct net *net, int family, gfp_t priority,
 		      struct proto *prot, int kern);
 void sk_free(struct sock *sk);
+void __sk_net_refcnt_upgrade(struct sock *sk, gfp_t gfp);
 void sk_net_refcnt_upgrade(struct sock *sk);
 void sk_destruct(struct sock *sk);
 struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority);
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2371,7 +2371,7 @@ static void __sk_destruct(struct rcu_hea
 	sk_prot_free(sk->sk_prot_creator, sk);
 }
 
-void sk_net_refcnt_upgrade(struct sock *sk)
+void __sk_net_refcnt_upgrade(struct sock *sk, gfp_t gfp)
 {
 	struct net *net = sock_net(sk);
 
@@ -2379,9 +2379,14 @@ void sk_net_refcnt_upgrade(struct sock *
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


