Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444145;
	b=ZPHawiQOnNSmtIr3QKZv4LZqfFRFnamEQwFu9z1i6FlTKL/b79tIbEl8uSt1ZWxfSWxq
	 hu3GxMQaJrU2yiQi/fa38LtkTemlxWp0wb0zPiZsTT96B8xWbJyylIPEHYaQ1Wkcq9agx
	 sm4qfYyLDUFjb9bvsvkepEF6zzx4CphuO9wkrJQqhBXPalK8cqtWdlPHVFeDLgVvU98Lw
	 5P9+TrjhvZgZkkkUU0cJY7fFRcH5xh8Q1oxKDHELDFFN100dYHvJWwqtaQzGWMkh7s60L
	 SO+FMszUdGPjn+Ak9OqpokbD2PYUybmCcHQ0jmxQF5v8QRKokdqKinNc/2JEAsrO6Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444145;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UvqUa0D74PaIhaPa9zgU4lpdoiT1lcSusMcQFD4KFbM=;
	b=x0kgAdqEA2GGq8yn1NGCYJY4SbOP/pEF5uE7TiQT+bupZI57vbDIhWgbIaGoGFVvwEG9
	 FJ0Az8laDbuv0fTHrtVMQu0pj70LsiEtRnjQsJXmEG1KCng5gzYFr3+S/vONarpAWkBG/
	 7p4vEBVcYOgTjefroLZsTZibNrL2pnIApsza1VD9bXkR0VXf1KcO9b121oIdfZlopr3vC
	 Xwd6qAs0IOJv6JSeA+vNBi88IOt+v+ISj5IZ9n8BCyKHQp8rECIPMoa/v2txd3PsXZzsN
	 CMhKenEX9Ae5hg21OaNvIZ96FAEFP1s7hpl/SKCzcvdEdrjLCkKcgh6voQtzMNmWDYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HsimqpsB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F630606A31D;
	Wed, 16 Dec 2026 18:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HsimqpsB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 834481F00936;
	Wed, 16 Dec 2026 18:02:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444145;
	bh=UvqUa0D74PaIhaPa9zgU4lpdoiT1lcSusMcQFD4KFbM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HsimqpsBPP4PC+XjSXpEaxoq9vitItP3sB8cls+MCyYepM0ou2WsKQVnp0Vf0cJE+
	 +y1EqUQ9IQ3YyEARKwAEe6beAzqOcWBu8frM33tUwC8Gx6z93AhLl4r5wQrJ6KEFcU
	 DCIena00SbZLEh3vIifCWlCrOtTXCrJEQjOpa2fQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mat Martineau <martineau@kernel.org>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.6 616/631] mptcp: keep an orphan while it can send its data
Date: Wed, 16 Dec 2026 15:53:12 +0100
Message-ID: <20261216145310.666612280@linuxfoundation.org>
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

commit f5b764f45072bf2e8d5b65204f756c48148b8416 upstream.

The close timeout of an orphaned MPTCP socket started at close(), and
its expiry reset the connection, while some data could still be waiting
for the peer to open its window: a peer reading slowly or pausing got a
reset 60 seconds after close(), and lost the end of the data, while TCP
delivers it.

This timeout is there for the DATA_FIN exchange, see commit d866ae9aaa43
("mptcp: add a new sysctl for make after break timeout"), and for an
orphan that can no longer send anything. So restart it when the DATA_FIN
is sent, and when it expires before, as long as a subflow can still send
the data, which is then pushed again: an established subflow, on which
the peer acked something recently, at least the window probes. Until
then, as for a TCP socket that is not orphaned, nothing limits how long
the peer can keep its window closed, while it acks the window probes.
The timeout still starts at close(): the subflows are not TCP orphans,
so its expiry is the only check that the orphan can still send.

This was reported on GitHub, with a reproducer: a server writes 2 MB,
then calls close(), while the client pauses before reading the rest.
After a pause of 90 seconds, the client got ECONNRESET, while TCP
delivered everything, as MPTCP now does. If the client vanishes instead,
the orphan is now reset as TCP does.

Fixes: e16163b6e2b7 ("mptcp: refactor shutdown and close")
Cc: stable@vger.kernel.org
Closes: https://github.com/multipath-tcp/mptcp_net-next/issues/647
Reviewed-by: Mat Martineau <martineau@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261202-net-mptcp-misc-fixes-7-4-rc7-v1-2-9f03efcb1a17@kernel.org
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |   31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2636,6 +2636,28 @@ static bool mptcp_close_tout_expired(con
 		  inet_csk(sk)->icsk_mtup.probe_timestamp + TCP_TIMEWAIT_LEN);
 }
 
+/* Before its DATA_FIN, keep an orphan while a subflow can send its data */
+static bool mptcp_orphan_keep(struct sock *sk)
+{
+	struct mptcp_sock *msk = mptcp_sk(sk);
+	struct mptcp_subflow_context *subflow;
+
+	if (!sock_flag(sk, SOCK_DEAD) || msk->snd_nxt == msk->write_seq)
+		return false;
+
+	mptcp_for_each_subflow(msk, subflow) {
+		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
+
+		/* a live peer acks at least the probes, every TCP_RTO_MAX */
+		if (__mptcp_subflow_active(subflow) &&
+		    tcp_jiffies32 - READ_ONCE(tcp_sk(ssk)->rcv_tstamp) <
+		    2 * TCP_RTO_MAX)
+			return true;
+	}
+
+	return false;
+}
+
 static void mptcp_check_fastclose(struct mptcp_sock *msk)
 {
 	struct mptcp_subflow_context *subflow, *tmp;
@@ -2889,6 +2911,11 @@ static void mptcp_worker(struct work_str
 	if (test_and_clear_bit(MPTCP_WORK_CLOSE_SUBFLOW, &msk->flags))
 		__mptcp_close_subflow(sk);
 
+	if (mptcp_close_tout_expired(sk) && mptcp_orphan_keep(sk)) {
+		mptcp_start_tout_timer(sk);
+		__mptcp_push_pending(sk, 0);
+	}
+
 	if (mptcp_close_tout_expired(sk)) {
 		struct mptcp_subflow_context *subflow, *tmp;
 
@@ -3117,6 +3144,10 @@ static void mptcp_check_send_data_fin(st
 
 	WRITE_ONCE(msk->snd_nxt, msk->write_seq);
 
+	/* an orphan's close timeout is for the DATA_FIN exchange */
+	if (sock_flag(sk, SOCK_DEAD))
+		mptcp_start_tout_timer(sk);
+
 	mptcp_for_each_subflow(msk, subflow) {
 		struct sock *tcp_sk = mptcp_subflow_tcp_sock(subflow);
 


