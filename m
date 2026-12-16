Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442649;
	b=FoJ+IesNyNNGY02+x3u+WJ4kihrlaobFancTZNcbgeWbLUy4z82Ryh/L2m6AazuoVDlh
	 RUJcrFrX2CvsrbqOOoQhgkd2O1UN7LioEkOdQNWrBhDVpSng3GxePh1e8lDEk/cwVhliU
	 5nuKPF3lLV6a6ZyHohLkW6vKtYOu9Aq8OWLZB7ofEBOdfuEH0XbOW5nzTGUo2yBbSUsoj
	 xZR34Lg9mSxwgMHwMxXVxb01H+CxV4SKqmIlOPZOHncAw40/tPoW0fPNNUnThW2l+8LyR
	 Vw3WrBDidrZqipbTjl987TGev8tgiqpCqVNnV2gzas4ldWcc1NCd4FjJ1zCeFvBSnpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZcOP3eFEs7485SgT1ZJoEDZsA4/lUL3iAmeZhr1I7ak=;
	b=v4bhuRSyK2p7pI3VjfLXlv4ljk14/KjFXHgChkCYbdVznqILUVSQ0rhi/+9KDF1RUqds
	 D8RXU0oPodHElgwHVOn4MleBaeY5yLV+9b/isrOVBk/zHeRbOBX3+q4djdhHAUt7S72fC
	 14+qFbIBUppHy9BJwGyKcNWmUp0Kn7cL/58jn5hp2x+lxvCLylRT4BXjGGd/nN/bdBD/1
	 CC6n+hKAOQa0GJaglxs6/iNTmMzs98rXhQcNNaJOJa8ZzbPPpFqBnS1mOF4d48y5SM6Hv
	 NooTqhHYXMHiKcTqfPWqedvznE6dnIpmEdD51108zNkr7+LKTh6eStqC3l6rKauHmrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=guwwcadU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01B38606A322;
	Wed, 16 Dec 2026 17:37:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=guwwcadU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51FFE1F0156B;
	Wed, 16 Dec 2026 17:37:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442648;
	bh=ZcOP3eFEs7485SgT1ZJoEDZsA4/lUL3iAmeZhr1I7ak=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=guwwcadU89PikzC1VJfqZQC4Y79DSwyGLCPqlY4yBfV4S3+7PjLaNEC1LNQMyCkNa
	 pF29yyTILwWONb9nDjY+uXycpqfeVnC6gsO3ewiEadBQn8Sb9pm4zHr4F0emBNx4P1
	 7CQ1im+M+l/YE3VPY2wwVYorXkKkL8k1OCZKUYjw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 110/631] tcp: Correct wscale mismatch in tcp_acceptable_seq().
Date: Wed, 16 Dec 2026 15:44:46 +0100
Message-ID: <20261216145256.999745653@linuxfoundation.org>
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
index 097deef185e58..a2065c4485ac4 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -98,7 +98,7 @@ static inline __u32 tcp_acceptable_seq(const struct sock *sk)
 
 	if (!before(tcp_wnd_end(tp), tp->snd_nxt) ||
 	    (tp->rx_opt.wscale_ok &&
-	     ((tp->snd_nxt - tcp_wnd_end(tp)) < (1 << tp->rx_opt.rcv_wscale))))
+	     ((tp->snd_nxt - tcp_wnd_end(tp)) < (1 << tp->rx_opt.snd_wscale))))
 		return tp->snd_nxt;
 	else
 		return tcp_wnd_end(tp);
-- 
2.53.0



