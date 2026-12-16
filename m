Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440755;
	b=f9seorf7MwA+3Bdpylb7+gN5uNpoK6LD1slzE+cxxDiT0Nw45Gp4/KkWSUJp+ti12S3c
	 RBrHMr+yOCbG6xrK4wTTAOZ+tzcskpfDdvGPXXRoR5W6mJMjIkaBppeYMAVcJ5mCZjWhi
	 WZ6SJ4iJRk+qsKC56ESFQpmuTLdxeTEj6IY6HpNfR5gsSLyBcWQmxGV6OAGRO/Jcq/t/x
	 L/BzrgMUyAP54JasKVmwWEOBo49Teq6ycQ5O4ASJwIVeV3VvT4O5Ja/lFfWG9fa18ofct
	 VyoMoJN7AH511ORjt7MgYeSNRSR8xkQ75y27M7CR5WQIYZq3B8OMcAQZhsWoS+kEQHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440755;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=urzlhSs8oxVrQ3Xrr/CMNK99hqQQRrbWWN/ZS+OOnOU=;
	b=yu7wzhE3NP3y7dU2hc98mjqV96eHrrEumrbc8THYHM799yAh6Lsbvp4YrLTnajAR5C3f
	 Kj1mZP0iIWo4m/5buAqOTpkLjFrUsrgb4EQC1fesULzoiNtR4lAFOjuw8r+FptJjQA/9y
	 9XAwKV1RLll4CmXd8RDrkF3ym4chZQFSEFOsVB3QI23wUvoFi+MRek2/jKkttctBsuaNp
	 wAE3Op9nIJ4HMCi1jkaY+3amNRowCvsis675mem/w5J9pN9DRB/ywhyNotUMI2KQCxooW
	 r8P8K+oiqYudalBH/p8x5IOqJRt1xr2F2c8CnG78FYjCoL3Nt1uJrATmQa/LEbUvyBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WC2sQxFY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CC12606A680;
	Wed, 16 Dec 2026 17:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WC2sQxFY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CAB941F01562;
	Wed, 16 Dec 2026 17:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440755;
	bh=urzlhSs8oxVrQ3Xrr/CMNK99hqQQRrbWWN/ZS+OOnOU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WC2sQxFYhCv4rwibo6+1qH5wFOFXsL5eUHHGxaESkp6KC4yOKDFMXRFWgfVPsJWEn
	 oh40LfQFzuhM+YLFEny4xHYOsl3sUqVAshybatNwuZy6+O8FjaNPMcA6ViuC+KUksB
	 JRUhDttZSgw0EJ9FbAMvXE1oFRmyGDlgxLc5Ok4s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 143/747] tcp: Correct wscale mismatch in tcp_acceptable_seq().
Date: Wed, 16 Dec 2026 15:43:33 +0100
Message-ID: <20261216145309.518722820@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 16b0459c5be9f7fc9343af374e2674273e23eefe ]

tcp_acceptable_seq() returns SEQ for ACK or RST.

Before the cited commit, when tcp_wnd_end() is smaller than
tp->snd_nxt, it thinks the window size is shrunk and returned
tcp_wnd_end() instead of tp->snd_nxt.

However, with Window Scaling, the peer's buffer size could look
smaller than actual, e.g. with wscale=7, 1000 bytes is advertised
as 896 bytes ((1000 >> 7) << 7).

So, the cited commit started to return tp->snd_nxt when
tp->snd_nxt - tcp_wnd_end(tp) is smaller than 1 scaled value.

But it used tp->rx_opt.rcv_wscale, which is the host's wscale
instead of the peer's wscale, tp->rx_opt.snd_wscale.

This results in ACK/RST with left-shifted SEQ if the peer's
wscale is larger, or out-of-bound SEQ if the peer's wscale
is smaller, triggering challenge ACK.

Let's use the peer's wscale.

This can be reproduced with the following script.

  --strict_segments
    0 socket(..., SOCK_STREAM, IPPROTO_TCP) = 3
   +0 setsockopt(3, SOL_SOCKET, SO_REUSEADDR, [1], 4) = 0
   +0 setsockopt(3, SOL_TCP, 10, [65535], 4) = 0 // TCP_WINDOW_CLAMP
   +0 bind(3, ..., ...) = 0
   +0 listen(3, 1) = 0
  +.1 < S  0:0(0) win 32768 <mss 1000,nop,wscale 7>
   +0 > S. 0:0(0) ack 1 <mss 1440,nop,wscale 0>
   +0 < .  1:1(0) ack 1 win 100
  +.1 accept(3, ..., ...) = 4
  +.1 write(4, ..., 1000) = 1000
   +0 > P. 1:1001(1000) ack 1
  +.1 write(4, ..., 1000) = 1000
   +0 > P. 1001:2001(1000) ack 1
  +.1 < P. 1:2(1) ack 1001 win 7
   +0 > . 1897:1897(0) ack 2

Without the patch, the last ACK is sent with SEQ being 1897,
which should be 2001.

Fixes: a4ecb15a2432 ("tcp: accommodate sequence number to a peer's shrunk receive window caused by precision loss in window scaling")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261203031139.1898493-1-kuniyu@google.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_output.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_output.c b/net/ipv4/tcp_output.c
index 600b1c6551740..96a53c7112f49 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -100,7 +100,7 @@ static inline __u32 tcp_acceptable_seq(const struct sock *sk)
 
 	if (!before(tcp_wnd_end(tp), tp->snd_nxt) ||
 	    (tp->rx_opt.wscale_ok &&
-	     ((tp->snd_nxt - tcp_wnd_end(tp)) < (1 << tp->rx_opt.rcv_wscale))))
+	     ((tp->snd_nxt - tcp_wnd_end(tp)) < (1 << tp->rx_opt.snd_wscale))))
 		return tp->snd_nxt;
 	else
 		return tcp_wnd_end(tp);
-- 
2.53.0



