Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911451;
	b=sucY1fKyH+QigK0f6tbrIogoBEEfqr61yfoQpGk3UsOwrP0eGrYyJOeaxjY/27Bhc321
	 MR9rvu6U6IWq2oQIolgHGV0XIxZR7ptdSRZ5u2VIQiK8GAqx1kynV/1MJVTHdzw3xllD1
	 oLic+uA78iJoQpCbHc+lLWXp6HDUPS340VcH7e4y/n9XQUZnwe0Ntofgwma2fDOP7gElp
	 uAwGgtpQspZZWb3nH9Ts6almsuhB2Tzj+mb3Z5iL8R/Eeo4gd8gd/sOiphjdARUXc9lrq
	 YBm4mRiLF9xFcMsAxKAaK7H0GO3ItTdff8Ru76isNUex4M9uX99kMz797ltWIG629/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911451;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gYr3i70c59DEkdh3Myb9uvD7e74mSRBMBP3rrK+maUw=;
	b=EaMRJgsT16CFwa7iiCffReSm5a3c5xxV1ECuZiFu3nh2xkVn+/2Rey0vgfzhdOjA0QcC
	 nT2vSsproRGPg65Or4UXD2ksh2fvHU3sGKE//ML5d7RrdHozzBqXsNxu+MpcZEf/WMEM3
	 /99u6Kk7+1zzK1dcHFdfzjf9+DcFU4Yr2WGPnOY45V6tuuct+2Qjmgg90LIuYB/1NqEOk
	 y5Sfcuh/0mpAXrBUXTqdiNcjeehp6ItmX/rzkNfvJjb4v83Mev4nUfsqjYCwto2CnjK/x
	 0Xt42Kp5JksYsxXcIPbtafdacmUWQjSEw2OgnazBGdFiRHaPF3+YDc7dMMOmQzrrGUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tfKuePMN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 365E6606A335;
	Thu, 10 Dec 2026 14:04:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tfKuePMN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 50D681F00A04;
	Thu, 10 Dec 2026 14:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911450;
	bh=gYr3i70c59DEkdh3Myb9uvD7e74mSRBMBP3rrK+maUw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tfKuePMNjavI98AW/B48PKnLTk+IT1AiIN/b59Y/G4MYdJU10bRNVgvv4fB7ubs3n
	 HBhbN7fAb9U7kK/F2SFw9GxFYSaljEb/5QV4yzGDZz7xqJeKHStaLqknAZK7sHnzxm
	 CowWEbB9K7Ftu9q7Z6ke5bMhs1AIZIihnBCI8j5Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petar Sakic <petar.sakic@ink.fish>,
	T S Rameshkumar <rameshkumar.t@phytecembedded.in>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 470/509] mptcp: push queued data on passive TFO subflows becoming established
Date: Thu, 10 Dec 2026 14:40:17 +0100
Message-ID: <20261210134035.816066411@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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
@@ -1051,6 +1051,8 @@ set_fully_established:
 
 	mptcp_data_lock(sk);
 	__mptcp_subflow_fully_established(msk, subflow, mp_opt);
+	if (tcp_sk(ssk)->syn_fastopen_child)
+		__mptcp_check_push(sk, ssk);
 	mptcp_data_unlock(sk);
 
 check_notify:


