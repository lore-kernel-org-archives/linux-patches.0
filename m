Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912404;
	b=HD1hJzi/6Cu1hgFgspFPix/rv4UmXNdo3ulzcvo9rOY2vYGU9RKRJtOHIt9+IF+voMHB
	 dxHHGStldg8V+TwedjYxNs0tPDghjX2YpN8k4Dc5TR0lUCAJGZ2GMKMtsvh+ffPe8Ko90
	 64959hXu5BlNP2g6yT+9d3yF1kpE+crI9fmT5cOcnWR/++TxBUS5lVUdHvcUf8LENZQXK
	 uTZCUjAkuCwDgo8dA+oPO1Vr/hchO2YSdPP9KYqjFXoYxQ3d1OwhZk9Enb29IsVtdVybj
	 CBHMJmYv9kg+2smRK5zo+8YZTHdIDYDOaEk2tOEzxWHGtmgQF1MKYGTMmirKaHgNqTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912404;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qlqjfLPlylFZuDYKM6Ad7AgTAWuxOTgMA1sEQs1TR0Q=;
	b=Qx/a0tFu6HPvx6u6QwpxRViYCxUKWdBJWo13i28Z6Gp8wOAIdZRY9yjuiImSOcWKZUys
	 l/cX0395hEhxA+FXerXGfc7QLqkFVZ0o7Kba4Wa7NhC5R+TiwqclXdgEQ4MhyOhHjp1R7
	 xNvRLj4UFTDRwP15s3bnzBgxmzHf5RDM8y3LeGRDLKfmPGyHuEe/qrZ6tQ/CosQJpMSQA
	 0+m47to/BgBFm+Y9T0sXyVeNZTYx50n3ARbTEVXFSMUSOe9VmFrqREmF7lwbRJ95ODScy
	 XmMLB1TH0+5xe2N3VyCkpWA14D8p4h9pDZP+pgAqTM6KjTgaHpRIKn6yiUv2ipDMqvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="KY/e7R9F";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 896F2606A31D;
	Thu, 10 Dec 2026 14:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KY/e7R9F
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D440E1F0092B;
	Thu, 10 Dec 2026 14:20:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912404;
	bh=qlqjfLPlylFZuDYKM6Ad7AgTAWuxOTgMA1sEQs1TR0Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KY/e7R9FJiASyNGO+QA6Q0NXq9F36D3QxEZnA+70fhbPDV5+2owfhQNcqy4PcTO7E
	 VTmU59+UuK/DNOOvFP1VBYSlVvchObV0BuoIgx4Zm4SJc3GeG5ZV4WynrfvNTChQqw
	 mU6swI43NiH+18v7wzvDeGOBSKLPTR3JDYObvVww=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Gwanhyun Lee <gwanhyunlee@gmail.com>,
	Junyoung Jang <graypanda.inzag@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 301/588] tcp: do not BUG on an unreadable urgent byte
Date: Thu, 10 Dec 2026 14:36:13 +0100
Message-ID: <20261210134039.776549452@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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
index bfea9e42a1be1..6f54305b9b853 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -6150,8 +6150,10 @@ static void tcp_urg(struct sock *sk, struct sk_buff *skb, const struct tcphdr *t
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



