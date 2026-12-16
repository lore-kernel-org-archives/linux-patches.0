Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442290;
	b=HO7xiQjyFTDtRtuPOUc0DZwQmrge0aWcYkncvib73laJHvEZgoTBB7zlVMtiuYEcNk2/
	 0mRn4DSE+L9pU3uQ3HtWLwz01vcleiKpF3giOk6bdNH7KwaTrm0SVc/JyFpjueACi+Ka4
	 JAY7dWVUuK88jVU/8U3PYPbp8wF4r3gRLJSOcbawfKMgMI3qLpMBeoIohiTiJtOqC9MH4
	 QKuz/JiXTyBvvbMSCh15LK2jnI+0a013e5sdO9jpNroMRq6BzrpV80KMx1cStoeD1+Whm
	 uYQotUkKqz7A7nXEiKpFa1oTThKs0x5UND4YZITCw74i5feFHALBBhVGNW+IjVmtijw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442290;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HRZ2lxLSK7807IlwT7WsFDsbGffwAb6qw7GM9J0WRFE=;
	b=FkQLdF6vuRcho1BfeO3aSEYZvB3Om21vZO3xDbJINR+5v/0bBxn1gvE4J636nUXDnjY7
	 FxZKSkrt6P8TOF6zMC31ydgB0v2bSs9c0iuv/kP/yv9ovOpjstLIz0jUTL2oZqaFoj2Nk
	 Eu+Yu9eXiZn0SAmOhSce1/L0qkUtSfq4Wg7XicSraXZ3SzM/UfsgyonIKwlL47GQm9kJi
	 9QjlfM6uuIvSi8nBzPVsb0OvT9DbCRYC1QWlS+FTGec/wAX2hMsWCLNry2Uten0hD20ek
	 iQCOq+LM6exnoZxnxEEAcpA/MBRFc17tEDjfmuHsshlh+jUpbBUDyC62P65uBMQ6T3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HKX5Y4Jp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51760606A31D;
	Wed, 16 Dec 2026 17:31:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HKX5Y4Jp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A1E551F00936;
	Wed, 16 Dec 2026 17:31:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442290;
	bh=HRZ2lxLSK7807IlwT7WsFDsbGffwAb6qw7GM9J0WRFE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HKX5Y4JppP3MUIFpsmd621C/1wREft72lnsk1KjcNEJEtMc/K8CDn1MhtleLdJdTN
	 gpwh1eF9B8swyuGEbYJbWkA+KyxC9uhSI0dBnqjOHxZBk87PROWsoVHxZAWTcu0uBK
	 c3bNecen1YzjvODsk1NYfxqStn/vpU9u/DaM8Ghg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 729/747] mptcp: wake up blocked senders when no sf left
Date: Wed, 16 Dec 2026 15:53:19 +0100
Message-ID: <20261216145324.835350730@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2630,6 +2630,8 @@ out:
 		} else if (sk->sk_state != TCP_ESTABLISHED ||
 			   msk->in_accept_queue) {
 			mptcp_set_state(sk, TCP_CLOSE);
+			WRITE_ONCE(sk->sk_shutdown,
+				   sk->sk_shutdown | SEND_SHUTDOWN);
 			mptcp_close_wake_up(sk);
 		} else {
 			mptcp_start_tout_timer(sk);
@@ -2984,6 +2986,7 @@ static void mptcp_worker(struct work_str
 		mptcp_do_fastclose(sk);
 		mptcp_for_each_subflow_safe(msk, subflow, tmp)
 			__mptcp_close_ssk(sk, subflow->tcp_sock, subflow, 0);
+		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | SEND_SHUTDOWN);
 		mptcp_close_wake_up(sk);
 	}
 


