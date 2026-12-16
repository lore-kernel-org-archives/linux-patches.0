Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444254;
	b=NIvolBwq+qjjf12xaZSEsdWMPnktBbFh5N98+encsq/iH7jFXn+aq2DnQm4pMa734xEs
	 5daRNoNkpf7Z0zoW29R8H5JExR8LghCHSHXPuEN1qyOAwUc2qchETq2zSK4f1XkXcwF3m
	 qLMj51gnD5y1jgkvT2/A+t8096/rn8lkXuC28r5rdCaLtY0DEsmk/kJcBbu/TNI9Y3ofj
	 yplpHBb3TuWkjwaWyXJF7cjESjoHOuvXU1lldRTZ8PN9YCNA1cudSTrKgbDiggQ6Z3zTK
	 7rfvAcAy3/0xtgekTKV7CTh8CUe9qxVbcMJGvMYHQaxCVP1AbSsmktj9NozkYBpovPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444254;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TDjRv+TiJoM3etjCvK3K/rd/78gIz8Oj6DFOoxV4oZ8=;
	b=kU4PDjukXdkQ2bpzREIEvt1kGZ/CBB9y30ywLFc9z0/zdidr626lr5PexuXPaiEB+0lT
	 KC1GYKp37aE/eMLxsmNZfl1QVtqURXACv69np+uq5YFNwWj3kq+9N91/Zt8YD/f4npvPI
	 pRpids/RlqkpMXL8UYKU7iYWYELWYKPTmNEBaRMUSxMnXTdVTofoNlT9q7fVuz14MUvT7
	 0Jfijb9uC/nA5wuM5p6ilLlQ7cOo0PDSoURSObEnbhhvC5OwbgzpUScI+X6P5KGNVglCJ
	 NFMOu0LrGaDHSM10Bx1CvddCzu5aPg4vtX2NUtXAhXkW2A9KeYTHR7Xj+O4kmFgEryQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x8igJ1EJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB0AA60A2600;
	Wed, 16 Dec 2026 18:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=x8igJ1EJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AD461F00936;
	Wed, 16 Dec 2026 18:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444253;
	bh=TDjRv+TiJoM3etjCvK3K/rd/78gIz8Oj6DFOoxV4oZ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=x8igJ1EJQZlhYCD6Jj/VVXTr7LYib8+0D5881MhGnc5hodtGp7r9wCjUIt8FlZB6x
	 IdNinHXKYRlSnDB2xpX/fp7t81Emb1BM8wS5lEU0+sKeB9DueF9ka+6QrKTRSKgNtz
	 AaaGw29DCKs43emmB3oWC9UOpjsvIsnqiXBjLeME=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 048/540] mptcp: drain the queues of a listen() that fails
Date: Wed, 16 Dec 2026 15:45:05 +0100
Message-ID: <20261216145247.502842959@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Chris Mason <mason@kernel.org>

[ Upstream commit 767e6df884410553d22b576302e9b79487978645 ]

Sockets and their network namespace can leak, if a handshake completes
while listen() fails on an MPTCP socket that has listened before.

mptcp_listen() passes the first subflow through __inet_listen_sk() to
inet_csk_listen_start(), which sets TCP_LISTEN, then calls get_port()
and hash(), and sets TCP_CLOSE again if either fails. Until then the
subflow is in TCP_LISTEN, so a request sock of a previous listen() that
still points to it can get a new child and be added to the subflow's
accept queue. But neither close() nor the next listen() frees what is
queued, and the earlier commit "tcp: drain the queues of a listen() that
fails" only purges the RST queue of an MPTCP subflow, which needs
mptcp_subflow_queue_clean() before a drain.

The fix used here is to call mptcp_subflow_queue_clean() and then
inet_csk_listen_stop() on the subflow in mptcp_listen(), if
__inet_listen_sk() returns an error with the subflow in TCP_CLOSE.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer of the previous commit, modified to use MPTCP
sockets, on both sides. Without this patch, sockets were leaked, and
network namespaces too when each round was in its own one, without any
message from the kernel:

  result: request socks: 10000 made, 1151 left. Sockets: 64982 made, 5755 left
  [...]
  result: namespaces: 1000 made, 923 taken down, 77 left

Fixes: 76e2a55d1625 ("mptcp: better msk-level shutdown.")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Add a Fixes tag. Commit message: how the issue was
  found, and its symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-2-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Reacquired the subflow lock on listen failure because inet_listen() releases it before returning, unlike __inet_listen_sk(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index 9d315b2c2c62e..ea69285d7f185 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4069,6 +4069,17 @@ static int mptcp_listen(struct socket *sock, int backlog)
 	sock_set_flag(sk, SOCK_RCU_FREE);
 
 	err = ssock->ops->listen(ssock, backlog);
+	if (err) {
+		struct sock *ssk = ssock->sk;
+
+		lock_sock_nested(ssk, SINGLE_DEPTH_NESTING);
+		if (ssk->sk_state == TCP_CLOSE) {
+			/* inet_csk_listen_start() leaves this drain to MPTCP */
+			mptcp_subflow_queue_clean(sk, ssk);
+			inet_csk_listen_stop(ssk);
+		}
+		release_sock(ssk);
+	}
 	inet_sk_state_store(sk, inet_sk_state_load(ssock->sk));
 	if (!err)
 		mptcp_copy_inaddrs(sk, ssock->sk);
-- 
2.53.0



