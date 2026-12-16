Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436304;
	b=UrsYYkAgmfrLhP+qHpNm1zm4ligtEL+2iDckDP6gy+abS2n4E+iJA8cNGp0VUGw5piyK
	 mEakIMhwT9y1/12MoEfXnYhubrqfwL/WG/xq4tpRj6JSf9OJPfF/LqT+ZVb0yp2UJWxmR
	 3vrvF7xmNvopm72fpPPT2dXTQ7mUfWdUCZym441ONPczeXB5bUuzx2OUK3kz4xlg5N//Z
	 uyZ2QPstXE+14pOi+FbwLk3xOh4jGnN74ZtApqjUmI0WNpMzRCj8CGogbsh/Rqpu5drIz
	 qbKpXsz4m1555eZ3WrSp1j8hY0WyqXslrSiUsQsJg/P54TBzQSFUdx0KFrCsisH2o8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436304;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bTo4zjN0rBo9UQN6Jhk1tGll/b+uQQvWVCY35c3mCh0=;
	b=GZX/6DhEW4C8loT+0HOsRsogUfkPJ5MoY9Xz2goKhi3BO1QA1ecqH27gSzGw8om3BdIm
	 1c2YNWSX030WdVR8ZaF+FvMIjlOWo/OSA2Whm1lp81FA3Hb8DjnMuJOUck3jwpjfGKtTP
	 k2oO8JHg/LLceAeHdCaX2E9q7REHzWa6IkUA9Y7xe0R2YD6i2DWncE3KFJ60dDI7L1Jn6
	 vAZ0ihanLVnVMn16tu/4GLfM9/fd9RN2ALALo8uRIipkEUPIkGrsK4v8JaJthouRmkgVC
	 Cpwm+k1ZaV7B/JRW2oa6MMEcx/Dno6UyHrELm8GjJGFVvgZhFGvf/MkhEKxYRlNiHfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AbvMxI7y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CF2606A31D;
	Wed, 16 Dec 2026 15:51:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AbvMxI7y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C2DC1F00936;
	Wed, 16 Dec 2026 15:51:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436304;
	bh=bTo4zjN0rBo9UQN6Jhk1tGll/b+uQQvWVCY35c3mCh0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AbvMxI7yJwEv8xS/sFchaLWxBfGtjbmkEpRw9gWPGV5nn6XG3zdLlhZjjUSKjgtLw
	 yROVgEMTP2e0hpLYaemLuS2sDbwzjpEUn6v13k1gzpE+9D57ToJ4zZl9SQzASEKi0j
	 eVmuXcDDfTpoCROj4x6V2v70QFpx0yLUSJa3a40A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mat Martineau <martineau@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 7.3 1008/1124] mptcp: limit an orphan probing a zero window
Date: Wed, 16 Dec 2026 15:52:29 +0100
Message-ID: <20261216145408.020594209@linuxfoundation.org>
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

commit 0d3e282cfc3542f17a6e5dc1726a3ceca358a90e upstream.

Since the previous commit, an orphan with data to send is kept while
the peer acks something, at least the window probes: a peer keeping its
window closed, e.g. not reading, could then keep the orphan forever.

TCP limits this for its orphans: tcp_probe_timer() aborts them instead
of probing again after the max interval. The subflows of an MPTCP orphan
are not orphaned: they probe again then, and back off once more, up to
tcp_retries2. So check if TCP would have aborted them, when the close
timeout expires. Same with data in flight, when the peer has shrunk its
window to zero: tcp_retransmit_timer() only aborts orphans then.

Two corner cases needing non-default settings are not covered, which is
fine: an idle subflow refreshed by keepalives still keeps the orphan
when the stale detection is disabled, and tcp_orphan_retries is ignored.

This was found by an AI code review agent, while reviewing the previous
commit. With its reproducer and a long pause, the orphan was kept until
the end of the pause. It is now reset as TCP does, respecting
tcp_retries2.

Note for the backports: this patch is needed with the previous one, and
before v6.15, tcp_rto_max() can be replaced by TCP_RTO_MAX.

Fixes: e16163b6e2b7 ("mptcp: refactor shutdown and close")
Cc: stable@vger.kernel.org
Reviewed-by: Mat Martineau <martineau@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-3-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |   29 ++++++++++++++++++++++++++++-
 1 file changed, 28 insertions(+), 1 deletion(-)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2815,6 +2815,32 @@ static bool mptcp_close_tout_expired(con
 		  inet_csk(sk)->icsk_mtup.probe_timestamp + mptcp_close_timeout(sk));
 }
 
+/* Would TCP abort this subflow if it were an orphan probing a zero window? */
+static bool mptcp_subflow_probe_timed_out(struct sock *ssk)
+{
+	u8 retries2 = READ_ONCE(sock_net(ssk)->ipv4.sysctl_tcp_retries2);
+	struct inet_connection_sock *icsk = inet_csk(ssk);
+	const struct tcp_sock *tp = tcp_sk(ssk);
+	unsigned long limit;
+	bool slow, ret;
+	u64 when;
+
+	slow = lock_sock_fast_nested(ssk);
+	limit = tcp_rto_max(ssk);
+	if (tp->packets_out) {
+		ret = !tp->snd_wnd && icsk->icsk_rto >= limit;
+	} else {
+		if (icsk->icsk_backoff < retries2)
+			limit *= 2;
+		/* a shift of 32 already exceeds the limit */
+		when = (u64)icsk->icsk_rto << min_t(u8, icsk->icsk_backoff, 32);
+		ret = tcp_send_head(ssk) && when >= limit;
+	}
+	unlock_sock_fast(ssk, slow);
+
+	return ret;
+}
+
 /* Before its DATA_FIN, keep an orphan while a subflow can send its data */
 static bool mptcp_orphan_keep(struct sock *sk)
 {
@@ -2830,7 +2856,8 @@ static bool mptcp_orphan_keep(struct soc
 		/* a live peer acks at least the probes, every TCP_RTO_MAX */
 		if (__mptcp_subflow_active(subflow) &&
 		    tcp_jiffies32 - READ_ONCE(tcp_sk(ssk)->rcv_tstamp) <
-		    2 * TCP_RTO_MAX)
+		    2 * TCP_RTO_MAX &&
+		    !mptcp_subflow_probe_timed_out(ssk))
 			return true;
 	}
 


