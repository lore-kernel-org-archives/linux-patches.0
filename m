Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384644;
	b=mo+40tqWniJRhalRdVs7xKAwYEJk30HPVKYkdedKYI5KEAVDVkNT0S7Kegpgwi1caj5O
	 x3Y8Azb/YUkRgOaOxNpKolDPEmCF2fqMUE8qXxrY0QVRLd2UP7FQZ689/OV8YwXqOZzi6
	 XFzDWeJENofcqrf5Zw7o3gPLPf0X2tykG9dv4YQr3kxs8Ib8oiZ+yXNp0WmVaMbmV+Y0F
	 tmU2QIFpAcplRoiuxehU7HGBA3ruV0hgh02ACnKfR4/LS84YdOaQYwhUWWwsQtOr3vbGc
	 AY1JHSNUiru3yFJodI56lIn7JU96tkWxTnDA3wLF34cOYzCsn1kQ4gUA9JUl/E3OVAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384644;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZXcXcW0UPB+YGc/l4aub9OIL6KkS0c4eCq5oT9VrFdA=;
	b=XMjnfP3HnLiASxaXWeppfY008GAXxX6WWSGZ9PU2cPCLQmYoy6sC5Fx0vH+V67WxYBX4
	 HzWyUY6XiAZI3BobmbJg0W5+3xy2uWUOquP3//VoWT94nbZWy7EFppiC13O2xRnYe02b1
	 QR+cotSNwQSeC/LNT6grpcLTAACmNpl0aagej1r0TOmEnQLrsdoyi9I7cLExU9wXtIkoP
	 KZEGHAyOWFv28fsVb7VnLP/bQbZydlV/LleBQwGuvI+T2PnuhsebI6SwCSMBLCfrJUDjy
	 i9RhJFSIuGR25UxjCfqgXZbstGpQHnfJMtFmzdG1ozCpWR4bIgcej1Gh9LqnmlaMpBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MFuKtecB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EEA606A337;
	Fri,  4 Dec 2026 11:44:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MFuKtecB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D05E1F00A02;
	Fri,  4 Dec 2026 11:44:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384644;
	bh=ZXcXcW0UPB+YGc/l4aub9OIL6KkS0c4eCq5oT9VrFdA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MFuKtecB8lUlmxDj61aZuEXs/8uDJryHjAnX1/gp0PkQgAAt4nyj6949sKF2SH0Yu
	 6aNWialZ4YfOXfNuwc8JBz2HBZM7Rw7EclJHdLBqtl3EWlet11CUNUjVQiuQyUNe3v
	 15Cmm8DT/JNMKYZstATdSGBT82RBpT/eblxzaU1M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyle Zeng <kylebot@openai.com>,
	Eric Dumazet <edumazet@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0232/1167] net: protect negative destination advice with RCU
Date: Fri,  4 Dec 2026 18:54:19 +0900
Message-ID: <20261204100708.114481835@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Kyle Zeng <kylebot@openai.com>

[ Upstream commit 4b77d2792c3e482afa108c08f224ea6fa396d80b ]

SO_CNX_ADVICE calls __dst_negative_advice() while holding the socket
lock. Connected UDP sends can still invalidate or replace sk_dst_cache
without that lock. A concurrent sk_dst_check() can drop the final
destination reference and allow an RCU callback to destroy it while
__dst_negative_advice() retains only a borrowed pointer. This can cause
a use-after-free while accessing dst->ops or running the negative_advice
callback.

The writer-side ordering fixed by commit 92f1655aa2b2 ("net: fix
__dst_negative_advice() race") does not protect this reader from an
independent cache replacement.

Hold an RCU read-side critical section across the lookup and callback.
This follows the datagram release callbacks and covers IPv4, IPv6, and
XFRM advice without changing cache-reset or reference-ownership rules.

Fixes: a87cb3e48ee8 ("net: Facility to report route quality of connected sockets")
Signed-off-by: Kyle Zeng <kylebot@openai.com>
Signed-off-by: Eric Dumazet <edumazet@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261104131744.1056562-1-edumazet@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/sock.h | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/include/net/sock.h b/include/net/sock.h
index 78e4bfbd3d7ae..0d31cf3652f7a 100644
--- a/include/net/sock.h
+++ b/include/net/sock.h
@@ -2250,10 +2250,13 @@ sk_dst_get(const struct sock *sk)
 
 static inline void __dst_negative_advice(struct sock *sk)
 {
-	struct dst_entry *dst = __sk_dst_get(sk);
+	struct dst_entry *dst;
 
+	rcu_read_lock();
+	dst = __sk_dst_get(sk);
 	if (dst && dst->ops->negative_advice)
 		dst->ops->negative_advice(sk, dst);
+	rcu_read_unlock();
 }
 
 static inline void dst_negative_advice(struct sock *sk)
-- 
2.53.0



