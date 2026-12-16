Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444427;
	b=G4NiLlXN4CyZm9UO9FusYSIYY1rZDtkXqn0xfR7w4DEbbfabaD+g8yaMQCARSr+cmKHe
	 fJH8fylh4OD5ivZMdd+sf6B9NoXpOdjgwqW7xY+Fem1lSBP+USSNKxA4Hr4E+yVapcB63
	 BVwp5Nlj7j4xyDI5BJtQ/UQ+z/0agXzJUzbqIJJFD5fy2aXUHwP0cnc5PaGRKgSmsoddI
	 onBIUlzpRvC0Ve/uegbqiwu//+PGTaM/U8EVpwNntI34NQu1bq/ATrxb54gl3S3r7ubH2
	 w33DFn6Splz04p1o037aRxH4VrWsfx6RDBdp5KuFKhmVQsnQeJWk4JVihtqsDzzY8fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444427;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UxAPZxHzCI7ze9rSyFILG+8Z0xklq36iFp4dFLqMelA=;
	b=u/vVGA8sEKNNaYl7uGNz01Ceznhi7un9eoIzO/z+RvvFMi3I9q/IItuZXbwnSPyIQLs8
	 +VROdHLmAgh/IT7PQ4jw2qWJvcd0pdCem3OphFw3PnLGR/Fvt30sZFjCbQRLP9TCSpr2t
	 NDIxSN/n0T1gCIGiDDinwlp6r8C3eJYW7QEv0ulwT6Qgi48j7mNBaTIS3Hrq/hqkstrJ1
	 ERTo6zIQTn3tSjLRe9t57yI6gQcTgYTza5Tae9VdoUs3s/zwvMNKV+cYwgPb0E9i3E+7/
	 nAaW1KK82vBRu+DlB/WsEH4OV6kTNBiXXH3QEF6PUt/meT69U7AHvHraKrPCemGLVmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Dd0LwsA/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F06A606A6AA;
	Wed, 16 Dec 2026 18:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Dd0LwsA/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E06D81F00936;
	Wed, 16 Dec 2026 18:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444427;
	bh=UxAPZxHzCI7ze9rSyFILG+8Z0xklq36iFp4dFLqMelA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Dd0LwsA/DWHBFSes9TDbsiUW1fP5yUxbxLAsNLTYqznxmA6Sn4UcWi6wX+XfwyGVn
	 DBC94gR+AOc6VQP95ywz9iQynzNKroHY2gCNRIsHxSq9nwuA/Kxwo8Q4cgrKiaDlxA
	 Ia4uwwk1BBhRZZs0zuSojrUCdOmFjw7lI5kRYasU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Yuchung Cheng <ycheng@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 105/540] tcp: Skip active TFO blackhole detection for passive sockets.
Date: Wed, 16 Dec 2026 15:46:02 +0100
Message-ID: <20261216145248.957357181@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit a315bda185d4b0b50a387162370ee0b7cca86faf ]

tcp_fastopen_active_detect_blackhole() checks tp->syn_fastopen,
tp->syn_data, and tp->syn_data_acked to pause active Fast Open
globally when an outbound TFO connection hits consecutive timeouts.

However, tcp_fastopen_add_skb() also sets tp->syn_data_acked
to 1 on passive child sockets when accepting data in SYN.

When such a passive socket later hits consecutive RTOs,
tcp_fastopen_active_detect_blackhole() misidentifies it as an
active client socket and calls tcp_fastopen_active_disable(),
disabling active TFO for the entire netns.

This can be reproduced with the script below:

    0 `sysctl -q net.ipv4.tcp_fastopen=0x203 \
       net.ipv4.tcp_fastopen_blackhole_timeout_sec=3600 \
       net.ipv4.tcp_early_retrans=0`
   +0 socket(..., SOCK_STREAM|SOCK_NONBLOCK, IPPROTO_TCP) = 3
   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
   +0 bind(3, ..., ...) = 0
   +0 listen(3, 1) = 0
   +0 setsockopt(3, SOL_TCP, TCP_FASTOPEN, [1], 4) = 0
   +0 < S 0:1000(1000) win 32792 <mss 1460,sackOK,nop,nop>
   +0 > S. 0:0(0) ack 1001 <...>
   +0 accept(3, ..., ...) = 4
   +0 %{ assert (tcpi_options & TCPI_OPT_SYN_DATA) != 0, tcpi_options }%
   +0 read(4, ..., 1024) = 1000
   +0 < . 1001:1001(0) ack 1 win 5840
   +0 write(4, ..., 1000) = 1000
   +0 > P. 1:1001(1000) ack 1001
  +.2 > P. 1:1001(1000) ack 1001
  +.4 > P. 1:1001(1000) ack 1001
  +.8 > P. 1:1001(1000) ack 1001
   +0 `nstat -z -a TcpExtTCPFastOpenBlackhole TcpExtTCPFastOpenActiveFail \
       | grep -E "TcpExtTCPFastOpen(Blackhole|ActiveFail)\s+1"`

Without the fix, the last nstat shows these incremented by
a passive TFO sk:

  TcpExtTCPFastOpenActiveFail     1                  0.0
  TcpExtTCPFastOpenBlackhole      1                  0.0

Let's skip passive TFO sk in tcp_fastopen_active_detect_blackhole().

Note that tcp_rcv_fastopen_synack() sets tp->syn_data_acked to
tp->syn_data so there is no path where only tp->syn_data_acked
is set to 1 on the active side.

We could check tp->syn_fastopen_child and return early but removing
tp->syn_data_acked check is stable-friendly.

Fixes: 7268586baa53 ("tcp: pause Fast Open globally after third consecutive timeout")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Yuchung Cheng <ycheng@google.com>
Link: https://patch.msgid.link/20261201104011.2286047-1-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_fastopen.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
index f336553d4ab41..b68db854167aa 100644
--- a/net/ipv4/tcp_fastopen.c
+++ b/net/ipv4/tcp_fastopen.c
@@ -596,7 +596,7 @@ void tcp_fastopen_active_detect_blackhole(struct sock *sk, bool expired)
 	 * Fast Open globally after hitting the third consecutive timeout or
 	 * exceeding the configured timeout limit.
 	 */
-	if ((tp->syn_fastopen || tp->syn_data || tp->syn_data_acked) &&
+	if ((tp->syn_fastopen || tp->syn_data) &&
 	    (timeouts == 2 || (timeouts < 2 && expired))) {
 		tcp_fastopen_active_disable(sk);
 		NET_INC_STATS(sock_net(sk), LINUX_MIB_TCPFASTOPENACTIVEFAIL);
-- 
2.53.0



