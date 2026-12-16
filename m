Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439863;
	b=a1h7tB3sbQc2fHXFj8ENxfLdOfqLXAer6yO74bWp2rbUnGtzy0rTkX89IDqYUEPNMaCJ
	 PfITzzeUC6IKifUoAaviiDcwIYgW3xP5lYDzI3NCmjt5gr0JY47uDEvr6Nw9aeB/75PRV
	 eOdlnORS5+Vd3gKtq29B0sAmFYKsdw2OeobPrLsdc3i4HgkfMu1KJprnINlMpYpyqboNf
	 U/of3Swnl9pv3cpaYMZadu36LeEk/Hoc0pu+sYMHZeicY6ZCKJw1OKCbXcwvs3GpJqKqJ
	 RHulOLqffof5BTgeiCTIKk0JQ+pDplhWu8o6ybXHzcXssbgXh47V0Pr4NEcbrRQi2vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439863;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ch9/PK9F9vWD9O9ITDnUYEXSE98zMqF99PPp0GBbxbY=;
	b=Mcr6/wLCgdUQjvR1auiqP9RzvDNZYdn1cqoq9UlDxxnYU9YVdUX1YRHxkQ62UiezeWcc
	 Z2/g8x/Od7kM5XFQxr28rfzuQVIhTZTSovTBnd5Vm8CbGsjdY8M6I5dztyhoHUwchqupZ
	 qNvBEjIMgMB5/6vKP0TD5oWTuYikoQkeJaXGvaz15ze1RYeITi9iHAG/tuRmZLauTBrex
	 ms5v3UdGmaqrRL/GrWAMoo+d4WeKliiUaE7u863Z4DRp1UJRhbHQRAB4Iwqfm22wvOzu/
	 2ErdGcS9dy0srSNLjEBXLjs+8WQDe2fo7BQXWRzYS3Ko+9cTMrxEBUt7cuO3tGDskyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SBgoZk5S;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0416606A31D;
	Wed, 16 Dec 2026 16:51:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SBgoZk5S
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF931F00936;
	Wed, 16 Dec 2026 16:51:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439863;
	bh=Ch9/PK9F9vWD9O9ITDnUYEXSE98zMqF99PPp0GBbxbY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SBgoZk5SMyo+nCayAuY3qpLMnumw/GH5Pi1gvOS4Y/CXegkLLymwYz17xNZ2SBwPX
	 lcwDd7ODCroTvL4cU/WjQldg+OIwHHoeHYs74l9Jia+YnMOE6kzQKhRpnY6WthUSMb
	 lpII+1c60wAheyqNaYbgRJsBSAFQEqUlNwx2el3A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.18 849/986] mptcp: wake up blocked senders when no sf left
Date: Wed, 16 Dec 2026 15:51:48 +0100
Message-ID: <20261216145349.274681826@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -2574,6 +2574,8 @@ out:
 		} else if (sk->sk_state != TCP_ESTABLISHED ||
 			   msk->in_accept_queue) {
 			mptcp_set_state(sk, TCP_CLOSE);
+			WRITE_ONCE(sk->sk_shutdown,
+				   sk->sk_shutdown | SEND_SHUTDOWN);
 			mptcp_close_wake_up(sk);
 		} else {
 			mptcp_start_tout_timer(sk);
@@ -2967,6 +2969,7 @@ static void mptcp_worker(struct work_str
 		mptcp_do_fastclose(sk);
 		mptcp_for_each_subflow_safe(msk, subflow, tmp)
 			__mptcp_close_ssk(sk, subflow->tcp_sock, subflow, 0);
+		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | SEND_SHUTDOWN);
 		mptcp_close_wake_up(sk);
 	}
 


