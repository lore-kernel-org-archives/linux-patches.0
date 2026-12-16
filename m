Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444148;
	b=MO/j21dAeD5Mxd03byTT3YCzCq9a63ldbEBUV2/vm30tgPRxfDf02HwNnMgAV6vz+8rD
	 CrE8iFwiP90C3aEdir7oIG4VOyysY2+44H9cUXCJwcouM5zCd4wNi7oT96jUcS5nDxU1X
	 BJhaJiaCRs6tZVTDxqr1V0SfylrWdMw+sOdEpTi45vx/y8f/hZCfdgT3ANiFk4O7VwVAC
	 KyNQcOiEwbxgj3IR49Y/EY+xNhZ4oEUItvBJB7kNPyt8NxXAzEKyxxeEhrGZOctlASnW0
	 FzFKn1Uy2FgVSZuf8938iDvG8a51bljpZjzUwV6X1D6xlar+RmFE7qdB27rOrY8YlDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444148;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ToCivVH0E6pe9kUjqKnF2OUVjGADHVaFyBnwCM39BPM=;
	b=bly01hsUTD4nLwd1dBbVBdbR+d2ceDZKROrhr4nXkcZ1EdCTey0XghqUhSQEcWrewDvK
	 +i6ddtOgtJZD/jSsmZ4zeL/c65qEy7pTqVLmmedELG4HAmywd1vWp18fAGDDchM0gh9vY
	 6pvgPEi6iBybv/PIDhCFnQ0kA7fLl0bVrT6IXBYTi9NwfqU3alV8n3YWgJ6+VN74b6qyX
	 S7kf6fE3jaBpsPj8MpRIpe6OtFdt8Svf1Em0ymPLeTQSKn8oqstaWiky2ycSyx4g/Xs5D
	 4OLnal42ITxVf/g/d433BLuF1kGAX8JR+CDY5lhBfVhxtFcdhBZFIb5A05HIOl0Na6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jpHqDvzR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4844606A31D;
	Wed, 16 Dec 2026 18:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jpHqDvzR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44EED1F00936;
	Wed, 16 Dec 2026 18:02:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444147;
	bh=ToCivVH0E6pe9kUjqKnF2OUVjGADHVaFyBnwCM39BPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jpHqDvzRCI+ogABWt09FuYrDjcwSYOb37wZ96PHK670qrTqwlI1RiZgbh0q3GNDev
	 Am+7r68ZsSXDzlKogk83/F2YHoiQ8YqLhbd+Fzx/sQpqQSfWi0y5kAPrWalaRmJi0T
	 D65TDv7g5kqy3Zd0VKtEjsEUnRtFYQVjIqBBCV9Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 617/631] mptcp: wake up blocked senders when no sf left
Date: Wed, 16 Dec 2026 15:53:13 +0100
Message-ID: <20261216145310.692232808@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -2568,6 +2568,8 @@ out:
 		} else if (sk->sk_state != TCP_ESTABLISHED ||
 			   msk->in_accept_queue) {
 			mptcp_set_state(sk, TCP_CLOSE);
+			WRITE_ONCE(sk->sk_shutdown,
+				   sk->sk_shutdown | SEND_SHUTDOWN);
 			mptcp_close_wake_up(sk);
 		} else {
 			mptcp_start_tout_timer(sk);
@@ -2922,6 +2924,7 @@ static void mptcp_worker(struct work_str
 		mptcp_do_fastclose(sk);
 		mptcp_for_each_subflow_safe(msk, subflow, tmp)
 			__mptcp_close_ssk(sk, subflow->tcp_sock, subflow, 0);
+		WRITE_ONCE(sk->sk_shutdown, sk->sk_shutdown | SEND_SHUTDOWN);
 		mptcp_close_wake_up(sk);
 	}
 


