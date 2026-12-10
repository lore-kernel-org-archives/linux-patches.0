Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916125;
	b=uQ+ozhIA7iexO0tM/2pSQoIqsrYMGzzgyLCQYM19QS8+ZSQ/s3qvPcRkzD+TggiPvflG
	 aKIp6wGKIT9tQHyDk4Voij5ZN0gg1NNsUEaAJGIDd6Yo/Vu4JlRrXSJdEjNcXG8fgfpyi
	 ppcaZKK76MaMS1Qlc4eLW1TG3xJ+3AWmqpHoIzgXqe3240YRiPOIygasXKarvauU3ZRkh
	 xnd15fFfcwEA5vy86pYDuGHj81AXJ8euzYjy1RatIWQUlCyhi+BjoQL3mIj7hpf1UKpuS
	 tyooRqe2aMhszY5ZlpRjZEnO/gGmMYRuHF3umh7n+0PTy8PCw0aD+UuVVmyYFkKV5nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916125;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dy6EeScHOsemPS1OAvUpN2QlZXG3Uaml4CK4cVBHF8I=;
	b=oQl1A+gAu5enuMF/Z1bP99RYKF/jU7jhEZUGQ//psDkeXHkH3OqFLurcxdJZJaN95xfs
	 t7OE8cNPDl7xdDRpOokVbOI0QsZyeHHUTmx4yqklwHZxD0H/fHEQ7UEn8ldCC3/lr9M9A
	 B/Pn2s++tsakxCza7fZ/MCv/U9RcJJ7NPnfWTWwGhzb3Hf6EA1VYuLNTM8ajDVaJxcX9I
	 Yo72Og3/hOIo5DHI5U7I1MRZwm5x3kCXwsLgnUFhrxX8Ljk/w8xz/0FBipZq7TvrIzv9g
	 Y6SYe+tI1S172iWOh2rRLMVdA6F9Hel5UTIdmycr+DOoltI0xVFf9rb1faklbBTZR7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rz5UNc2X;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2632B606A31A;
	Thu, 10 Dec 2026 15:22:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rz5UNc2X
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E951F00A13;
	Thu, 10 Dec 2026 15:22:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916125;
	bh=Dy6EeScHOsemPS1OAvUpN2QlZXG3Uaml4CK4cVBHF8I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rz5UNc2X2sM7j+QDQOw2jjEm2yIgI1X0xXIev5ZosKTpmK0DroGnFbID4Lzpv2raJ
	 kL4ac0HF2crNbUjfaj5/SbGhsualkYsTmyR9XIMnVssjkfn9aXe/F0s62KQTD0a/mL
	 B8ntU4PFACQQSLz/PkHZakHLl8V3mNQORgppYIqo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geliang Tang <tanggeliang@kylinos.cn>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 230/502] tcp: add tcp_sock_set_maxseg
Date: Thu, 10 Dec 2026 14:36:18 +0100
Message-ID: <20261210134029.314372994@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Geliang Tang <tanggeliang@kylinos.cn>

[ Upstream commit 51a62199a8aaac0d1645b1dd8e670a6f35aead81 ]

Add a helper tcp_sock_set_maxseg() to directly set the TCP_MAXSEG
sockopt from kernel space.

This new helper will be used in the following patch from MPTCP.

Signed-off-by: Geliang Tang <tanggeliang@kylinos.cn>
Acked-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Signed-off-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20250719-net-next-mptcp-tcp_maxseg-v2-2-8c910fbc5307@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: a4a304f126da ("bpf: Use the checked TCP header length in the syncookie helpers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/linux/tcp.h |  1 +
 net/ipv4/tcp.c      | 23 ++++++++++++++---------
 2 files changed, 15 insertions(+), 9 deletions(-)

diff --git a/include/linux/tcp.h b/include/linux/tcp.h
index 5e3bcd040e120..6900a55193779 100644
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -583,5 +583,6 @@ void tcp_sock_set_nodelay(struct sock *sk);
 void tcp_sock_set_quickack(struct sock *sk, int val);
 int tcp_sock_set_syncnt(struct sock *sk, int val);
 int tcp_sock_set_user_timeout(struct sock *sk, int val);
+int tcp_sock_set_maxseg(struct sock *sk, int val);
 
 #endif	/* _LINUX_TCP_H */
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 0cea585d97d0e..c7f09c8fdf612 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -3443,6 +3443,19 @@ int tcp_set_window_clamp(struct sock *sk, int val)
 	return 0;
 }
 
+int tcp_sock_set_maxseg(struct sock *sk, int val)
+{
+	/* Values greater than interface MTU won't take effect. However
+	 * at the point when this call is done we typically don't yet
+	 * know which interface is going to be used
+	 */
+	if (val && (val < TCP_MIN_MSS || val > MAX_TCP_WINDOW))
+		return -EINVAL;
+
+	tcp_sk(sk)->rx_opt.user_mss = val;
+	return 0;
+}
+
 /*
  *	Socket option code for TCP.
  */
@@ -3554,15 +3567,7 @@ int do_tcp_setsockopt(struct sock *sk, int level, int optname,
 
 	switch (optname) {
 	case TCP_MAXSEG:
-		/* Values greater than interface MTU won't take effect. However
-		 * at the point when this call is done we typically don't yet
-		 * know which interface is going to be used
-		 */
-		if (val && (val < TCP_MIN_MSS || val > MAX_TCP_WINDOW)) {
-			err = -EINVAL;
-			break;
-		}
-		tp->rx_opt.user_mss = val;
+		err = tcp_sock_set_maxseg(sk, val);
 		break;
 
 	case TCP_NODELAY:
-- 
2.53.0



