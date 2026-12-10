Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914524;
	b=p1NLEP66y4DEeizLYSS2WzLK3Dkp5ehBicb7R4g4TAvp640V86fgK0H3l1UoBzRpPLoy
	 3dR3Z+J0UFlNZ9m2XbfCmF/qEkXMaaiY5kHffwtdSAd+WoTLS/MkEhFXvR/A/h5I+XahC
	 BIjJS/xeNNjUvkaHySqgABDoxcvhLMhxxObnQ99jwYbf+Jt3zPxmmN4fDNfd3BqKCqgzu
	 Re1uSrDGDCahrLmO4R3fTkHFaQPQ5kc1T0fAgW/BsLWb2YZq4c2U2Y8GUnTMaVaPSBbCe
	 YcdQv98IP0kPKyoEqknAtqKRQwAaR21zV7n4oAf0fRJrRWE1224rYyxrUrwUTOYAvzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914524;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y+hj06EriJcqrURc/UY+fy2sDeZJXhK2iGQcRM7xVl0=;
	b=VYSvAjPiCWeAs7VXIVOBdPYRANYpQoNzrJkcYHFSsC8v5yVGSPh9/rKvqQEEMdMqmzt3
	 I2m2H+542rQQ+sY42gapdUAQmtE/Se1zPgNbwwA7P1BDLS0HblFZYAuwZ59bGAa1M/k8y
	 hrs4BJqwHOgvcOTCscSQ2Io3BI9HglGTb6MHdvafQ72aXQNNDUXjwmJ6mbPAqfRP9zkrd
	 X4SQlqWhFNU9jcTw5fJqVUPQwF7clP2ux5hHWaOf4bZS1XSP5vH+0D03JCQfhowRrhiub
	 IUcxd1JfCkAZ/pUlXgOBCh83wBikssVqo3LGgGarTXWZX6eV2Kt88Wx1lUKvFWxaDCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CMZL4hBR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CAEB606A334;
	Thu, 10 Dec 2026 14:55:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CMZL4hBR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C07A11F0092B;
	Thu, 10 Dec 2026 14:55:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914524;
	bh=y+hj06EriJcqrURc/UY+fy2sDeZJXhK2iGQcRM7xVl0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CMZL4hBRFilDKUCcQXtA4boZ8Ln0zGWSOp6BmNXBn79E3qh2pyEDb8zXNs3yF1or3
	 dZlHU/NIaCIkp72zHbOGVgeJBR+/y4m785uhC81wXAzjV/AFXqR43+gnYVbbC2SRgE
	 ELQTphZdHrbmZajQT+KC1vxaEkSNMmBs880vykq8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Geliang Tang <tanggeliang@kylinos.cn>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 297/592] tcp: add tcp_sock_set_maxseg
Date: Thu, 10 Dec 2026 14:36:08 +0100
Message-ID: <20261210134039.970285291@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
index 8f5780d9f53ba..94f2cc18886a6 100644
--- a/include/linux/tcp.h
+++ b/include/linux/tcp.h
@@ -626,6 +626,7 @@ void tcp_sock_set_nodelay(struct sock *sk);
 void tcp_sock_set_quickack(struct sock *sk, int val);
 int tcp_sock_set_syncnt(struct sock *sk, int val);
 int tcp_sock_set_user_timeout(struct sock *sk, int val);
+int tcp_sock_set_maxseg(struct sock *sk, int val);
 
 static inline bool dst_tcp_usec_ts(const struct dst_entry *dst)
 {
diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
index af3cd3a0d97e0..c9738fb991eb9 100644
--- a/net/ipv4/tcp.c
+++ b/net/ipv4/tcp.c
@@ -3721,6 +3721,19 @@ int tcp_set_window_clamp(struct sock *sk, int val)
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
@@ -3832,15 +3845,7 @@ int do_tcp_setsockopt(struct sock *sk, int level, int optname,
 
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



