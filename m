Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433429;
	b=ObH5PtOT2ebT060q9+VkLLebTj8vJXRzdOz4vAIK8pZmwDloGPhvHnYe4J1c5Vw5seX0
	 qkspykKYXyRuluLtYcn41I2qp1h1wrmGNiQNe0K+VfobBt5y3LaOEu8vgbyJMBCqvF53G
	 Y6F3GO4nb/GLOCgR4oe5DtajnzPzm/bilr/owyHBpeDtPfC20zqoenUjBvc5S8ciYfvBJ
	 94GZdNPyBPAIvd4D5xzK0mt4l3QfNRqZDjJUVYhmRJ85wDVhd6gnWG4FGMknA1G/HOnrG
	 R0982fi+OtQIAqVjKFRcg1IeiOZKix50aeetkOoaQ0qM7b+7ein1qaQYOv6nLIxYRQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433429;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/LwskN9t3jVvRO/qWMwTSylTbAW8OD2VJJXY0yVMt4A=;
	b=2k6SPl6InNDG7KbdewVqlpSPhUV6clpUlwZG8d5Z31LqfrYGSK+BT5dZHdDbHXGBjrmT
	 7jBlceJYh43hnqsK8eIyBNG/rZrLacVwi0d/XWZiHFJR2wBZPWSiejViuJqaV7a20di6m
	 9N0Je70aAi1WqePdu86DeQ1uHh5a1uXDip3sMOqls35gXCm/GOQhjyz5PUcaCXRLzmNR5
	 UUV1CjuTPK0KJ3rVC0Zd11/4StaKpp0Xcrt5Qw6Hq83e2fDvLxXxUhABSFga6Z7FjIk9I
	 mno1/rkkvFtspcLhrfLot448c5/9UTc15eIc9NMAA7/o/OMRs11rKbldtW7Os3mXmXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CXOdERxU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A18606A31D;
	Wed, 16 Dec 2026 15:03:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CXOdERxU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 957121F01562;
	Wed, 16 Dec 2026 15:03:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433429;
	bh=/LwskN9t3jVvRO/qWMwTSylTbAW8OD2VJJXY0yVMt4A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CXOdERxUsS1NKX7VIHPu0QmkE5N77HQCx68oMUbjcbmR19LsJXtMspp/HDIUBLY+M
	 Ep6VS0lJeIFTiv2gGsc5bntoAiAZLvbujs/X1iE9thxEvbh7eLYBa14sJhKLS00JZC
	 03jC2tWyu/nDgE/abaP/aegTZcwp0mBEt3ILqQfM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haishuang Yan <yanhaishuang@cmss.chinamobile.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0163/1124] fou: unclone skb before changing the outer header on receive
Date: Wed, 16 Dec 2026 15:38:24 +0100
Message-ID: <20261216145346.652250828@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>

[ Upstream commit 89ca1693647dd3118c4185a02044ec913a3e890b ]

fou_recv_pull() and gue_udp_recv() shrink the outer IPv4 tot_len or IPv6
payload_len in place. If the skb is a clone (e.g. AF_PACKET or tc mirred
holds a copy), that copy sees a wrong outer length.

Call skb_unclone() first, as xfrm{4,6}_udp_encap_rcv() do, and reload
guehdr afterwards in gue_udp_recv().

Found by code review. Tested in a KVM guest with FOU and GUE over IPv4
and IPv6 while an AF_PACKET socket holds the received frames: the outer
length it reads is no longer modified.

Fixes: 23461551c006 ("fou: Support for foo-over-udp RX path")
Fixes: 37dd0247797b ("gue: Receive side for Generic UDP Encapsulation")
Signed-off-by: Haishuang Yan <yanhaishuang@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261203100311.50445-1-yanhaishuang@cmss.chinamobile.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/fou_core.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/net/ipv4/fou_core.c b/net/ipv4/fou_core.c
index bff4dc488def7..19d8714aac3bb 100644
--- a/net/ipv4/fou_core.c
+++ b/net/ipv4/fou_core.c
@@ -55,6 +55,9 @@ static inline struct fou *fou_from_sock(struct sock *sk)
 
 static int fou_recv_pull(struct sk_buff *skb, struct fou *fou, size_t len)
 {
+	if (skb_unclone(skb, GFP_ATOMIC))
+		return -ENOMEM;
+
 	/* Remove 'len' bytes from the packet (UDP header and
 	 * FOU header if present).
 	 */
@@ -177,6 +180,12 @@ static int gue_udp_recv(struct sock *sk, struct sk_buff *skb)
 	if (validate_gue_flags(guehdr, optlen))
 		goto drop;
 
+	if (skb_unclone(skb, GFP_ATOMIC))
+		goto drop;
+
+	/* guehdr may change after unclone */
+	guehdr = (struct guehdr *)&udp_hdr(skb)[1];
+
 	hdrlen = sizeof(struct guehdr) + optlen;
 
 	if (fou->family == AF_INET)
-- 
2.53.0



