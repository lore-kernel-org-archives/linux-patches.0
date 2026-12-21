Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868779;
	b=pLgKBfA0/H18xKDg5s0C9KkcIe0XznEx4GEDQbIIgk5w7GiCjVdPyiemQ4q6tIEX0tR8
	 U6HTpTeJA2MLNn68P5Fkp/97cevnFGO58yBbL+NhLpVqT5DEUmJzWf+zPXDAhOUj2+O4r
	 94GQ8bsssq+ZdefWN3ev48+ffM/jot3Xcpp9WW/gKA/J5vA8qQZtVx0UzVP7UNBiKIh87
	 E7NbJkRY3m7EUdrNmJwirJZeM+JOXJWcIMzbaDecuziOnmfsh3wKtDCcfM839spY72eOw
	 fS6gJd5zOYR4tikIuPJoOUV5ngOrIWykgfAtzjTYYcVhxwJS9XFfPF2N8SF+S094Bnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868779;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sRcqLd1vYlwL9rwHfiSNsDG1mn4vv99FaDXtZbu28Cg=;
	b=Z6fu9aO/JksgFvda0iYIBkat0puLU2CpROLbxgWeqasP2SG8XAyApDDaJ70j3FBMj1Xa
	 7Xzbg1XCQB54J0YH3bL6OJ5fwGx4LAG5/7HmLYHFBMZ0SNy6lAExPOQcyDD1cIn0zRiTU
	 vHsTiYJH4Vpgk5zANtofBccPvL04VNyhnAesmWn7VaKe+F2bKtKh/dzQIDrDRQle6kIpK
	 NS17QqKba+ZRlCqyXRfyY55J12g79RZtWp2hmHFZwkUNgC2zME9iq56gC5uj6M+yWASTg
	 NYEt5oiiuAg3zSaGUrPHipgCEiL6gY0CKn7I/O2Hmm+I8ECTvCc7uLAK/bIQ2cXOvaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AkWcJPOw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13FC5606A31A;
	Mon, 21 Dec 2026 15:59:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AkWcJPOw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3767C1F000D9;
	Mon, 21 Dec 2026 15:59:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868778;
	bh=sRcqLd1vYlwL9rwHfiSNsDG1mn4vv99FaDXtZbu28Cg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AkWcJPOwoojyZSoGqHOvJRZyJZ7ktJV7BVT0Rknrbz+nWsVolwxTTi6mCQ2c2jRIC
	 aXltTZQfRJZ4nHiFEKd1441KmB1zKJi3UpXAqBlfh+TozUIClpUUHzLnElfzRZeqhV
	 c13yfiiyx90IYtHZ7ZMu25VrS0qwhz7pRcoehiLU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 134/359] mptcp: arm the rtx timer if a push leaves data behind
Date: Mon, 21 Dec 2026 16:50:34 +0100
Message-ID: <20261221155109.188445301@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

commit 29a4a1f948e9b0e59f450c33523ab34e160b71b4 upstream.

In a memory shortage, send() on an idle MPTCP socket can succeed but
leave its data unsent, and the connection stays stalled after the
shortage has ended.

send() puts its data in the write queue of the MPTCP socket, and the
push to a subflow leaves the data there if the memory charge to the
subflow is refused or no skb can be allocated. A push that leaves data
in the write queue has to be tried again, on the acknowledgment of data
in flight or from the handler of the MPTCP retransmission (rtx) timer.
But __mptcp_push_pending() and __mptcp_subflow_push_pending() arm that
timer only if they have pushed data, so with no data in flight and no
timer pending, the data waits for another event, such as the next
send().

The fix used here is to also arm the timer, in both functions, if unsent
data is left in the write queue.

This does not help a socket that has fallen back to TCP, as its rtx
timer is disabled since commit e2ab913f68c7 ("mptcp: do not reschedule
the RTX timer for fallback sockets"). A later fix will avoid a refused
charge in this case, but not a failed skb allocation.

This issue has been found with the help of an LLM, and reproduced in a
VM, with the reproducer shared with the original version of this patch,
with fault injection: one skb allocation made to fail during a send().
Without this patch, the data accepted by this send() was only sent with
the next one, 60 seconds later here:

  3.007 s: CLIENT send() of 1,000 bytes returned 1000. Allocations that were made to fail in it: 1
  [...]
  63.008 s: CLIENT the second send(), of 100 bytes, returned 100
  63.008 s: SERVER has 1200 bytes
  RESULT-FAILSLAB [...] the_1000_bytes_at_the_server_at=never [...]
  [...] arrived_before_the_second_send=no [...]

Fixes: 2ea6190f42d0 ("mptcp: schedule rtx timer only after pushing data")
Cc: stable@vger.kernel.org
Signed-off-by: Chris Mason <mason@kernel.org>
[ Shorter comment. Commit message: sockets that fell back to TCP are not
  covered + how the issue was found, and its symptoms. ]
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-1-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |   17 ++++++++---------
 1 file changed, 8 insertions(+), 9 deletions(-)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -1809,14 +1809,11 @@ void __mptcp_push_pending(struct sock *s
 	if (ssk)
 		mptcp_push_release(ssk, &info);
 
-	/* Avoid scheduling the rtx timer if no data has been pushed; the timer
-	 * will be updated on positive acks by __mptcp_cleanup_una().
-	 */
-	if (copied) {
-		if (!mptcp_rtx_timer_pending(sk))
-			mptcp_reset_rtx_timer(sk);
+	/* also retry later if unsent data is left: no ack may trigger it */
+	if ((copied || mptcp_send_head(sk)) && !mptcp_rtx_timer_pending(sk))
+		mptcp_reset_rtx_timer(sk);
+	if (copied)
 		mptcp_check_send_data_fin(sk);
-	}
 }
 
 static void __mptcp_subflow_push_pending(struct sock *sk, struct sock *ssk, bool first)
@@ -1878,13 +1875,15 @@ out:
 	if (copied) {
 		tcp_push(ssk, 0, info.mss_now, tcp_sk(ssk)->nonagle,
 			 info.size_goal);
-		if (!mptcp_rtx_timer_pending(sk))
-			mptcp_reset_rtx_timer(sk);
 
 		if (msk->snd_data_fin_enable &&
 		    msk->snd_nxt + 1 == msk->write_seq)
 			mptcp_schedule_work(sk);
 	}
+
+	/* see __mptcp_push_pending() */
+	if ((copied || mptcp_send_head(sk)) && !mptcp_rtx_timer_pending(sk))
+		mptcp_reset_rtx_timer(sk);
 }
 
 static int mptcp_disconnect(struct sock *sk, int flags);


