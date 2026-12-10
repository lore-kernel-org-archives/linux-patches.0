Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913414;
	b=q5phUmVSl95YCyApxYOvD42rPhYkAY7wimiQQUBfETkj/ip0M01cydINKVp+iEGRDzPw
	 XX4U7zM4PTrvCKBOHnTeF6AiwrIHV3IHauS0W3goNqsRCLjJI/2+0Ek211Hbcb902nZZ2
	 8xVqU0PuO3dKMm4cuVX52aK+XeWnsE4PLw9IP4s+f7T4rseqhMOpcvELlD+EPO8y8zNUs
	 BOpNWBEdfZypuTkR0pzJuzNHyX5yk6xQT9oioxkzdSEIgN/D9zXRIJqf+axXdKdezFqa6
	 6ZnicPjLw64hPAFxSPaQJWpiuLn5tuOgJNd+pGEJPYQ23hnAOSUfwRrvySSn9Xv9huw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913414;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=s3Uw3O00p7WfnyNbtq3dizO71X7n2E4pfMws+z5bNPw=;
	b=Ml08KQyL+x3ZZi9/y0C1DvH6vlxUNhgomq+57N4ckBj5mriSOn6Ym5Y9ywx0hVG6C9gn
	 LWEvn3sOfzxtgKuZFcMbEA9DB2UBub4l98v58tcnHETL6nLSArolkVlajx/SwNAKxynSg
	 QDKga6N2ZwMYPqTK6+VoPj9q/xCPvFd60sMVtrzIVOOjrDp0+G5gsGjNBMJUWN6TvyiZw
	 Sbt0uUcm9VoDGPLkgc058G+Zu2iOWZGgjrRcs1TsIdZt7BhIZTZiLEz2qdA15aqSOM4lw
	 7fpdoTJPHfJVEU4XEpm6rCGEiTVLpF7yJcfCz6CvXwN3txl4AabZIz/1gsVZnJJTH9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D+YZfPpR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F0E7606A31A;
	Thu, 10 Dec 2026 14:36:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D+YZfPpR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9E25E1F0092B;
	Thu, 10 Dec 2026 14:36:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913414;
	bh=s3Uw3O00p7WfnyNbtq3dizO71X7n2E4pfMws+z5bNPw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D+YZfPpRSL/oAXPzSEeGq0SS4wTXliaaXkqz2pL1/3JDxgiufc0j9/0tBCQ41cLBJ
	 d3c8e5hiCmofhiO6j/SnfUPcmhYWPEEt+Q6P0x/VBApfjBHTs0dzobd4t+E5cSRO2T
	 YAdWu0DyUCadwMhToSlIvd+hYJcX0UcOb6eHFRnk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 489/588] tcp: Apply max RTO to non-TFO SYN+ACK.
Date: Thu, 10 Dec 2026 14:39:21 +0100
Message-ID: <20261210134044.355187600@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 1e9d3005e02cba82047d49f859982fc73b9a100b ]

Since commit 54a378f43425 ("tcp: add the ability to control
max RTO"), TFO SYN+ACK RTO is capped by the TFO full sk's
inet_csk(sk)->icsk_rto_max.

The value is inherited from the parent listener.

Let's apply the same cap to non-TFO SYN+ACK.

Note that req->rsk_listener is always non-NULL when we call
tcp_reqsk_timeout() in reqsk_timer_handler() or tcp_check_req().

It could be NULL for SYN cookie req, but we do not use
req->timeout then.

Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20251106003357.273403-6-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 9f2264b0730a ("tcp: fix shift-out-of-bounds in SYN-ACK retransmit timers")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/net/tcp.h |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -842,7 +842,8 @@ static inline unsigned long tcp_reqsk_ti
 {
 	u64 timeout = (u64)req->timeout << req->num_timeout;
 
-	return (unsigned long)min_t(u64, timeout, TCP_RTO_MAX);
+	return (unsigned long)min_t(u64, timeout,
+				    tcp_rto_max(req->rsk_listener));
 }
 
 u32 tcp_delack_max(const struct sock *sk);


