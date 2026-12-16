Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437000;
	b=2T51pGCkjwdrMZ8ggZEyHMXURPfe2iG2frWZIZ/TKgPhUej4IG9jBOwtVn+CLo38NX37
	 WjoD7OeWHfy1cj8BVDTVuxiRmkghrTm5weVqQznVq2DQjvdra5f2sE554nJdQa/pO4xey
	 VbQtWYfQXZgZEMuFCAb58/Pe+96R017I4hQdCODKyqqK6VWH1Ph/KzXwUHS1WsdmuRCIj
	 m5O2wMtw9Zo2C/ycSPjEmSHFvJWcNX9IObJLYEUzpL8M7beYCskoPgDqxRmOgRXYZHMXi
	 dZuVe3f5ZvxWWvFNjpoAsMTqB0YE3d2nLOpr0fEHNZeq/1HBWHXUz6zdNHXVsO563Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437000;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gD8JPxcbumIFnrZgcDpr7C9XCzkwHL2UG301j6lwpgY=;
	b=z/T6jISKEbGB1pizTdVdULnQC6ZCP9yxtdlU96m4DqGZ/R0sv95VgCv2ynKzrYpaVi8+
	 fXBIAdqXzcady+AIeOXXWTgo9ciL2um47WF6w3zbfqFtUVwNG9eMEMp+UdhoLdGYGkQts
	 QaKqcgcqlfys9UCGHKqxHsiRxn11V2ntXg6v3kTkIKinzxBx71u7yOe4ws0J8ZM+8vpOi
	 wMAkXaoP0nd19l9q3IAr9PpEvzZsNtrg8lcg09cLjJvINWVkbTyjcqPkB5WJbCwfkQCif
	 WJjuPmBSlY1+ny+hBaOP+KT7bQ3PGskKRHxFtMapRov7ybUcD0UF2eicqKfWhUKOhfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lRARxTdy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75775606A321;
	Wed, 16 Dec 2026 16:03:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lRARxTdy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9834A1F01562;
	Wed, 16 Dec 2026 16:03:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797437000;
	bh=gD8JPxcbumIFnrZgcDpr7C9XCzkwHL2UG301j6lwpgY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lRARxTdyLbWMamVhZb/celKhX6OPaxrQn+k2Wgrp0NHig3asE3GlVtZsYhpeYv0d9
	 g5iFBYvndYD1Fqd+pO02E2Y2zMGtrzlHIO2h2/f4oZLYJrAzK3qfE0bXFZI5qM+YyO
	 3I8YSqH0SyWmtzQmNYUP577KftVa1u/okuNVIrno=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 133/986] net: change sk_filter_reason() to return the reason by value
Date: Wed, 16 Dec 2026 15:39:52 +0100
Message-ID: <20261216145332.779273770@linuxfoundation.org>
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

From: Eric Dumazet <edumazet@google.com>

[ Upstream commit c78bcbd51976f123909e5c2baf8cebb699453c2f ]

sk_filter_trim_cap will soon return the reason by value,
do the same for sk_filter_reason().

$ scripts/bloat-o-meter -t vmlinux.old vmlinux.new
add/remove: 0/0 grow/shrink: 0/2 up/down: 0/-21 (-21)
Function                                     old     new   delta
sock_queue_rcv_skb_reason                    128     126      -2
tun_net_xmit                                1146    1127     -19
Total: Before=29722661, After=29722640, chg -0.00%

Signed-off-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20260409145625.2306224-4-edumazet@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 615814dda475 ("tun: keep the socket filter on the device")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/tun.c      | 8 +++++---
 include/linux/filter.h | 9 ++++++---
 net/core/sock.c        | 4 ++--
 3 files changed, 13 insertions(+), 8 deletions(-)

diff --git a/drivers/net/tun.c b/drivers/net/tun.c
index fa038ecbebf42..99c0cffc2bd6a 100644
--- a/drivers/net/tun.c
+++ b/drivers/net/tun.c
@@ -1051,9 +1051,11 @@ static netdev_tx_t tun_net_xmit(struct sk_buff *skb, struct net_device *dev)
 		goto drop;
 	}
 
-	if (tfile->socket.sk->sk_filter &&
-	    sk_filter_reason(tfile->socket.sk, skb, &drop_reason))
-		goto drop;
+	if (tfile->socket.sk->sk_filter) {
+		drop_reason = sk_filter_reason(tfile->socket.sk, skb);
+		if (drop_reason)
+			goto drop;
+	}
 
 	len = run_ebpf_filter(tun, skb, len);
 	if (len == 0) {
diff --git a/include/linux/filter.h b/include/linux/filter.h
index 623092e20305e..0751a30aa298f 100644
--- a/include/linux/filter.h
+++ b/include/linux/filter.h
@@ -1143,10 +1143,13 @@ static inline int sk_filter(struct sock *sk, struct sk_buff *skb)
 	return sk_filter_trim_cap(sk, skb, 1, &ignore_reason);
 }
 
-static inline int sk_filter_reason(struct sock *sk, struct sk_buff *skb,
-				   enum skb_drop_reason *reason)
+static inline enum skb_drop_reason
+sk_filter_reason(struct sock *sk, struct sk_buff *skb)
 {
-	return sk_filter_trim_cap(sk, skb, 1, reason);
+	enum skb_drop_reason drop_reason;
+
+	sk_filter_trim_cap(sk, skb, 1, &drop_reason);
+	return drop_reason;
 }
 
 struct bpf_prog *bpf_prog_select_runtime(struct bpf_prog *fp, int *err);
diff --git a/net/core/sock.c b/net/core/sock.c
index 280368ed92dc3..a948f25decbd5 100644
--- a/net/core/sock.c
+++ b/net/core/sock.c
@@ -527,8 +527,8 @@ sock_queue_rcv_skb_reason(struct sock *sk, struct sk_buff *skb)
 	enum skb_drop_reason drop_reason;
 	int err;
 
-	err = sk_filter_reason(sk, skb, &drop_reason);
-	if (err)
+	drop_reason = sk_filter_reason(sk, skb);
+	if (drop_reason)
 		return drop_reason;
 
 	err = __sock_queue_rcv_skb(sk, skb);
-- 
2.53.0



