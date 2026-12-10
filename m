Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911396;
	b=A2UArLGuHdUHZexlskdrJYg6SnFGl62as/NoPSD9SBks7V4NnO/9GbaBbR+JwfOodtZM
	 hMaoJ4n6rbNMqMNQh3+0nz5xwPB6a+aJiARFMqmewYTwVhA91I+FDtHgRYLeI38hxF8WV
	 vFe7xlbsVeY+bH1CH3MGbyn5AikAuA68Vld/QMfH0GUrA1CWoj5Qrga5eTiRHjwviZVcv
	 +g/wv0Gl7BZl1rRc/1YJtEtcuMzsxPc2oCxezMp8K9JQ10v5H31f6lIc+GG3gbeRD0CoQ
	 1+OUEdzDZ+UWZJhCFoRi78eujO2YuuPZh3/g89BfZDYMdkR4hwn1xtPzcFGwhVB3+dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911396;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=r2NUeF4dRHUsDSGKcPdr59Y7nf1yEcHSOy1Ve/sOMTM=;
	b=RlVYxGaRrpVihXRS0n4JsZcort15ZF1pdsZBMLmtwRdv6VaMDocDDK9iVGoOwkfjouyW
	 i5LVg3Oh+/GjfwgbOsORRPJRL7l11WpmANKu0TDYF7EJgtRtWcKIpIYV8GjT/A9JrUFgS
	 2wfoAtaOISRuYyynfaPqinA/PEejlPVb68ydfaAV6JOpCCxBGgekyS71bS56dzGbERHOc
	 jbbFV3C/+DkedXrvEdakRpumBcxcO0V7lNb+Ep4BLKzywzz0ywS4BdTcLlsEjG2RqJe69
	 FVnvJBNEbEis41LWNPam9dYVtNoIfUrcVzUsL0MKAkEFAXJSlohtAIo2tuKu1YxOJtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jIBf7lcz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 126EA606A338;
	Thu, 10 Dec 2026 14:03:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jIBf7lcz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 674621F00A17;
	Thu, 10 Dec 2026 14:03:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911395;
	bh=r2NUeF4dRHUsDSGKcPdr59Y7nf1yEcHSOy1Ve/sOMTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jIBf7lcz817hFVNxE8tuXv13mMQc8lpBtFsdDTwisTPwQz8sIQ9higtf4nTudAKHr
	 Bi2DXGwsch7ZETdBqU+M+ragjbn8B/QqqAqPGp3dnp3hp7Sr9TFRVS/BOraMzY8r+v
	 zbuH5JMvShxXoOiCgeMJKjHekL8uc48F6uI0ibms=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 413/509] tcp: drain the queues of a listen() that fails
Date: Thu, 10 Dec 2026 14:39:20 +0100
Message-ID: <20261210134034.336097848@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 90fecf4749729166fc823ffe101d27e595cb5fde ]

If listen() fails on a TCP socket that has listened before, the sockets
of connections from the earlier listen() can leak, together with their
network namespace.

inet_csk_listen_start() sets TCP_LISTEN before it calls get_port() and
hash(), and its error path sets TCP_CLOSE again, then purges the Fast
Open RST queue since commit 342e62fd34c2 ("tcp: purge Fast Open RST
queue when listen() fails"), but not the accept queue. Pending request
socks outlive an earlier listen() and still point to the socket, so in
TCP_LISTEN, inet_csk_reqsk_queue_add() adds them to the accept queue,
with their new child. These entries, and the sockets that they hold,
are never freed, since close() drains this queue only in TCP_LISTEN and
the next listen() stores NULL in rskq_accept_head.

The fix used here is to call inet_csk_listen_stop() after the error path
sets TCP_CLOSE, which also purges the RST queue, except for an MPTCP
subflow, which needs mptcp_subflow_queue_clean() first: only its RST
queue is purged here, and mptcp_listen() has to drain its accept queue,
which is done in the next patch, "mptcp: drain the queues of a listen()
that fails".

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
run as an unprivileged user: listen() failing with EADDRINUSE in a loop,
while the connections of an earlier listen() complete. Without this
patch, sockets were leaked, and network namespaces too when each round
was in its own one, without any message from the kernel:

  result: request socks: 10000 made, 2535 left. Sockets: 33373 made, 5070 left
  [...]
  result: namespaces: 1000 made, 694 taken down, 306 left

Fixes: 079096f103fa ("tcp/dccp: install syn_recv requests into ehash table")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comments. Commit message: how the issue was found, and its
  symptoms. On top of commit 342e62fd34c2, with a Fixes tag for the
  accept queue. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-1-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv4/inet_connection_sock.c |   12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

--- a/net/ipv4/inet_connection_sock.c
+++ b/net/ipv4/inet_connection_sock.c
@@ -1384,8 +1384,8 @@ int inet_csk_listen_start(struct sock *s
 
 	/* There is race window here: we announce ourselves listening,
 	 * but this transition is still not validated by get_port().
-	 * It is OK, because this socket enters to hash table only
-	 * after validation is complete.
+	 * This socket enters to hash table only after validation is
+	 * complete, but reqs of an earlier listen() may queue children.
 	 */
 	bound = !!icsk->icsk_bind_hash;
 	inet_sk_state_store(sk, TCP_LISTEN);
@@ -1409,9 +1409,13 @@ int inet_csk_listen_start(struct sock *s
 
 	/* A Fast Open child accepted before a previous shutdown() of this
 	 * listener might have queued its request in rskq_rst_head while
-	 * we were transiently in TCP_LISTEN state.
+	 * we were transiently in TCP_LISTEN state. The accept queue of an
+	 * MPTCP subflow is drained by mptcp_listen().
 	 */
-	reqsk_fastopen_purge_rst(&icsk->icsk_accept_queue);
+	if (sk_is_mptcp(sk))
+		reqsk_fastopen_purge_rst(&icsk->icsk_accept_queue);
+	else
+		inet_csk_listen_stop(sk);
 	return err;
 }
 


