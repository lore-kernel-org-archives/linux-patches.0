Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440355;
	b=Yv8klAoDm42+N4zjqpFZUFOD1HcojTmfV9qpsJguXutxqMlTJn7TMCIAIwAXi4BbL8Nt
	 IJHaKPBxuIj0yRCWc7Lr6zlZbyc48xrbAOx5F3qvqaPFEllKBrmcA5Z7gCbLc5Yabi6ab
	 NSG9Zlofxl1bG0n6tu0dg5k9xv4jIERbFjnWOPFOy324fqzEMJbQB0QY2TDSaUWd4BfKr
	 uQEvQNjanx7shjUFFkb4r7lzvQGBiwjMsV8dWIgsR4xq4UvaFQNCj85QjH7TOLT2TA51J
	 9dNRI9WDhqo+fQCMW8JvK5rl/H7+KNZhR2+gG6XSqLfNDZh/xYXztUp5jvnC8LoFGyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JPL7V+ItRcTKMVY9CrdHFp6/59/WGO4lUPi2PxQphrE=;
	b=tITv5pNeB8vOYo1E5Iv42snwY2W32b8VM0ax1DON5Iu0z6pkmDddnooNAX32/Xk0dnYS
	 mEz1mhq0obrUNMmuOgdwsDDy41yzuRW+PJpHk7T+8pmqmnXWniudHB5NCS72XRr+7/Wbu
	 ghyFBRplqB3wy36O/A9wU3uR/VGT7vG0ebcQbIbQpV8jYso8k5tU/ldqimOzpyZstASac
	 +BWH/z6t08QYnXBa8wi7w+Ec9jgfmIMpPiBSj2aZnXku9qofIjZiHdwSYJTNkG8f7YRn3
	 tqZL0xjgyVVIQ4RsrjW5rwM01k2C+bNUzm9CKkrB7FJYkztgGTN/Jpf7Zzhm2JQHooA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R1rwXpJz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7732E606A322;
	Wed, 16 Dec 2026 16:59:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=R1rwXpJz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C983A1F00936;
	Wed, 16 Dec 2026 16:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440355;
	bh=JPL7V+ItRcTKMVY9CrdHFp6/59/WGO4lUPi2PxQphrE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=R1rwXpJzcnwIYEOG3S3bZQ5J5jUAfAw1SkMSTsJaw4ddH9k+RyQbjOzmDmmq/G7yK
	 vv744rBhMRJ6Ptmn4pilWb4T1pelAYT5Uu12ZuwOTJCUEF1V+Ik2wDt0vYd/hJfErJ
	 3IaEhMMFK+3P4YEKqx0R9DbYJjvCWespGT2mJVJI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+ce13c07d96d04716eaa2@syzkaller.appspotmail.com,
	Alice Mikityanska <alice@isovalent.com>,
	Willem de Bruijn <willemb@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 039/747] net: ipv4: Fix UDP length overflow with PMTU discover and big MTU
Date: Wed, 16 Dec 2026 15:41:49 +0100
Message-ID: <20261216145306.614232800@linuxfoundation.org>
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

From: Alice Mikityanska <alice@isovalent.com>

commit b83641e0ab8b20eefcc4cdc5a059f897375291a2 upstream.

This commit bounds cork->base.fragsize to IP_MAX_MTU to avoid a
possible overflow of UDP length that triggers a WARN in
udp_set_len_short when setsockopt IP_MTU_DISCOVER is set to
IP_PMTUDISC_PROBE, and a large packet is sent over a netdev with an
unusually large MTU.

Steps to reproduce:

1. Set device MTU bigger than IP_MAX_MTU + 20. cork->base.fragsize will
   be set to that MTU in ip_setup_cork.
2. Set IP_MTU_DISCOVER to IP_PMTUDISC_PROBE. It lets maxnonfragsize be
   set to device MTU (cork->fragsize) in __ip_append_data, rather than
   to IP_MAX_MTU.
3. Send 65528 bytes of payload (+8 bytes of UDP header, +20 bytes of
   IPv4 header). Device MTU allows it (it's only one byte bigger than
   IP_MAX_MTU + IPv4 header, and the device MTU is bigger than that).
4. The UDP length in the built packet is 65536, which overflows the
   16-bit length field and triggers the WARN in udp_set_len_short.

Note: IP_PMTUDISC_DO with IPv4 is safe, because ip_dst_mtu_maybe_forward
always clamps at IP_MAX_MTU, unlike ip6_dst_mtu_maybe_forward.

The Fixes tag points at the first commit where I could reproduce the
overflow with IPv4 and IP_PMTUDISC_PROBE.

Fixes: daba287b299e ("ipv4: fix DO and PROBE pmtu mode regarding local fragmentation with UFO/CORK")
Reported-by: syzbot+ce13c07d96d04716eaa2@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/netdev/6a6a966c.86abc875.e5c3d.0054.GAE@google.com/
Signed-off-by: Alice Mikityanska <alice@isovalent.com>
Reviewed-by: Willem de Bruijn <willemb@google.com>
Link: https://patch.msgid.link/20260901195714.673548-2-alice.kernel@fastmail.im
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/ip_output.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/net/ipv4/ip_output.c b/net/ipv4/ip_output.c
index bae2133f38aa9..ae3d176a3f8af 100644
--- a/net/ipv4/ip_output.c
+++ b/net/ipv4/ip_output.c
@@ -1310,6 +1310,7 @@ static int ip_setup_cork(struct sock *sk, struct inet_cork *cork,
 
 	cork->fragsize = ip_sk_use_pmtu(sk) ?
 			 dst4_mtu(&rt->dst) : READ_ONCE(rt->dst.dev->mtu);
+	cork->fragsize = min(cork->fragsize, IP_MAX_MTU);
 
 	if (!inetdev_valid_mtu(cork->fragsize))
 		return -ENETUNREACH;
-- 
2.53.0



