Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442466;
	b=Hln+3yMRnIAG4+VgC2DcVBWX0grsg2ZeiQf06Li+vKSdkQyEbDRLbAFyMtWKLT7wv/Qu
	 X833ZvmRsuMlMuBwb8VPGWRVq9PxPnd1n0VC8M6a+MS/WgNQ2RhfsCfIK900TALozmByr
	 HXgnFZ2IUJdQLCa4aXNAYMI+llRtBQjTSeMNcjjZMoFJocKB/ZtXUntMH952SgxvPiQmS
	 e0bh/DIYbMnw3CbyhR4Vw4FW+q6TOKLHRPZfEcGpGzg4UMX+ezTgBYKamIm0pMaQdvD7R
	 314i0F9yCJw5mOy6TQZFfYeholnPrqLI+to+Vuq5bc9QtzfyuLZ5ENISGvbpf/VZxoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442466;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=dDT4LTzfsqZ1YZXgkfFeax/8rWJk+L3RKb/PaJueDcI=;
	b=L7202HAEW5neQ2EvA1tWfmIFbz3+HR3N/DqHIIL6vgV2gKPk+zhA3zSCM1foN4rEA38E
	 cR0w1mEeucb2/lN2liyQtDRl88nLPCUmxblkIBB1injMqgwrR9PjSZIfKRhPj9pfsrUHp
	 23eiKVRPfXBBnktVkmoqIflPHAPz+jrIkdD8R9q7I9AaxgigBG1c0e+Lm6h/mYk1e3Awe
	 L5fWdbhv0x+pDme00s3RQj0/9j2Pym3CHgOy/JB63yE9Aa9hOZEmv2f/D73hYwugGLZcI
	 XgmaToLsB/bCtFnF16EzzPJigAvId7lGalqaK3YJ+xPbKVIhPlG0pPi28zF8XVgHcJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BVnFXWEm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55BB5606A31D;
	Wed, 16 Dec 2026 17:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BVnFXWEm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A91C41F01562;
	Wed, 16 Dec 2026 17:34:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442466;
	bh=dDT4LTzfsqZ1YZXgkfFeax/8rWJk+L3RKb/PaJueDcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BVnFXWEmIoAz+O45axqwi71JZdbyGTTAVJ7zL497Pc/xrZi4W6oesoElzMXetUIhu
	 u20zflIlWaElaxphGIXZBv77Dl+tQSemk0jVpijgHojgmrV2bQj+aGpm3upGJgFQX7
	 N2TYdY2iqazc13rbNouFl2JoJfye69ggGpRUHrDs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Petar Sakic <petar.sakic@ink.fish>,
	T S Rameshkumar <rameshkumar.t@phytecembedded.in>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 047/631] mptcp: push queued data on passive TFO subflows becoming established
Date: Wed, 16 Dec 2026 15:43:43 +0100
Message-ID: <20261216145255.247581405@linuxfoundation.org>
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

[ Upstream commit d7c650916aa1db338b39aa527594d18d557436fe ]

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
[ sashal: Replaced the missing syn_fastopen_child flag check with !is_active_ssk(subflow). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/mptcp/options.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/mptcp/options.c b/net/mptcp/options.c
index 4770dafef9d92..77b749461b98e 100644
--- a/net/mptcp/options.c
+++ b/net/mptcp/options.c
@@ -1063,6 +1063,9 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
 
 	mptcp_data_lock(sk);
 	__mptcp_subflow_fully_established(msk, subflow, mp_opt);
+	/* Only Fast Open children reach this step on passive subflows. */
+	if (!is_active_ssk(subflow))
+		__mptcp_check_push(sk, ssk);
 	mptcp_data_unlock(sk);
 
 check_notify:
-- 
2.53.0



