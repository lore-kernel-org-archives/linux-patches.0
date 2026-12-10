Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917461;
	b=Nhw3ly6odTpYlGilFitleIcr33MYdpBwHTm/f3qRdIIIX8wt+Eh+OvsMPCpQbjomdey/
	 AhGEP2uPcWGI7uDzWAt4kwAU2X5n/bVPRnEO+uCrEUIA/7mhoSu0S/W5WL79RDdA0idLG
	 Ov7OHbNF6j9S4sgKCHN+6o1yPvrFP88pq0c2s8ldOm2kBM2QjPlVVHiDJikMx/sxwyGJ7
	 CKkUflQUZkH8llQU+h2djTx8fBl6rvbutEDiYPoR1DWNoCNi19Z2AVVXWKqYZag1N5GGo
	 Vx1TAmtqWXPfq7YAu9yyMtxET6XAdkq4SZSN4MLFvdxBMERKp5XMQrQdiPhjdUbrcEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rsvZeQpo8SX2i2Td53CT3Tb4gECoVXRQ6KOgfqKsw5I=;
	b=w3bCmcwR9h0AKxV3BK2zScNNveoy5bFgU+OqZgZPBw2wRdVSxZkGPjXhK2oyIYxX9tgC
	 8ypflYhL9W2rTYa//O+S8sxbkCoyp5D3z5TSDIcDRgWTSnFdXUwaS6rP7y7g6ASnB7U/J
	 FzM9/ya5KYTau9pKNCoEYA/81Ng7bPzd+ZDVfIdawmC+ILbvAhpFuGocJyLRmMznoFE3u
	 u0RP8lr9oO68XSZuj43ShOcDh61pPGlPUDnZSIGzRS8VM1l51vh6eGWTi1LlW16eBhBQ7
	 7PM9wiKQqgeSfCId/aFCNigSZ4Fm9VAfi0HZpEao+a3TcPbjNNMM1qS1JNrTlqvUY3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="s/mLLy0i";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F788606A331;
	Thu, 10 Dec 2026 15:44:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=s/mLLy0i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB9701F00A10;
	Thu, 10 Dec 2026 15:44:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917461;
	bh=rsvZeQpo8SX2i2Td53CT3Tb4gECoVXRQ6KOgfqKsw5I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=s/mLLy0iKQBXmMmgxiB8XmEKUQpZAygZmw+hm4VQ424wUEkI+kIi/tJjQH7Rp5J9d
	 Dmbp5frlteNcjT2O0NnSrz26pzWTBDJVnxeGjpPByC2+TCsa2XcdQsDjp2VXtTE1Zu
	 a7hpv5hD4se1ewzuhGFLmYL8owKd7AZnaG/H/EN8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Qingfang Deng <qingfang.deng@linux.dev>,
	Eric Dumazet <edumazet@kernel.org>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Neal Cardwell <ncardwell@google.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 239/443] tcp: initialize send sequence numbers before deferring TFO
Date: Thu, 10 Dec 2026 14:37:22 +0100
Message-ID: <20261210134026.484429850@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Qingfang Deng <qingfang.deng@linux.dev>

[ Upstream commit 57889a8f6d49fc153aa0017d13086ab736567f8a ]

TCP_FASTOPEN_CONNECT can return from connect() before tcp_connect_init()
when a cached cookie or cookieless Fast Open allows deferring the SYN.
At this point write_seq contains the initial sequence number, while
snd_una and snd_nxt have not been initialized to that sequence number.

Consequently, inet_diag and /proc/net/tcp{,6} report the initial
sequence number as the send queue length despite no SYN or payload being
queued.

Initialize snd_una and snd_nxt to write_seq before marking the
connection as deferred. Both sequence-based queue lengths then remain
zero until the first write starts the connection and runs
tcp_connect_init().

Fixes: 19f6d3f3c842 ("net/tcp-fastopen: Add new API support")
Signed-off-by: Qingfang Deng <qingfang.deng@linux.dev>
Reviewed-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Neal Cardwell <ncardwell@google.com>
Link: https://patch.msgid.link/20261102035943.9700-1-qingfang.deng@linux.dev
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
[ sashal: Replaced the inet_set_bit(DEFER_CONNECT, sk) context line with the older inet_sk(sk)->defer_connect = 1; so the two added WRITE_ONCE lines apply. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_fastopen.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/ipv4/tcp_fastopen.c b/net/ipv4/tcp_fastopen.c
index bb40b42f13d7b..f336553d4ab41 100644
--- a/net/ipv4/tcp_fastopen.c
+++ b/net/ipv4/tcp_fastopen.c
@@ -455,6 +455,8 @@ bool tcp_fastopen_defer_connect(struct sock *sk, int *err)
 
 	if (tp->fastopen_connect && !tp->fastopen_req) {
 		if (tcp_fastopen_cookie_check(sk, &mss, &cookie)) {
+			WRITE_ONCE(tp->snd_una, tp->write_seq);
+			WRITE_ONCE(tp->snd_nxt, tp->write_seq);
 			inet_sk(sk)->defer_connect = 1;
 			return true;
 		}
-- 
2.53.0



