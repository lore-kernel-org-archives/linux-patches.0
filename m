Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436309;
	b=rjI5iMLA1712siLOtUc7i1dK6UTzCgh+39/AIUxpmyAMKCaNIKtHvKq+dmhzr5JMrSvq
	 +KViQFVdnszCyoqvCK8tf+aVmacYmWwgNGlHcPqZWE6vnDY5fAso+YSrpOw+Ws/M1KlI0
	 l5czCxWabcUVrFJkwhB+zp6Ich52qxXvJlZxlW7kH5yKiK7j6CUwGWV7OQJ8iVAr2iALY
	 7KEZRnVHkcsL+a5lxuY3gOm3sVGp2AFTbsNU17a4ixdMANQwV1srRX2xrnB5ZCYq94V9E
	 w4TU6r6+KWyeb06uT92i/4gA14DiKYj1DUg0/BMHS6wOfdELbnDBdsO/Eu5GmjfqY9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436309;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ho53EMcvPQBmh2UdPc4z7Pl0t9xh0qo3xX77wF7/igE=;
	b=jpSCJz0emfJSS2PowgTPj7reGbnm9t470Fn1ggbgp0OySo62GfYKqaOmq3lZMUmr/or3
	 ASzOycjAPHQI8UCZ4sfV84HpIRBSu+Y7F9LuEipx46OYQJ1th1H+agBqF1CwZV7azA4KV
	 M7qxEoSc8Z6TBSuTVKwkbX3vPLPtyvlxO3Rl91yidzDEdnK9BmowgfCB5Y3rZPx0kbMZz
	 dhgpihZ1n7F6wGV5vYMJmp2efb/nDFzQxtFE8kNvM53ehGZoeYGvktPA/rk4fuOywFJH1
	 YOEhks7D3jBYDtrg+7xLMY+FQlRsnvYAi9z4SbKh6FEMMvEje/XWTDIivTm3MvH4OPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DEYrpdAh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF912606A31D;
	Wed, 16 Dec 2026 15:51:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DEYrpdAh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EE7E1F00936;
	Wed, 16 Dec 2026 15:51:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436309;
	bh=ho53EMcvPQBmh2UdPc4z7Pl0t9xh0qo3xX77wF7/igE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DEYrpdAh7eiDsN+PM39wGnfSS3M2GKKw5HujbO44oJWkOkvyWLWcvDEE5J0Ok4j14
	 mz7GFSn90kk6qyOj0q7eJvpnIliRqMACZsnrcvpZSc7sLNFkAg3XWywSQxfvkORCry
	 mx3DtVDZ13t0McqIcZShgqrLhbX8SEICayKxel0Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Mat Martineau <martineau@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 1010/1124] mptcp: dont charge a shared page twice at accept()
Date: Wed, 16 Dec 2026 15:52:31 +0100
Message-ID: <20261216145408.069630551@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit 224b448247370fd0c58401d3bd758d1cb9702be0 upstream.

accept() of an MPTCP connection that has already received data can leak
one page of memory cgroup charge, and the leaked charges can get the
server OOM killed.

At accept(), __inet_accept() charges the MPTCP socket (msk) for the
memory that it holds, rounded up to whole pages, and
mptcp_graft_subflows() does the same for each subflow. A page is
uncharged only once, when the socket that holds it releases it, so
rounding up each socket on its own is only correct while each page
belongs to one socket. But for each skb that the msk takes over from a
subflow, it borrows skb->truesize bytes from the pages that the subflow
reserved, so the two can share a page:

    reserved by the subflow      4096 bytes  1 page
      now held by the msk         896 bytes  charged for 1 page
      still held by the subflow  3200 bytes  charged for 1 page

The fix used here is to keep a running sum of what the msk and its
subflows hold, and to let the new mptcp_charge_subflow() charge each
subflow only for the pages that it adds to the rounded-up sum.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch:
an MPTCP server in a memory cgroup, the first byte of the client
arriving before accept(). Without this patch, 4096 bytes stayed charged
to the memory cgroup for each connection, after its end:

  SNAP label=after-1000 rounds=1000 sockets_left_in_srv=0 [...] c_sock=4096000 [...]
  SNAP label=after-5000 rounds=5000 sockets_left_in_srv=0 [...] c_sock=20480000 [...]

With a memory limit, the original version of this patch reported that
the server was killed by the OOM killer after about 14,400 connections.

Fixes: 9db5b3cec4ec ("mptcp: borrow forward memory from subflow")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Commit message: how the issue was found, and its
  symptoms. ]
Reviewed-by: Mat Martineau <martineau@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-8-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |   21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4446,10 +4446,26 @@ unlock:
 	return err;
 }
 
+/* Similar to __sk_charge(), but the msk and its subflows share pages */
+static int mptcp_charge_subflow(struct sock *sk, struct sock *ssk, int mem)
+{
+	int new_mem = mem + ssk->sk_forward_alloc +
+		      atomic_read(&ssk->sk_rmem_alloc);
+	int amt = sk_mem_pages(new_mem) - sk_mem_pages(mem);
+	gfp_t gfp = GFP_KERNEL | __GFP_NOFAIL;
+
+	mem_cgroup_sk_inherit(sk, ssk);
+	if (amt > 0)
+		mem_cgroup_sk_charge(ssk, amt, gfp);
+	kmem_cache_charge(ssk, gfp);
+	return new_mem;
+}
+
 static void mptcp_graft_subflows(struct sock *sk)
 {
 	struct mptcp_subflow_context *subflow;
 	struct mptcp_sock *msk = mptcp_sk(sk);
+	int mem;
 
 	if (mem_cgroup_sockets_enabled) {
 		LIST_HEAD(join_list);
@@ -4467,6 +4483,9 @@ static void mptcp_graft_subflows(struct
 		__mptcp_flush_join_list(sk, &join_list);
 	}
 
+	/* What __inet_accept() just charged for the msk, before rounding up. */
+	mem = sk->sk_forward_alloc + atomic_read(&sk->sk_rmem_alloc);
+
 	mptcp_for_each_subflow(msk, subflow) {
 		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
 
@@ -4482,7 +4501,7 @@ static void mptcp_graft_subflows(struct
 			goto unlock;
 
 		__mptcp_inherit_cgrp_data(sk, ssk);
-		__mptcp_inherit_memcg(sk, ssk, GFP_KERNEL);
+		mem = mptcp_charge_subflow(sk, ssk, mem);
 
 unlock:
 		release_sock(ssk);


