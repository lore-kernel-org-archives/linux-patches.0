Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911099;
	b=TXRbwoND3ZsEzvFJ+15GJExaZ5RLD9c/DtqhWbHAYhVwakEYHakNvE0AuAWXg1Y9ofXo
	 GuyUBFgb7b0cPUIAu/eFW0uz1qM1xlIvs9qw97F8X+LOI061oNhyNkc0PfqnHlPnYf67f
	 okac4P57RbvsPhE6besQzVsLm2c7PjkeX8zqeg6PdcZeaVJp5W3QJGRrwd492g282PI7H
	 mxmyUGFOdGIDRVzFJrYG/WGCIS4LcU9fGOoQmHYHmg2vcJipWtaUqkJzlsXr/usJ32o6o
	 NAMTCbS2cj1xdKPOH72jqsLVOQ74MBdS05DxhQ4Xqpajma0OJsYmTQjCIV2K1G1XXQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911099;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4WnHrLYWDnVh/qyUylCz4SdCH2Zw0HaeGBEcHYAhF2w=;
	b=E+Vl/migSx0C8P4A/vs7yZwplZC78MolfjmNlfQu2Hl54zfS7YEeNzqfxTDdh3UjxlBv
	 VaYMaCJKesW6RDP5hIK8FjfxpRqZs/mlFFabDU/i+S1+BD+bE19gcclxhLUc0ZyuvVDFx
	 5N39IxUPvPlhP1A2if5IGzOc9c06jIt48SnM58K9HhinLrUNRcJe9lghQmm8Ebo/1vbSJ
	 c+rxCmQ5mK1if4McOHFcMctg9BeJ3W3eo87TD6oVnQFMysSaWubiYZhs4zRTFh7YCDffX
	 467mh4f2FKS+3xXhNGNA3ddz2HLBNeGEwJMbEEWWBnTrX5Vd8VUPrGagDi8pKPJF8EQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nYnxxozp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901CC606A31A;
	Thu, 10 Dec 2026 13:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nYnxxozp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E57911F0092B;
	Thu, 10 Dec 2026 13:58:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911099;
	bh=4WnHrLYWDnVh/qyUylCz4SdCH2Zw0HaeGBEcHYAhF2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nYnxxozpRB0VrsCBiJilzKp6WEIbjAn4Jn21hVUZ21aXtnyoOPrNPuwyiWbgsGnj4
	 r8MlmP4QpU5UEPQ0n5LNK3df1ts20AqZrnmwf1syysmF9HVItq/8/F1h8cmO+cdOob
	 45sV1BftCk1UjhJdZTl5oPPiV/CW6d/l8axACKls=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	Junyoung Jang <graypanda.inzag@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 347/509] tcp: do not BUG on an unreadable urgent byte
Date: Thu, 10 Dec 2026 14:38:14 +0100
Message-ID: <20261210134032.545667236@linuxfoundation.org>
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

From: Junyoung Jang <graypanda.inzag@gmail.com>

[ Upstream commit 7382c17cf306b95e4cdc118b6be1288855d87ede ]

tcp_urg() checks that the urgent byte offset is within skb->len and
then calls skb_copy_bits(). The byte can still lie in an unreadable
Device Memory fragment. In that case skb_copy_bits() returns -EFAULT
and tcp_urg() calls BUG().

Mark the byte as TCP_URG_READ when the copy fails. Leaving
TCP_URG_NOTYET pending lets a later segment retry the old urgent
pointer: the unsigned offset can wrap into that segment's TCP header
and return a header byte through MSG_OOB. Clearing urg_data instead
would drop the urgent-byte hole and make ordinary recvmsg() hit
-EFAULT on the unreadable byte. TCP_URG_READ prevents the retry and
lets the receive path skip the hole until copied_seq passes urg_seq.

A custom LLM agent developed by the authors found this issue.
The author manually reviewed the root cause and tested the reproducer
and fix. A test-only netfilter module put a loopback MSG_OOB byte
in an unreadable skb fragment. On a 7.4.0-rc2 KASAN kernel, the
original code hit BUG(). The return-only fix avoided the BUG but let
a later MSG_OOB read return a byte from the next TCP header. With
this fix, that read returned -EINVAL, and a normal MSG_OOB control
still returned its byte. A test-only KUnit case seeded TCP_URG_READ
on a synthetic NET_IOV_DMABUF skb and confirmed that a successful
MSG_SOCK_DEVMEM read clears it. Device Memory hardware was not tested.

Fixes: 65249feb6b3d ("net: add support for skbs with unreadable frags")
Co-developed-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Gwanhyun Lee <gwanhyunlee@gmail.com>
Signed-off-by: Junyoung Jang <graypanda.inzag@gmail.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261125124212.4145820-1-graypanda.inzag@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_input.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 3e80858d39032..7de019ed140b8 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -6337,8 +6337,10 @@ static void tcp_urg(struct sock *sk, struct sk_buff *skb, const struct tcphdr *t
 		/* Is the urgent pointer pointing into this packet? */
 		if (ptr < skb->len) {
 			u8 tmp;
-			if (skb_copy_bits(skb, ptr, &tmp, 1))
-				BUG();
+			if (skb_copy_bits(skb, ptr, &tmp, 1)) {
+				WRITE_ONCE(tp->urg_data, TCP_URG_READ);
+				return;
+			}
 			WRITE_ONCE(tp->urg_data, TCP_URG_VALID | tmp);
 			if (!sock_flag(sk, SOCK_DEAD))
 				READ_ONCE(sk->sk_data_ready)(sk);
-- 
2.53.0



