Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438034;
	b=gDtve1/MIj9dDJxTqBDkcJc7l96TarwhLmJp4vLAAkU9wHjv6Av7PgfZvHDFLYLAYsZk
	 POtcvemLdYAY85otQ4OK5stv/I2LRaGluO7FB0fp+bbIpOJ/RnD+ZtRz/fOhqr7vpuo99
	 hpwTMUTSEg/gs0hp0GMi3ra71rG7VlBqWM/eYe5Dep5zjcvZ6AZNZB6sgcfhhhmLKuOUl
	 Wrk+05r1fYwPRxspeHhdpxWasvxwJkdwLqH6ST1c8AG0HJNfN8aIJdinHSrsDnRTo/6Zq
	 shl4hpSXUQ3WMrt4vfjPqqkMNUsfH7eJC9cVJkA368fCOn9PnE3le7jjttjlwfi7t/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438034;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SPUZZhpe2SJ6FYrNTRjivXlUHF5aEhRqGQmc6r6Ergc=;
	b=E76F39H+N+FhTgQt2MLJgruslXx2LTiINzTNseqSPRSwgDJEA0quMu3hwnXh7GvpIkgd
	 XRCgPm8qbGVx9zWn8UXwavm7WR+YwcpfwVgZeQNUMloRWIImKYoNdWJyCIYvqJOKLWzqJ
	 GZ52G0Pd8CaN/Yta7A3prMBr2LuavIMx4B2Ntwy0Z8WjDbwul57vMgVZAaRovAIQd5vkK
	 iNFmD0Ht3/LZ7scdh/4fjLv9/DSz8nfkBuicvgHTQ8JIUvE/wU8mKQlbHKcLd2ZaXNJuT
	 37QkW+Gp94yyRvdbaIgHqCNbJb/z6Y3IkgP9s3MTlkd7jnrJt+EmK15HhtenuLvPlBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n1T7Q5re;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1309606A334;
	Wed, 16 Dec 2026 16:20:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=n1T7Q5re
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB5811F01562;
	Wed, 16 Dec 2026 16:20:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438034;
	bh=SPUZZhpe2SJ6FYrNTRjivXlUHF5aEhRqGQmc6r6Ergc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=n1T7Q5reE9yscMe/ILgVoZToYHE//9Dz8dOoz+u30D1IrjtBRD1tvUal9aZ4VKvI8
	 9m+cIUkLlsoV6MxzMXABp6nRR72cNJ9dd3dds4zylnbioomruo99SPs+L3ZGv7GSqE
	 YZHa9COc4PFCP5/3K26/HF4/sjX+Zj6VUQE1XWec=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 199/986] bpf, sockmap: Dont let an SK_DROP verdict stick
Date: Wed, 16 Dec 2026 15:40:58 +0100
Message-ID: <20261216145334.250709407@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

[ Upstream commit 436c4cfa071e1b48aae94dcd73b69ef6fca2eba3 ]

The verdict of an sk_msg prog is valid for one message, or for the bytes
that bpf_msg_apply_bytes() requests. These bytes can come from many
sendmsg() calls. Thus tcp_bpf_send_verdict() keeps the verdict in
psock->eval and runs the prog only when psock->eval is __SK_NONE. The code
that resets psock->eval is after the switch statement, but the __SK_DROP
branch returns before that code. Then sendmsg() drops all subsequent
messages with -EACCES and does not run the prog.

Reset psock->eval when apply_bytes is 0, as the __SK_REDIRECT branch does.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: John Fastabend <john.fastabend@gmail.com>
Link: https://patch.msgid.link/20261102072112.4160195-3-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index ae0b3a84115af..611b26ebbd79a 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -511,6 +511,9 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 	default:
 		sk_msg_free(sk, msg);
 		sk_msg_apply_bytes(psock, tosend);
+		/* The verdict holds for apply_bytes, not for ever */
+		if (!psock->apply_bytes)
+			psock->eval = __SK_NONE;
 		*copied -= (tosend + delta);
 		return -EACCES;
 	}
-- 
2.53.0



