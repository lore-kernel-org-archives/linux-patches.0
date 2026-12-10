Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915687;
	b=pL0xkRw9/N6EJrZU28A3mmdEtxI6nxUQq3Uj8/7DDC90rHdwy/43zI8VqLivkktgJEZ3
	 lWG4EdqwYgxtzQQ7f9NoQEc3TMSUFLrKHiNxNbRqfOfDxrvseqGGuiKEoEpmRZrfHLtOv
	 0zD+ZRTvC2IDbfh+bnwUyO0fXclK8Ivi3L9SLb4AlcCVTFdhNrBE8xQIffufuRcCYUCI1
	 ho4NTrZ/HY8QSfhY9p+Ok/6iBfRXa7oZOA7IlT9S/Gy1gYrqOBgKGSnh8O08dRAYxQWrV
	 JGyN9oNr2cDL365CGq5bRnd/J8E+nI3os01NN4ZhuqsuYiVKa80QTI64g3maze2mokw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915687;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oBmltvygVEkXaosOTAckA8dzP83NFvf24Xd8cpNFA6g=;
	b=Zz1ag8W4JxF6BOMfmwBiN4fzwzZELrJL//dFAezC0/zWT7obavwdkVaqDr6rZQ/JDn/j
	 59FzwqguMVztVSU5vXdSoC3oMKrrQ/BSIgYKh9A6CNp8jQSYSoJzhnNCtc7+mJgAuOVYp
	 KC9ooeijCl9T/lQ2ZvRnmIDnaOMWao936hQ9J5nKuEPwvXdnEuluwQOVLsTmVRc1qbKHu
	 +JahkbDVDQN2LdhgRtl0hOktNH9OUGIeMrH79UG8D1ztAhCv2LDZfFtALMb5t0nQnRhVA
	 z4195v/Cz4W2XPMSkSaudULTJqc53OErOofwIjdRW5r1xdcU1iSvo7XmCbrnV9vblZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rOvEyCTf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5800F606A31D;
	Thu, 10 Dec 2026 15:14:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rOvEyCTf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9F0F1F0092B;
	Thu, 10 Dec 2026 15:14:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915687;
	bh=oBmltvygVEkXaosOTAckA8dzP83NFvf24Xd8cpNFA6g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rOvEyCTfK8SN6/klMIeL4lCVz4bPhTeIo8fNiIxL08DW1ZWIfo/bA1tpbyo3h6MLZ
	 H7zUVktY9Ue/nPh2cepFIboy8LofzGBTvUKnJMEACqI/QhXDd+hTz+FGuLJ8mIuXyc
	 3Vr2h/5f6M7VriqJzzGJauYDIiD33MDXxT1U4FlA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 121/502] net: add __sk_net_refcnt_upgrade() with a GFP mask
Date: Thu, 10 Dec 2026 14:34:29 +0100
Message-ID: <20261210134026.415785104@linuxfoundation.org>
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
@@ -1912,6 +1912,7 @@ static inline bool sock_allow_reclassifi
 struct sock *sk_alloc(struct net *net, int family, gfp_t priority,
 		      struct proto *prot, int kern);
 void sk_free(struct sock *sk);
+void __sk_net_refcnt_upgrade(struct sock *sk, gfp_t gfp);
 void sk_net_refcnt_upgrade(struct sock *sk);
 void sk_destruct(struct sock *sk);
 struct sock *sk_clone_lock(const struct sock *sk, const gfp_t priority);
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -2235,7 +2235,7 @@ static void __sk_destruct(struct rcu_hea
 	sk_prot_free(sk->sk_prot_creator, sk);
 }
 
-void sk_net_refcnt_upgrade(struct sock *sk)
+void __sk_net_refcnt_upgrade(struct sock *sk, gfp_t gfp)
 {
 	struct net *net = sock_net(sk);
 
@@ -2243,9 +2243,14 @@ void sk_net_refcnt_upgrade(struct sock *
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


