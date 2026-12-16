Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436942;
	b=hz55PGoVuqLT34DKjHkUMquer2GqB/X5zibGArooLDsVvTU1WEBM7Udzr1yQwaDrkRV6
	 aaOC4Uc4GJZw+2kv5CfY0wbUwygA7btzXpLThUl8fYB0Oyjoj1wHorqF6nkpjPEH9QsiX
	 3kyz739AGoopZDG6N7LSELBRUs2bdYY+UX4MVnWafr+BYe6kjKpQQzuoQWPj3JaRmzJHr
	 hGU+FLXFv1Tq3XTYKhkWQcGqwKXJQ6BVZtrvyBP7ri4ciagHU6Cb/VC9JiPcM0Hfr5S36
	 aP5bdN/palJoTEz3a6pkEpmfzlJNUSmSy/ks79tAzSOsVi3+LP8uYjKjd9NORq+xIVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436942;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wyHN9SL02PAdeLjXH4tMq0Tw0QwEdWiZcpYUkX3AJSI=;
	b=WGxhYp9o0yHdpM5Zi3Z/BL1IO26VhjAM+HCSa+cr75JbpGJk1cPqyGbpxsp0yTai3mfo
	 SrKiYwzQLiEugl+kTf5y/fuoBUhTk5bOl7tNkc2GFywUSxy1NiyV7nQedhO0ddgQSvCdP
	 jxvkMBkmrK1Zo/x+rLyATDvedAh/vm81AWMV09aFNmQx9tYKiJcOjm6KAuDzaW+0ANrgt
	 cI1rZjct+ta47RhlqlQlMmLEr7iB9qQskRvmbK0T2BhlUyFYNKosbiOPg+TM+xJqqJbVB
	 0yPjMqk7L+QpsSEFDXV24WYJq+JeJ6KfVuzJ8rxHOUncHH3RUqxN2Q/+pbiD5uhII7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=af16XVI3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6709D606A31D;
	Wed, 16 Dec 2026 16:02:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=af16XVI3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BABA91F00936;
	Wed, 16 Dec 2026 16:02:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436942;
	bh=wyHN9SL02PAdeLjXH4tMq0Tw0QwEdWiZcpYUkX3AJSI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=af16XVI3JPi7LizSdflGO/5Z57ty+g3s7nlOM0DhOh5ZxYXVjH9T3kRN1FNY9qm+D
	 jHohkzjxCyCoVbiEe1VCk65RJLYnl+M08fh+pt4ERV4I8frbnd7r/89Cj0aarYAfZp
	 WUN8i7LM9vcT7DlljdrHGHPvbo01gdSOQQfO6Isg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 114/986] tcp: Correct wscale mismatch in tcp_acceptable_seq().
Date: Wed, 16 Dec 2026 15:39:33 +0100
Message-ID: <20261216145332.347280989@linuxfoundation.org>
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
index b39ab081e3a66..956ab109d5b16 100644
--- a/net/ipv4/tcp_output.c
+++ b/net/ipv4/tcp_output.c
@@ -102,7 +102,7 @@ static inline __u32 tcp_acceptable_seq(const struct sock *sk)
 
 	if (!before(tcp_wnd_end(tp), tp->snd_nxt) ||
 	    (tp->rx_opt.wscale_ok &&
-	     ((tp->snd_nxt - tcp_wnd_end(tp)) < (1 << tp->rx_opt.rcv_wscale))))
+	     ((tp->snd_nxt - tcp_wnd_end(tp)) < (1 << tp->rx_opt.snd_wscale))))
 		return tp->snd_nxt;
 	else
 		return tcp_wnd_end(tp);
-- 
2.53.0



