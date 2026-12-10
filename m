Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917442;
	b=uNx2ibTeUy4y2gMDVoSEyf/qbF4V0GJcgEXu8/gb4Fy2Yfw2+YyJN8DbZ724v71UZzca
	 HmrWhiG+kMnJmi/UCOOyMGTM+xB+ysRyxPqOXMVfEWcPHESEMFlvPX+tkS5dpq5XZw2v7
	 ovsFdwF5JoFl4yd8ucPAAeL73tmcc23IhU0HK4tHn2Xw8W/TlsFOTUXDubhPWOHLtlNwU
	 de122Wklpa+SnlU/omlqsfb8BoxH1zQW+nNImYJjuymaomRpvcOVwXgHkDnOp6TYBrwOo
	 tRL5Fbmud+tDKhavMkxivRmREoODqhYtqXpL8OsQQa0RJnx7pI44gnogMeJoF/GFnlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917442;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Yx+lI0JiHJh8k3xs1FgYweH6h8s1BQazZAo3ojyA0CI=;
	b=rX8Z/0x+gwpDDzpA/CMdtX8cgwCecFiLKOUeZ5i/Sllw3Os55sOBgxVAdU/51xz3Bk7C
	 d9BgeM1kOYsA2ZNjnn6ST5WshsV6fEvEiT8gekiOgUx69ToHroXxnsszd/9o4HbQnymXZ
	 aBtxOgSI2EN5CyMoDdRX6wCt4MduOLxIBxTGrdbXwbVDYKFKv1D00Gip7Xaf9NcGcsy4z
	 ol6OpdvCj6k5sDp0s2DaGiDrK2u2yu7Msc5zc2f7YDiu0C9yIb4MFr0VqUzgRHoO6SC7K
	 FVUgtSw7dhp7Ifv+TEfRuMQfdDIqaHsuWQhHAi+eg5ZwOmSwcCjqjGpUJBNdR8Ykp/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PJII5SxS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A2C606A31A;
	Thu, 10 Dec 2026 15:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PJII5SxS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 544AD1F0092B;
	Thu, 10 Dec 2026 15:44:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917441;
	bh=Yx+lI0JiHJh8k3xs1FgYweH6h8s1BQazZAo3ojyA0CI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PJII5SxS3h+MAZBfzy51KjFRrJc1duUWlRyiWAfBMdP+MfiIqNHdlwHsLjNv2F2OC
	 A9TzvseJy9IYay0NEw0BjDzruhqSGcnqCR+3ewgTymGqZrY90SR74b13l5b/HVU7fa
	 /iD09Ac790XoXZ3pzbVUEb/0tP2L1msFOZBd75Lk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geliang Tang <tanggeliang@kylinos.cn>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 191/443] tcp: add tcp_sock_set_maxseg
Date: Thu, 10 Dec 2026 14:36:34 +0100
Message-ID: <20261210134025.194192280@linuxfoundation.org>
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
index 32339438834c0..6137f0455e3fc 100644
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -565,5 +565,6 @@ void tcp_sock_set_nodelay(struct sock *sk);
 void tcp_sock_set_quickack(struct sock *sk, int val);
 int tcp_sock_set_syncnt(struct sock *sk, int val);
 int tcp_sock_set_user_timeout(struct sock *sk, int val);
+int tcp_sock_set_maxseg(struct sock *sk, int val);
 
 #endif	/* _LINUX_TCP_H */
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index 269567cf59b89..134688b1f0b89 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -3562,6 +3562,19 @@ int tcp_set_window_clamp(struct sock *sk, int val)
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
@@ -3655,15 +3668,7 @@ int do_tcp_setsockopt(struct sock *sk, int level, int optname,
 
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



