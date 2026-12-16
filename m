Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444584;
	b=5eYk+TKTls8e3fT9ULRcuAwvLDSmNx1ZZHvmmT4/eX2iA3jG79S6IRK5fZuzC/zs/PRX
	 7LDSLGaPsf+xL75TOZVHUJJj9cZjDF/UEJ/tLDjq3SC1BP6e387Ri0WAKPk5fs89Ff5kx
	 5Ah+b44UoLygkAD0o3yNNjxHD1EMYFb7jzoVnVG+jI+rRmmYOrSg96i+0YcWiJlTaKHNs
	 BRt8ot3t0Lood1EKaFM8XL/6kGwuqpm6IpqDMJMR2RgnwZ/YcJDUehJZG0D4Bq9/5i1k6
	 skH/9h1PwrnOSVwfsTCTGW/G/bQiAd5NrEYS7xXU8QS7m14N3vlMoK6OYaD4/U9ZDSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444584;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+LUV5OFozN5dsOXnxdyBM1z7l8fWJMtMAFaootwj44I=;
	b=GHhfxup4KeZsQKk59CYFHmpOB4CqrXfK1tXeVaSZIJxdqHL8QDmDQAsipeUK2aIiW0Kz
	 W51uGi+/a49dclnSnMljY5G16kv83fxm5jMOpjXWcRrqBVpU/Nsn9ZkGEtbhz0qzJCjHy
	 qKz3hI9StV7O84FS93bhitcfpX5bvGQWK4xgN8fk+IRwcyYeuOxTwDzDaIKXosAEUrTpP
	 M0o2FmYU6j8C/PQo75lbsC0TTMTAJtCn+mgWxue2ElbdpNkFU3AnC2vZBb73SnaX+N1Jc
	 XLrTQhPCFUR4++PrKJL/8ou5jRlODS0ZCz8S9qZFWKLWhqTwGgxuwTmnin1BVKSr9iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AUwfAvxO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E570606A32D;
	Wed, 16 Dec 2026 18:09:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AUwfAvxO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B0011F00936;
	Wed, 16 Dec 2026 18:09:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444583;
	bh=+LUV5OFozN5dsOXnxdyBM1z7l8fWJMtMAFaootwj44I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AUwfAvxODsyq4aou8OwXK8V2Nx/AxLFH0cp/xD6Kj8hts4h+4+N1gUcsafGxfVlNv
	 BV+swf+5n8eK8byNANZviHbjbXp14d1iyAXadk7aUec00xn6NIOSOPxGtVHKlzsQdj
	 m7oy6jSHiyJ2TPqk4/TZR1WiYHAg303puZtTf3ow=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 158/540] bpf, sockmap: Dont let an SK_PASS verdict cover the next message
Date: Wed, 16 Dec 2026 15:46:55 +0100
Message-ID: <20261216145250.528784775@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
index b9c7c569abaea..8f7d27d867d42 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -426,8 +426,22 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 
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



