Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436307;
	b=ZFOgvIldQF6Mtskc4TEo0l5AUn0oWOenZGApILpyZx2/XR/Kzea8fP7wRt71xXsuLSl4
	 YVqNxFrTpHA68NfwZFwpYhaETr8rXpp+842JtPH26dtlRKG1sbV8qa0NP7tWCzGIJxVJ2
	 HxF3T4/SvzCa73MoKcMnbJjm3r4mLzTQ0t90qwEGa6Pl9V60Q5Z9Xo/UASuo8WuQEnJwc
	 PDK54VHTWo0Qp9+zmtDh2TzpJssQIpi+jnhcn+VimEXqiJGQRQwyCN0UndxfoVYwA4fSw
	 m3KgYzILycYQxfGYyIfiIMyiyWOpEWmAobA/+fOQp+zxBauJlgl8nHJGUgKPJ6Cgspg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436307;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=q5SgIj6MsGP4MIkr5sGEnid5Gvk3Y8O+QbfZdKdjhUM=;
	b=GTLs/JMyLm9wme16GOH9wFjSyHqBWyqR6operbyre2mnWkNec9TwmQey8bDYNUgoJLsR
	 mfpnrflhz1hDxh63nfjOPxtZqjbVBq/3xGtqV8164YRzlpP74eCbt1wPN/QukmARLY8ni
	 Lr/t1LURRwYWRQGzr1aHIk8c8WpZ1eMKM4SdPt7mVJQc7amDE56RBevi/wu2xktuwcVzw
	 cjAMF0x581JMvaTmiqLVgEer7UkKxEGuvaD8xXtyvxFNjP6J/DwrZDyaF7+5RLI9Veue+
	 Xgccd1/lfUJe/u3ecgLnfwNcQQGBOjCYZkPz4qck9suFppTQ+8UO+Bo2KdpcnMVZyxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q0IZ8DKf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AC5606A320;
	Wed, 16 Dec 2026 15:51:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Q0IZ8DKf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 59FE31F00936;
	Wed, 16 Dec 2026 15:51:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436306;
	bh=q5SgIj6MsGP4MIkr5sGEnid5Gvk3Y8O+QbfZdKdjhUM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Q0IZ8DKfN+St9EqXR+ROMPw2ivlNYp8qZSvESoeVlcnO2Q1rke18zb3PZtwqiC5dz
	 BX2eqkm66NKs8VodbQpKuccYWXglkAV+GoLpHeVJ4nrDo+xJuxssBRoVvA6QcNuZsH
	 7P/YCCFw4dq/iEYYbkdwIMS5nZGLdwF8tTpJAH84=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mat Martineau <martineau@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 1009/1124] mptcp: count orphans as TCP does
Date: Wed, 16 Dec 2026 15:52:30 +0100
Message-ID: <20261216145408.046282945@linuxfoundation.org>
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

commit 8d0127f2d6f4e1e9c72649e76bde3953516bb163 upstream.

The MPTCP sockets orphaned by close() were not counted in
tcp_orphan_count, contrary to TCP: tcp_max_orphans did not limit them,
and they were not visible in /proc/net/sockstat.

This is all the more needed since commit "mptcp: keep an orphan while it
can send its data": an orphan can then be kept longer than its close
timeout, e.g., as Sashiko noticed, by a peer acking the data at the TCP
level only, without moving the DATA_ACK.

Count them, and as TCP does, reset an orphan when there are too many
orphans, or when TCP uses too much memory: at close(), and when its
close timeout expires while it is kept to send its data. This is similar
to what tcp_out_of_resources() does from the TCP timers, without the
stricter limit for the stalled orphans. These resets are counted in
TCPAbortOnMemory, not in a new MPTCP counter: the MPTCP orphans now
share the TCP orphan count and limits.

This has been found by a review agent, and validated with a script
closing 8 connections whose peer doesn't read, with tcp_max_orphans set
to 4: the MPTCP orphans were all kept, without being counted, while
other orphans were reset. Now, only 5 or 6 are kept, vs 4 or 5 with TCP,
which also checks the limit from the timers of its orphans.

Fixes: e16163b6e2b7 ("mptcp: refactor shutdown and close")
Cc: stable@vger.kernel.org
Reviewed-by: Mat Martineau <martineau@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-4-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |   24 ++++++++++++++++++++++--
 net/mptcp/protocol.h |    1 +
 2 files changed, 23 insertions(+), 2 deletions(-)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2841,6 +2841,16 @@ static bool mptcp_subflow_probe_timed_ou
 	return ret;
 }
 
+/* As TCP orphans: limited in number and memory */
+static bool mptcp_orphan_oom(struct sock *sk)
+{
+	if (!tcp_check_oom(sk, 0))
+		return false;
+
+	NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPABORTONMEMORY);
+	return true;
+}
+
 /* Before its DATA_FIN, keep an orphan while a subflow can send its data */
 static bool mptcp_orphan_keep(struct sock *sk)
 {
@@ -2858,7 +2868,7 @@ static bool mptcp_orphan_keep(struct soc
 		    tcp_jiffies32 - READ_ONCE(tcp_sk(ssk)->rcv_tstamp) <
 		    2 * TCP_RTO_MAX &&
 		    !mptcp_subflow_probe_timed_out(ssk))
-			return true;
+			return !mptcp_orphan_oom(sk);
 	}
 
 	return false;
@@ -3491,6 +3501,9 @@ static void __mptcp_destroy_sock(struct
 	sk_stream_kill_queues(sk);
 	xfrm_sk_free_policy(sk);
 
+	if (test_and_clear_bit(MPTCP_ORPHAN_COUNTED, &msk->flags))
+		tcp_orphan_count_dec();
+
 	sock_put(sk);
 }
 
@@ -3580,8 +3593,15 @@ cleanup:
 	/* all the subflows are closed, only timeout can change the msk
 	 * state, let's not keep resources busy for no reasons
 	 */
-	if (subflows_alive == 0)
+	if (subflows_alive == 0) {
 		mptcp_set_state(sk, TCP_CLOSE);
+	} else if (sk->sk_state != TCP_CLOSE) {
+		/* as TCP orphans: counted, and limited */
+		tcp_orphan_count_inc();
+		set_bit(MPTCP_ORPHAN_COUNTED, &msk->flags);
+		if (mptcp_orphan_oom(sk))
+			mptcp_do_fastclose(sk);
+	}
 
 	sock_hold(sk);
 	pr_debug("msk=%p state=%d\n", sk, sk->sk_state);
--- a/net/mptcp/protocol.h
+++ b/net/mptcp/protocol.h
@@ -117,6 +117,7 @@
 #define MPTCP_FALLBACK_DONE	2
 #define MPTCP_WORK_CLOSE_SUBFLOW 3
 #define MPTCP_RTX_ENABLED	4
+#define MPTCP_ORPHAN_COUNTED	5
 
 /* MPTCP socket release cb flags */
 #define MPTCP_PUSH_PENDING	1


