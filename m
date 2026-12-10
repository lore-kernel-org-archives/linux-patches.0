Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916720;
	b=HXBsZBz+aTftC2nmoANY9AS9vG14AcbLPvUALDxfliX1g8X0RBTLGMnVuV9DXg4sDdFQ
	 A53UUsVrNvGonImytDh8yW3SXy2Azzvc+C5NFhk/MlqkT3m0waJx21LMHgrO/6wxCvi1Q
	 QMzjq1wnK1mCxEdk7ozS9L00c4pxQrB5bha89paRoWDAgfANaACyEB46Kf/ob93CLPHJJ
	 eGl/bmbLhYMgN0sZ50sD3woJ62WnulBnX/K8IvE0jT/RgOIQw/LNudKLoGAy9/o+Y2Qa9
	 t+w9GZy+9LsOMbyFQKvJ/FoX+EnfdJM9w93OcGYNWW1poc+V469cQB+yazp0gHvbqBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916720;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3nsY0b60JSrMRWRIadY9IIZ3ypF1nCpDpQPedYqaEo0=;
	b=Ux8M8sicxJqKLAsqM0qg374OCzQ4h74PC3InJLTNXZ3r/Z9QoJ3d/JQv9ZAdpww3I9h1
	 gC4DyQoSMRHJMWrD9smTRzvuFXrktYaGCmAVvpIPOsZ1qX6fqA40mQEbwE9+xv7WVHmh+
	 TKMdoQf+taEw/ArednhoJiiIKlvNfJKe1YkN5iJt0XciInSIukpHRsCLFLKXtTbrptPZ7
	 58LN6nMVdzuRb2/6Hv0v/q4I7bW9jkMpuQU7JYnLFhov1ePAnzoFD5JdSdrhW5wEG1v9F
	 I/8ZLNvwIzlLLNlXQDuqcc694ECB9rWSU6eDFibN4Fzj8d1rJEyzEhei9dyPqTO1THQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mqT4On8a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58827606A325;
	Thu, 10 Dec 2026 15:32:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mqT4On8a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9FFB1F0092B;
	Thu, 10 Dec 2026 15:31:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916720;
	bh=3nsY0b60JSrMRWRIadY9IIZ3ypF1nCpDpQPedYqaEo0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mqT4On8aEkn2KQYTjxe26qPMM1QOPq5cS0MPC5YxZR8E7P3c/sm4VEKHG3EqOqJ/B
	 h7D7UrcMxfIQB2MSpRVoP2UzimaYeng0zJm1Sm3UQnr4aCpg8EfewQlrnYjhM8WFJy
	 AOWw5GFigDZ/FU/hsVMQ7JlDwWI9JCFdqXMUkT/8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 473/502] mptcp: drain the queues of a listen() that fails
Date: Thu, 10 Dec 2026 14:40:21 +0100
Message-ID: <20261210134035.653805724@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

commit 767e6df884410553d22b576302e9b79487978645 upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -4083,6 +4083,11 @@ static int mptcp_listen(struct socket *s
 
 	lock_sock(ssk);
 	err = __inet_listen_sk(ssk, backlog);
+	if (err && ssk->sk_state == TCP_CLOSE) {
+		/* inet_csk_listen_start() leaves this drain to MPTCP */
+		mptcp_subflow_queue_clean(sk, ssk);
+		inet_csk_listen_stop(ssk);
+	}
 	release_sock(ssk);
 	mptcp_set_state(sk, inet_sk_state_load(ssk));
 


