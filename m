Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440856;
	b=iLboOklZsdviWOZy8/HAuIZtirO85lhT3H+QlSX/bT+l2kb9Kj7ciLfo4ktPdSTjN/Bz
	 rye0feldU70uv8F06orXRxzqTzT5aiRf806GUp+LS3grisSOZOFHUyUxhiKC6cu+kaiLv
	 5tLvm1tfc2I+CxW+Zr5hvQzQg8NYFCrkvW9nN2A8P7fljj3KgrFHlkwArdEcPFYZJoQPG
	 +E4PxyPtsR8WTkYR7RBR+y0Zyu+HbNRUseWlQRQJaFWJ2P2pHrWH7XWXtEz6SZbXAKPIt
	 Wx1NGGy9sJnMW+TlPTQtSKOHNrKOOwERH/WIri66w9jyPGkv07LUmrB7TWRB4PxhujA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440856;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kv2M90uNx7yud7rEiJ6M0qtaVlQI3bLFxJDMGy3aaQ0=;
	b=VX0h9J4rtyWD7wtyPqOCnk4sw5Jd4+YZLS0J6mSsKossVhFB+s2PTaQbSUZHABWjZLmk
	 mPlmwG4fCvJNFX0ma/oFSESlbudSKq7eUYuQJu8QaFmxSlxPywt+h511uJxl/EK1U98jy
	 M1nifi4z+pL9g/4gfdPfrwnbkq5UuBNmNE5dPFBE/5mJu7+FUCYHg/IjaacHzCf0jwTC/
	 MJzZ/pY0jMjyHp5X/VjbhJpTLt2rgCE+mW2rTRPqQqrqlnPX6hhdLzJ8VzKSJ9FPRrwD5
	 vYhlSaE9MVl/wq+NAFO+RFSc/fYyChuujf+I0ouulYayX75NVhQ+WJzSUjrv4Bb5dhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hy3UaAq0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255B8606A31D;
	Wed, 16 Dec 2026 17:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Hy3UaAq0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 727E41F00936;
	Wed, 16 Dec 2026 17:07:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440856;
	bh=kv2M90uNx7yud7rEiJ6M0qtaVlQI3bLFxJDMGy3aaQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Hy3UaAq0x5OjTF2xZHzyK8QVsUHSNLo1xT5AZPbhRv2fxeMl2pTL0DZ7wtEEMiNtf
	 i41YrhFHOW58K1GL00hEQhoTigpiEIlRR3Gxd7n3nb/Mmt9DVzKc4U3UDvGK+QXbBm
	 8TqPj77NmHxzaO2uYl5Z+hhJs37W+qDx0vYxS1o0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 216/747] bpf, sockmap: Dont let an SK_PASS verdict cover the next message
Date: Wed, 16 Dec 2026 15:44:46 +0100
Message-ID: <20261216145311.651945133@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index a76ea6897699d..56e6755add19b 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -460,8 +460,22 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 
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



