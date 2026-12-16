Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445200;
	b=lbey4iynj6If+OZDkQvMLuF16+zwOKCmr8uc091yZuDglUwYhOFfn81jHzqaIZ9/R9OH
	 Zax4P4L2abOsYhGfKS54qFaOJtpFItY1LCIJlYkSJa5dNSHbXH2QYF7qmN/W5c6iKWjX/
	 51Xglft3zrONhu3yRdu3CV44R56qylzn+e0cZk/44jrQqCBFbIoCYd7c7oakzXafRqGIt
	 iU/j3PPZL7IehUJtMhaB6bcbQtIpLCJvfzspDmzKmzo5HN9/SEUISc03BD6MCGCVtGVyz
	 MKU/XOkeXAjktsu7+sE4kh3I+2sIX2bhajCbuf1bMm6Xz1oHOGO1c16yMIRb+7vRyVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445200;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wuXLiDF4TKv1qtu7BAcYmOVk8uKu/EpOLT2AMi8JhlM=;
	b=HCVZ0vsz2A4STZ4EppFLNeK5L64+R4F9HSb3MKUMMqdre/pRrOM77qSAzdwNTK5UVF9x
	 kMORLDLg6l3iGOp+arJILefkA+nWjE0NvWNvhD4wASa3PI1l6NSOzw9hh9KUyRbRi3a+b
	 LxFZk0doU4Dl1RrlqXaTgjOhfCa5CYN8n3CHdlaPuYfH1ipSkrI+3yFktOlBh6WDb3yz+
	 15v7Wc6JszV5hBCJPCXfjb1MQW0QES+7vhlT2XZFHiYMjKX9Sn6fBEctHvRFJzvMtzmyL
	 dqlu/x1HvDZAp0igbu0eElIcmWvmIp3dbTJk5LaIudtyfdyH3umd723fWrkWZarBWwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WHP2F7YR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 201EE606A320;
	Wed, 16 Dec 2026 18:20:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WHP2F7YR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F0041F00936;
	Wed, 16 Dec 2026 18:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445200;
	bh=wuXLiDF4TKv1qtu7BAcYmOVk8uKu/EpOLT2AMi8JhlM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WHP2F7YRkiH8n7/WFG0gKFVLRuD66RAKjY4OsOPNPcSHEEpCNZLRmyYWcPiztUwbV
	 Fk7oQVYWw5FvbafpHp8xpLps/UR8cSpB1aRjsdzmzme++hKRp0I+76FSaEbPiH0uyQ
	 w1M37ZN1zgDcwQTKt++VTvEyzNZADHdfC+bXyy8I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 376/540] mptcp: dont leak an orphan when the PM closes its last subflow
Date: Wed, 16 Dec 2026 15:50:33 +0100
Message-ID: <20261216145256.709907180@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

[ Upstream commit 78289c2e39ef95cccdf24873f92258830a4c95de ]

Once close() has returned, an orphaned MPTCP socket is only destroyed by
mptcp_worker(), in the run that sees it in TCP_CLOSE: later on, the
worker returns at once for an msk in this state, and
mptcp_schedule_work() no longer queues it.

__mptcp_close_ssk() moves an orphan to TCP_CLOSE when, after the closure
of a subflow, only the initial one remains, and it is closed. This
function is not only called by the worker: path manager commands also
close subflows of any msk of the netns, orphans included, under the msk
lock: e.g. 'ip mptcp endpoint delete' or 'flush' with the in-kernel PM,
or MPTCP_PM_CMD_SUBFLOW_DESTROY with the userspace one. In this case,
nothing destroys the orphan: it stays in TCP_CLOSE until the reboot,
with its token, its initial subflow, and its reference to the netns,
which is then never freed.

This can happen when the initial subflow has been reset or has timed
out, and the connection is closed -- the orphan then waits for the end
of the DATA_FIN exchange, up to TCP_TIMEWAIT_LEN -- before the endpoint
used by another subflow is removed, e.g. when an interface goes down.

Only the worker can close an orphan, as it must then destroy it. So
here, mark its close timeout as expired, and queue the worker, like it
is done for an msk in the accept queue. The worker then closes the
orphan with mptcp_do_fastclose() -- nothing is sent: the only subflow
left is closed -- and destroys it. If __mptcp_close_ssk() was called by
the worker, this happens later in the same run.

This issue has been found by an AI code review agent, while reviewing
the code of the commit "mptcp: leave an orphan's DATA_FIN to the
worker", and confirmed with a new Packetdrill test: the initial subflow
of an orphan waiting for the end of the DATA_FIN exchange is reset, then
the endpoint of the other subflow is removed. Without this patch, the
orphan stayed:

  UNCONN 0      0      192.168.0.1:8080 192.0.2.1:39933
  kernel_orphan_last_subflow.pkt:39: error executing `! ss -HMan | grep -v LISTEN` command: non-zero status 1

Fixes: 27e5ccc2d5a5 ("mptcp: fix dangling connection hang-up")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261123-net-mptcp-misc-fixes-7-4-rc5-v1-6-278042217e8d@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Used inet_sk_state_store() and TCP_TIMEWAIT_LEN in place of mptcp_set_state() and mptcp_close_timeout(sk). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/protocol.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
index a4e87521eea31..46ec34bce4e7a 100644
--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2570,8 +2570,13 @@ static void __mptcp_close_ssk(struct sock *sk, struct sock *ssk,
 	 */
 	if (list_is_singular(&msk->conn_list) && msk->first &&
 	    inet_sk_state_load(msk->first) == TCP_CLOSE) {
-		if (sk->sk_state != TCP_ESTABLISHED ||
-		    msk->in_accept_queue || sock_flag(sk, SOCK_DEAD)) {
+		if (sock_flag(sk, SOCK_DEAD)) {
+			/* let the worker close and destroy the orphan */
+			mptcp_set_close_tout(sk, tcp_jiffies32 -
+					     (TCP_TIMEWAIT_LEN + 1));
+			mptcp_schedule_work(sk);
+		} else if (sk->sk_state != TCP_ESTABLISHED ||
+			   msk->in_accept_queue) {
 			inet_sk_state_store(sk, TCP_CLOSE);
 			mptcp_close_wake_up(sk);
 		} else {
-- 
2.53.0



