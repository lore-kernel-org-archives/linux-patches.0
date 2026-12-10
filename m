Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911425;
	b=OCH5sNxhysDqs4CVYl6NY45aUQBTMmwXpRz6oBH9d0WqnhBnfm0OTZM/Zf6eD6/eqhrK
	 w7s1iqdUbe7tbiGTQE4pdWZTNyYHL4iA+VcTlUR+T0zmB9MfCx+CeGuBygpCownKmbaTu
	 jTimj813K/bDPjM5I9IIBm+JSGIa1FhX3LgCbQPCSn54XirQU1sN2XfaPRd8/4z1DDcOO
	 wPg4SnJATBU1KGn2wHuMHnZYa4Q9Unpr/DpTT/G2cKhQSF0WNSJHQ8wYSv7SLXppBFxSN
	 FofER8aGYXH8+CoJ5a8isnEfTbs3v+vjRlGm7x+HB9g0ylkkpoIjuMIy8J+zHaEX+Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911425;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=khrUhXktuT8QR7+jNp5Hkwayi1Vh0r1yCndVofw97JE=;
	b=AxnJtHR4C2dIITWL8h9kzIcj20bAmQhhriFqZtaLi5+9qJKP7SEkIZnBi8/TeJf8+ZUW
	 5U/jt6ApZ8+Lb56TKoIRVCNZg0iUFp/TdNKIrxASD0YmC1XnaJ2Br6nB8prfP8vKUwV5I
	 Snkzzh769SxvsXGuOsxB/7xOAYNkvGT8z6AUxwhReUU5x2Sm5sthlJ47IzGevTv3yehzm
	 Epb1mWm+d4/ukla0U/kP5EntjxL09Sd+ebB8E/3dKbe6mVuDoQGlGBfeiKV8sXj+59+2e
	 0Krh68h8MqFWlq6qOj93WZ1MqQjmTXMZNh+BS8OnqbJJBrgI8hIwPlxBpj9andi2r8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lp5c7qpA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2130606A335;
	Thu, 10 Dec 2026 14:03:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Lp5c7qpA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2150F1F00A13;
	Thu, 10 Dec 2026 14:03:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911425;
	bh=khrUhXktuT8QR7+jNp5Hkwayi1Vh0r1yCndVofw97JE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lp5c7qpA/xz7Cz9COLboLzYx38eZEw0rOCnZz1G9HYIRxaxBAlGopgSZdCjaSuapU
	 Wl0t35A54isWjvy9ZllH6UqdwX7MScQTpqO3KHvKdRwHTLNcukUBztIcfhI1ahxE+G
	 zFYFFEtnIDgw6bXGEcu8I/Emtte0/1j4lDTAgHkM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 462/509] mptcp: drain the queues of a listen() that fails
Date: Thu, 10 Dec 2026 14:40:09 +0100
Message-ID: <20261210134035.600682142@linuxfoundation.org>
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
@@ -4347,6 +4347,11 @@ static int mptcp_listen(struct socket *s
 
 	lock_sock(ssk);
 	err = __inet_listen_sk(ssk, backlog);
+	if (err && ssk->sk_state == TCP_CLOSE) {
+		/* inet_csk_listen_start() leaves this drain to MPTCP */
+		mptcp_subflow_queue_clean(sk, ssk);
+		inet_csk_listen_stop(ssk);
+	}
 	release_sock(ssk);
 	mptcp_set_state(sk, inet_sk_state_load(ssk));
 


