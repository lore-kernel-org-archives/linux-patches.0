Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869708;
	b=kW9lKMijdF/mYy9PSPY6MEjpSzLOh4SutyJORS/ltymf9GC8lL8cfDHFGnBLzlbYF3ab
	 ChGrEUxEXj08CftHxybi08H2/ezt4d2CPbpc0B98oKnqPM0Njb+Kn0rYBEJA4iRXAX3eU
	 cpmySUwtm/+4BGEZXL03I6hgqyLV9Va/8dbrATiZlf+DyP0WpTTsrl7w/DxsgShVSdmoI
	 2Vj6Zlke8G0V/FsRc/Uy1bUanXEAVDyMVrgAEcI8r5etAmdxcQSCk2dpEMBevBx0mcU6D
	 YAG8zuAULqWBG8cKA/1LvTL3l87g/BedEaJN8t3U06m/SLCRCkodxucm/Tr+0/uCqIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869708;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hKQswlgZVGGx5ksDasXSPf4FH0YZNt1350Ri56njq7w=;
	b=UYi+RFXQn8Dv7BtNSSWyeLXmXohIfPXAYM6CzUKMyFa/Ep/7ATvNnThRPeU7fzvZtFHe
	 dK39T1A1GHyB7bdp00FBWm2ZvMBNALsmyMj2XaYBx0llpiV9T6sUPczVoGCLVhGv6DE03
	 cyt3pmqLm8+7dljDYFSMljelTMWt3tiLdt1lleeg/1cc8uKmosP+lh8P0Bj6EbtgCvxHg
	 g5OY9DDBKc89G+qNKt6I6g5PMq/ZfygXgN8fSryCK9Hlkd8Ph7CZVJoS7+hH9rHEUUF4h
	 Gt/L7S+xSVu1qW2dSF6D5Bd/gJ2Wm3oNVWdAeID643/rfn2+O3QYVGoYC3Cn1GahyWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FMS6boTZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 206DB606A31A;
	Mon, 21 Dec 2026 16:15:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FMS6boTZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 81D921F000D9;
	Mon, 21 Dec 2026 16:15:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869708;
	bh=hKQswlgZVGGx5ksDasXSPf4FH0YZNt1350Ri56njq7w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FMS6boTZS8po7ajOetUPyZoS/njvpafeCTz1dJj3/Q+rtpZ7FB6FuJawTzv+hlilW
	 VY+2lRsaV/yeKof6uQ/JOWSXszw1pfLqxm6pED37Joh0SOJ93Zj0fiING4dP51bgwf
	 tOd8QQ/hmsy0/SXK3bWPgcCE60rY0Fg4eri9LqTc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.18 144/336] mptcp: reset the subflow on abort after fallback
Date: Mon, 21 Dec 2026 16:51:25 +0100
Message-ID: <20261221155106.687758829@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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
@@ -2508,6 +2508,10 @@ static void __mptcp_close_ssk(struct soc
 		subflow->lent_mem_frag = 0;
 	}
 
+	/* also before accept(), not to reset again in inet_child_forget() */
+	if (subflow->send_fastclose && ssk->sk_state != TCP_CLOSE)
+		tcp_set_state(ssk, TCP_CLOSE);
+
 	/* If the first subflow moved to a close state before accept, e.g. due
 	 * to an incoming reset or listener shutdown, the subflow socket is
 	 * already deleted by inet_child_forget() and the mptcp socket can't
@@ -2526,9 +2530,6 @@ static void __mptcp_close_ssk(struct soc
 	if (dispose_it)
 		list_del(&subflow->node);
 
-	if (subflow->send_fastclose && ssk->sk_state != TCP_CLOSE)
-		tcp_set_state(ssk, TCP_CLOSE);
-
 	need_push = (flags & MPTCP_CF_PUSH) && __mptcp_retransmit_pending_data(sk);
 	if (!dispose_it) {
 		__mptcp_subflow_disconnect(ssk, subflow, msk->fastclosing);
@@ -2934,10 +2935,7 @@ static void mptcp_do_fastclose(struct so
 	mptcp_set_state(sk, TCP_CLOSE);
 	msk->fastclosing = 1;
 
-	/* Explicitly send the fastclose reset as need */
-	if (__mptcp_check_fallback(msk))
-		return;
-
+	/* Explicitly send the fastclose reset, a plain one after a fallback */
 	mptcp_for_each_subflow_safe(msk, subflow, tmp) {
 		struct sock *ssk = mptcp_subflow_tcp_sock(subflow);
 


