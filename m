Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436321;
	b=sQyWhCNsWauURfiYzngRD4T6GnT7H7j6iDxQfdK9PPLt3bnv1BY8WE6Mor1ev1Tug+fL
	 dQ1jQJCGhH/Pmtj8y7BKhD1mA5+hNEhQoA89cKWrVIp1qAxw3kYAJT7CrmydX+dlE//YK
	 q6i5W0YkyJrVWTI5wU0DTDo2M5RPu7IYGc6+1jlOSP3WTsFexsiHUuHl9JVlUvdRg04NB
	 CC5Bacq2WnDxhYOZlGoTx7uHh4Adrfxfli77XEhWUf8h7O1IbwdNrktQmdyRtoFQZ+odA
	 +bsjQlbg/FRdrk8ya+mQQ/VwSvoa8bCKywi1Sd8UFaMOo/Qu0FzRUllxGgcYNY6QVGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436321;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WSXWkfBCOzajCJWNGa0lJZa2is/xof57jR734gkFLwQ=;
	b=B5ZIp6458xez8SyMXM+vT7mKUHc9uCIQwqvM2cuRup5wKjJEETM8b3RX0iLVi4kPXflH
	 jDTFnaEN3MSAW6RjA5TCV5o8kxt6iFwcuZ8Bkd+TiF+O/fQsPpbqWRUPDxVn+8I5IBlh/
	 TXRN44tEjkGRkAeCMz4rcvYjDZdjwtN8ChpvDdLOJdO3oPn5cP9lLBAWFhY8DaW4MtUrX
	 oEPhm7FRiwjoqEZBjMSjgoCc73fJQdlt7mtT+VNLhAZHP+0U4FkaukLQWnRfuRxtjCyGb
	 PpCxYtrTbq0yV5ip5PSbtIwCdvAi2PSZbRKZxgV1e/BXxO8EjGEs/aPOgs1REFPoD4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ez255XTq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDB68606A31D;
	Wed, 16 Dec 2026 15:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ez255XTq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E8291F00936;
	Wed, 16 Dec 2026 15:52:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436320;
	bh=WSXWkfBCOzajCJWNGa0lJZa2is/xof57jR734gkFLwQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ez255XTqsStX0KjvUKlEsLqv4ar2BJ8BaaENOIVNbrqPyU/+yIrPGeCIgUB7FehOk
	 3ieHlkEfWScPp2FfZCvyIl1nVG+u9zH+xIvlodTZOve6V+76xeF/wPdVjrBhZO0fyO
	 Pa2gGjnHWO1rU2K7uMVHp4cOSPMjleuPxfGYaVAE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 1013/1124] mptcp: wake up blocked senders when no sf left
Date: Wed, 16 Dec 2026 15:52:34 +0100
Message-ID: <20261216145408.142486528@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

commit 9b69b178aa4a78e7ef4f14e3624fbf7d1ebed2bc upstream.

When an MPTCP socket moves to TCP_CLOSE because its last subflow is
closed, after the close timeout or not, sk_shutdown was not updated, and
no error was set in most cases. A thread blocked in send() was then
never woken up for good.

Set SEND_SHUTDOWN in these cases: no more data can be sent. The blocked
send() then returns EPIPE, as a send() called after the close timeout
already does. Reporting another error first, e.g. ETIMEDOUT as TCP does
after a timeout, would change the behaviour seen by the applications:
this is left for net-next.

This was reported on GitHub, with a reproducer: the only subflow dies by
RTO, and send() was never woken up, while it returned ETIMEDOUT after a
few seconds with TCP. With this patch, send() returns EPIPE after the
subflow timeout (like TCP) and the close timeout (by default at 60
seconds). This is also validated with new Packetdrill tests, with the
close timeout, and with a reset received in CLOSE_WAIT. Without this
patch, send() stayed blocked in both cases:

  close_timeout_blocked_send.pkt:24: runtime error: exiting while a blocking system call is in progress
  close_wait_reset_blocked_send.pkt:25: runtime error: exiting while a blocking system call is in progress

Fixes: 27e5ccc2d5a5 ("mptcp: fix dangling connection hang-up")
Cc: stable@vger.kernel.org
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/648
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-6-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2741,6 +2741,8 @@ out:
 		} else if (sk->sk_state != TCP_ESTABLISHED ||
 			   msk->in_accept_queue) {
 			mptcp_set_state(sk, TCP_CLOSE);
+			WRITE_ONCE(sk->sk_shutdown,
+				   sk->sk_shutdown | SEND_SHUTDOWN);
 			mptcp_close_wake_up(sk);
 		} else {
 			mptcp_start_tout_timer(sk);
@@ -3216,6 +3218,7 @@ static void mptcp_worker(struct work_str
 		mptcp_do_fastclose(sk);
 		mptcp_for_each_subflow_safe(msk, subflow, tmp)
 			__mptcp_close_ssk(sk, subflow->tcp_sock, subflow, 0);
+		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | SEND_SHUTDOWN);
 		mptcp_close_wake_up(sk);
 	}
 


