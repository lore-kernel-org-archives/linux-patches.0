Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868781;
	b=XZAVWrPdBZrD2hc2scZimtvsvWBl+S3d0e/JEXOAvsm7+L+pI7l3vLGZRxsrJfHMtEJb
	 DIX2SBKO0cWMaYf0HZYn+0AXoqMqVK6aKuU3XM8FW3SQYiEJ3XKWLyynyJ0/5iTtlyHkd
	 XA9FJOaNOrtZafFrixuqNttEEx//EHO1Q2lvqkZI5pIs7/k9MnmB10mki5tIMPX9l0mIo
	 +PUtJ8RBKe3tKRTVh/beXoqATxDYMCcKymm+PWK8CpAcoL9uV9ToNCvANF8B9gr5VetNL
	 E1euVYvkPQQeLz8eWoFR4mOfqvnNqollHxRgik9j7B/lOj83ZvaRZVKpO1X/xU7I1YA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868781;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3C9LmFTx5nJTegNxJbrajI4NT0keAqjdBV/zm7b9jJs=;
	b=ucyeOcuaLECLVvhVSjvyy0QqPc4wdcCQW9X9eMDeRJ0n9y78gh6WCICZ0jWC6GKs1nfn
	 eVqDlAl8vtViH7DuyUP1oY/+QpgYIZqrGTTmhdGzdnqt0lyacycIww6ZUJh4DzMdlbJho
	 5n/nCRdbropFsp4JMii1QUUIArh1+0JTtnXU61ilnI1hjPNLCyz9F7mTWTLVCXJix3njH
	 Ri1H5uatFUotP5/eA8vClx0EWcX+b14jiVpX/LbhoMB86mhZnz4mc+5XG52fRezNfLugb
	 vLxLdD28LBHAcFOcdjpJlo9+pExAlVn4Wt60UgCNWKP7yCX5gooPo1fbDM+tRIioyMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BT27XfCT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83F69606A31A;
	Mon, 21 Dec 2026 15:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BT27XfCT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A856B1F000D9;
	Mon, 21 Dec 2026 15:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868781;
	bh=3C9LmFTx5nJTegNxJbrajI4NT0keAqjdBV/zm7b9jJs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BT27XfCTlHdbnKbT/MeRtcYz7+ApXbxKcbhzz3tgODGXPNb7EmHp4HhoDZZ1x7DOa
	 qf3CP+Nwp7tMa4sj6+T/U3l5alCixaHiLUJ1qiv9PBwgvncvaQHU1WlgolBAGcm5IN
	 AEbPD4ox0qw7FJeec4q0St3SXPE87ZSTczPJfvGI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 135/359] mptcp: reset the subflow on abort after fallback
Date: Mon, 21 Dec 2026 16:50:35 +0100
Message-ID: <20261221155109.211095639@linuxfoundation.org>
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

From: Matthieu Baerts (NGI0) <matttbe@kernel.org>

commit 595c602643cd282baf56f6790947ba7081000b4f upstream.

After a fallback to TCP, closing an MPTCP socket with unread data did
not reset the connection as TCP does: the data still in the MPTCP send
queue was dropped, and the subflow was closed with a FIN. The peer then
got a truncated stream, followed by EOF, without error.

mptcp_do_fastclose() sends a reset on each subflow, except after a
fallback: send it in this case too. No MPTCP option is added after a
fallback: this is a plain TCP reset. In the other cases using it, with
SO_LINGER set to 0, on disconnect() and when the close timeout of an
orphan expires, the subflow was already reset after a fallback, via
tcp_disconnect(), in most states: the reset is now sent as without a
fallback, also in LAST_ACK or CLOSING, while TCP does not send one there
once everything has been sent.

When a listener is closed, its MPTCP sockets not accepted yet then got a
second reset from tcp_disconnect(), as already without fallback since
the commit below: move their subflow to TCP_CLOSE after the first reset
too, as done for the other subflows. This has been found by an AI code
review agent (Clashiko), and confirmed with Packetdrill, by counting the
resets: two in both cases, one with TCP.

This issue has been found by an AI code review agent, while reviewing
another fix, and confirmed with a new Packetdrill test: an MPTCP client
falls back to TCP, receives data, and closes the socket without reading
it. Without this patch, a FIN was sent instead of a reset:

  v1_connect_tcpfallback_close_unread_data.pkt:19: error handling packet: live packet field tcp_fin: expected: 0 (0x0) vs actual: 1 (0x1)

Fixes: ae155060247b ("mptcp: fix duplicate reset on fastclose")
Cc: stable@vger.kernel.org
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261209-net-mptcp-misc-fixes-7-4-rc8-v1-2-60e7d20d3bb6@kernel.org
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/protocol.c |   12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

--- a/net/mptcp/protocol.c
+++ b/net/mptcp/protocol.c
@@ -2674,6 +2674,10 @@ static void __mptcp_close_ssk(struct soc
 		subflow->lent_mem_frag = 0;
 	}
 
+	/* also before accept(), not to reset again in inet_child_forget() */
+	if (subflow->send_fastclose && ssk->sk_state != TCP_CLOSE)
+		tcp_set_state(ssk, TCP_CLOSE);
+
 	/* If the first subflow moved to a close state before accept, e.g. due
 	 * to an incoming reset or listener shutdown, the subflow socket is
 	 * already deleted by inet_child_forget() and the mptcp socket can't
@@ -2692,9 +2696,6 @@ static void __mptcp_close_ssk(struct soc
 	if (dispose_it)
 		list_del(&subflow->node);
 
-	if (subflow->send_fastclose && ssk->sk_state != TCP_CLOSE)
-		tcp_set_state(ssk, TCP_CLOSE);
-
 	need_push = (flags & MPTCP_CF_PUSH) && __mptcp_retransmit_pending_data(sk);
 	if (!dispose_it) {
 		__mptcp_subflow_disconnect(ssk, subflow, msk->fastclosing);
@@ -3182,10 +3183,7 @@ static void mptcp_do_fastclose(struct so
 	mptcp_backlog_purge(sk);
 	msk->fastclosing = 1;
 
-	/* Explicitly send the fastclose reset as need */
-	if (__mptcp_check_fallback(msk))
-		return;
-
+	/* Explicitly send the fastclose reset, a plain one after a fallback */
 	mptcp_for_each_subflow_safe(msk, subflow, tmp) {
 		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
 


