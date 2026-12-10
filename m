Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913602;
	b=2m+DPWIl2p1AkuJ5gt0S3mzOYQEUT/7uCm9riktxLmuwoMgA2om4wKbbqaRggoqFtlL8
	 QfrxHZf6FFo7IY40373YpQSHrjF0qmCYVTQ+IQaWDma7Ytww7mHWUVtN0jPhRzDq2eOLM
	 FGc+vgMWJWK4bzbF3tpV4NntyqhF2Os1i7A+S0msf8mh6LEMEJByXBw9TbQM9ASMURk6t
	 uhfyTKP4lsgco5gZYQWG+O5YLajxgY8j7EwhcpX1yr2fxMu5KUN3aL6oYy4nnNFSQvJjE
	 qnH62tn9Q9HynrE8f6N/2ZkaPkGgqyJwjQM8Midl27vhsRJSWzmsRKo0MVkJ05vVqMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913602;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3OiyNmPLyTwBM0qvN14aQfwEiiAGmqPWOWRXF/k35u4=;
	b=5S3hyU8mgNPPgoFXFpqgHG7soLa7o/iLBZbP1XXYzSpBXyy7U0bqbj8otM5l+DxDvXa4
	 MYP8LpF72i7M2JJSXCLIl14Fr2/WUqtB8iRWMPf8y3iO1+8WKEzEMCMW8BESBYA2R8kjp
	 6znEPz4FCoB40vzf6LcCI15gVtW7eSyHH+4c1R1kTRjuCpjbch6Mkgyg1Rs3cQItB3CIR
	 9ZnLp2qbwfZt2MZ7YD10toCY7t8lMCD/zc0JOvwrKVOJgAs99Y9iRe3EGLk5C3sVq/wvC
	 pVEqMXAfe08dY/0h/le0efYyIseQ+lpc7/wpVJ8tgMytFhkqEVoD+A4j/aPp7HIaxAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zxGWknp0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 792B2606A31A;
	Thu, 10 Dec 2026 14:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zxGWknp0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 024FE1F0092B;
	Thu, 10 Dec 2026 14:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913602;
	bh=3OiyNmPLyTwBM0qvN14aQfwEiiAGmqPWOWRXF/k35u4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zxGWknp0pva/k95QYIoeNdcMXh8/7Sxhyv3bEpQdFl0mh9iGgwslZsH1SQvMTfqac
	 gA8pHnchiSI6QBoASWqOebqlTacbwJe844nmef+byoaznHOJiwNcX+eAxmltK1ykdG
	 q/LlQ5fww5B7f3qjkLDfQFt004MRfAc4bTOdImEM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petar Sakic <petar.sakic@ink.fish>,
	T S Rameshkumar <rameshkumar.t@phytecembedded.in>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 554/588] mptcp: push queued data on passive TFO subflows becoming established
Date: Thu, 10 Dec 2026 14:40:26 +0100
Message-ID: <20261210134045.957272517@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
@@ -1067,6 +1067,8 @@ set_fully_established:
 
 	mptcp_data_lock(sk);
 	__mptcp_subflow_fully_established(msk, subflow, mp_opt);
+	if (tcp_sk(ssk)->syn_fastopen_child)
+		__mptcp_check_push(sk, ssk);
 	mptcp_data_unlock(sk);
 
 check_notify:


