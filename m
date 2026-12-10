Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915364;
	b=szbL6+E1AQ+Yo3vegmOOJpHP8v8LZO9cipwsBx7pbqoDmnRQleyuzHh4zMOww28Uh7/o
	 Q3KFKMpwiyEbWKeyqfhOYGPe6in/sjP86cWlqyKmxAUsJ5Rc/33ON/sOSuE8TI58k9nO9
	 MvqRiE4VoMyjQCQxZgQj/07ha15NJo70agyeYqv1dIyCiesMp/Okx3jraQWTm1OHDR7JT
	 NJqbqUb6YSBBGVkPN3K9a5vWL0WMkG1TCZNI3Idc8xJEr7tP2BSnIkRnTDts3970BNt44
	 phk1VuOntmNLX5UOI/zh3woOB425FyjGGyXK2xmD2NziF/0rVVq3ukULq9MmWZ8zoMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915364;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZWb85cRumcJBauJhaE5XvH2RkqFUqUC3U3JtaVltIIQ=;
	b=qth9p2cfCLR8sRD7yCc+00zYXAibrA1kiEUwHaaXAti1dfGzWFzH2B2laVB4XhE8la7l
	 tj91+P2pYn5kenzPNUhur8vBRBM/mZvx68ZcKSOpmZ1BgGN52tLUX4MKP+JOIi+uDnkOm
	 rZDU35E2ML/Z7qrJMoaaO3l7aQlhLEI7B/RrVYr4S/eU0ghU2d5YfRdwWlpqb+NpyOFkR
	 rZ0xk1N1whAhHNLuTN8i6yAV0wt9vS33BhZB639VYo1Aoiy8FfIFMFHFNJaj8lH+bMsdI
	 ELntdPaWPYFENXxnPtKmTG3c6v7G49LSLujugefM0xFEpqhgShfP2az/q43pic2w+nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bt23HXD1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAC2E606A31A;
	Thu, 10 Dec 2026 15:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Bt23HXD1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 292471F0092B;
	Thu, 10 Dec 2026 15:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915364;
	bh=ZWb85cRumcJBauJhaE5XvH2RkqFUqUC3U3JtaVltIIQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Bt23HXD1BCGDJvsC014Aq8ouo5YO0qvTe7sqfbd+zvIQlGUfj/Meo1nVKIvhUMqoc
	 /o2h1bZP5RnP/SgS9ykLfEZKd0KdJM5g9Z8LT9ZMhuxBNkG9NH1w1+0mWz9lOJVrBD
	 36SHiTN8wlgin1ttb7GFM8epCfQ2ib3iBRKgyBok=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petar Sakic <petar.sakic@ink.fish>,
	T S Rameshkumar <rameshkumar.t@phytecembedded.in>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12 560/592] mptcp: push queued data on passive TFO subflows becoming established
Date: Thu, 10 Dec 2026 14:40:31 +0100
Message-ID: <20261210134046.353764330@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

commit d7c650916aa1db338b39aa527594d18d557436fe upstream.

With TCP Fast Open, the data written by an MPTCP server before the 3rd
ACK is not sent when this ACK arrives, but only when another event
triggers a push, e.g. new data from the peer. With a request/response
protocol, the client waits for the reply, which can then stay stuck.

A SYN with a valid TFO cookie creates a child socket right away, which
can be accepted while its subflow is still in the SYN_RECV state. The
MPTCP socket is already in the ESTABLISHED state: send() puts the data
in its write queue, but this data cannot be pushed to the subflow before
it is established, see __mptcp_subflow_active(). When the third ACK,
with the MP_CAPABLE option, arrives, check_fully_established() marks
the subflow as fully established, but nothing pushes the pending data:
this ACK has no DSS option, so ack_update_msk() is not called.

The fix used here is to push the pending data when a passive TFO subflow
becomes fully established. Checking subflow->is_mptfo is not enough:
since commit e00b63056fb4 ("mptcp: fastopen: only mark MPTFO subflows
with SYN data"), it is not set when the SYN has no data, while a child
is also created in this case. syn_fastopen_child is then used instead.

This issue has been reported by a user of proxies over MPTCP: the
clients put their requests in the SYN, and the replies from the targets
close to the server were stuck. It has been reproduced with new
Packetdrill tests, where the server writes data before the third ACK,
after a SYN with and without data. Without this patch, and before the
earlier commit "mptcp: arm the rtx timer if a push leaves data behind",
this data was not sent:

  server-tfo-write-before-3rd-ack.pkt:24: error handling packet: Timed out waiting for packet

Since this earlier commit, this data is sent, but only when the MPTCP
retransmission timer fires, here after one second, as the tests increase
its interval:

  server-tfo-write-before-3rd-ack.pkt:24: error handling packet: timing error: expected outbound packet at 0.237174 sec but happened at 1.181857 sec; tolerance 0.100000 sec

Fixes: 36b122baf6a8 ("mptcp: add subflow_v(4,6)_send_synack()")
Cc: stable@vger.kernel.org
Suggested-by: Petar Sakic <petar.sakic@ink.fish>
Suggested-by: T S Rameshkumar <rameshkumar.t@phytecembedded.in>
Reported-by: Petar Sakic <petar.sakic@ink.fish>
Closes: https://lore.kernel.org/mptcp/CAFPPu1gU2Y-D+d4i3F0MoNkYK+e1U+=X3qf6QycjfKBw+8snPg@mail.gmail.com/
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20261116-net-mptcp-misc-fixes-7-4-rc4-v1-4-bf7656de653e@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/mptcp/options.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1065,6 +1065,8 @@ set_fully_established:
 
 	mptcp_data_lock(sk);
 	__mptcp_subflow_fully_established(msk, subflow, mp_opt);
+	if (tcp_sk(ssk)->syn_fastopen_child)
+		__mptcp_check_push(sk, ssk);
 	mptcp_data_unlock(sk);
 
 check_notify:


