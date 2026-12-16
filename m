Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438037;
	b=gnzqMyEkSEiubQ8BDvoGZFHRwjroXKu69KYo8/oxNvnk/ehDaaOXcyapcMSkVNu6JOwJ
	 dS5FgXxSwd7luKKOVqioMG+M1EevvhHL/w+6kXrW9FkaNDhalamC2DuRZmfiZzQcbsQJ4
	 QY680PVbZKIF0FMqAGzUdx/ixg79kYlEJJ7esZvol41jsk2jFwK8ToHonkJugs26OL+OX
	 gFp8l+bL+OcDtiCOaiYtnOalfcd1FqkjkWrnqVjud0tZwSpSES8LM7lFe5b+zBGwJaN1z
	 kKntc4RcPeX76uhIb98tUXRxPWaLHnmF1GjpGFQD6CftzBTg6MOGM8ne83NWRV3qpEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438037;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=w2BkWQcectG2RElnuGoi/W2TRBf23WNnptvf+3Roof0=;
	b=Mv/8fruqFUgZnE638zql7MyjQ58o6LQ1o63Y2Ad9oFJUAPSdSlr7PZuKkhT4hWHHfKZF
	 7rkUUl1hFVnDORnTskiuEwEcrOL5K7UwK9U9LWP3mPTKgt2Ou/O955qP4pHiqKNVxyKed
	 ACdvlTek2X1SFG2x5TVWlemvbDEa8+i/Ve9nG3A1FrS7fvcRlHSjKB0DSyHbQDjKDOO/G
	 uu3fbDDegnNtyBF1TgkMlT6hjRzXCb6w8aWHygrdaC7UmadsUwFm96MlqZXfr+jZ4KCCz
	 ur0J30CKPvjQWRhfmnJdUhlsYcXFr9OYy3sNgZY4YOqtRE8VgzgG5Qn+XBPjcqpdnRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bAA7+Vjj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81D20606A320;
	Wed, 16 Dec 2026 16:20:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bAA7+Vjj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D4441F00936;
	Wed, 16 Dec 2026 16:20:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438037;
	bh=w2BkWQcectG2RElnuGoi/W2TRBf23WNnptvf+3Roof0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bAA7+VjjLmmXUEq3ZoC4UjXHdBF4jkO50FKDkS1gBthqIG3+Ge0tWRwp3M4PFKfa+
	 s6LB9FvySMV7xOfC9CzkONY79yxd4FwP6KVcnFj5ecWkygcTZ7b60iDpd5bUphWvl7
	 cRtnViokAL4qjuEEeguqY/yeo6kQI9+yxz+ai9XA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 200/986] bpf, sockmap: Dont let an SK_PASS verdict cover the next message
Date: Wed, 16 Dec 2026 15:40:59 +0100
Message-ID: <20261216145334.274943681@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit f4c044966d6c896c46ea0fd929df3b7c06529ef8 ]

tcp_bpf_send_verdict() keeps the verdict of the sk_msg prog in psock->eval
and runs the prog only when eval is __SK_NONE. For __SK_PASS it resets eval
only after tcp_bpf_push() returns 0. But the push can release the socket
lock in sk_stream_wait_memory(), and it can fail. Then another
tcp_bpf_sendmsg() sends its message and does not run the prog.

With bpf_msg_apply_bytes() the verdict covers apply_bytes bytes. After a
failed push, apply_bytes still includes the sent bytes. Thus the verdict
covers more bytes than the prog requested.

Reset eval before the push when apply_bytes is 0. If this push fails, the
prog now runs for the rest of the message. The same already occurs when a
message does not fit into one sk_msg.

When the push fails, subtract the sent bytes from apply_bytes. When
apply_bytes is not 0, eval stays __SK_PASS during the push, and the prog
does not run for another message, as today. The verdict must still cover
the bytes that a failed push does not send. But such a message also lowers
apply_bytes. Thus, if apply_bytes is 0 after the subtraction, end the
verdict, as after a push that returns 0.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: John Fastabend <john.fastabend@gmail.com>
Link: https://patch.msgid.link/20261102072112.4160195-4-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 611b26ebbd79a..44094b71b88f9 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -459,8 +459,22 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 
 	switch (psock->eval) {
 	case __SK_PASS:
+		/* The push may sleep without the socket lock, and it may fail */
+		if (!psock->apply_bytes)
+			psock->eval = __SK_NONE;
+		origsize = msg->sg.size;
 		ret = tcp_bpf_push(sk, msg, tosend, flags, true);
 		if (unlikely(ret)) {
+			/* A part of it may have gone out */
+			sk_msg_apply_bytes(psock, origsize - msg->sg.size);
+			/* Another sender can use up the rest during the push */
+			if (!psock->apply_bytes) {
+				psock->eval = __SK_NONE;
+				if (psock->sk_redir) {
+					sock_put(psock->sk_redir);
+					psock->sk_redir = NULL;
+				}
+			}
 			*copied -= sk_msg_free(sk, msg);
 			break;
 		}
-- 
2.53.0



