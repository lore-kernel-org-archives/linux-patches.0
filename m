Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444722;
	b=ZEh2UHW20wBdZOJMoap96DDw9goO6zNRAvNm1fxEdRnzH4l+xp9VQWUPdPxVqMMTWiAn
	 6Ml9DhoU8F2QIIXo7BUM+u+2OLkjDAyMke4lIBfJizm/k3zvhPIDrHfphPN30WpYv6/U6
	 QU3O44071/f9KUNJ3RlwIGMY7MNxjrmT/lVmtVZrqX7OUYoMt4ldbBfCEPSAhtEe8548x
	 B6R8j5IAI6ozRNV7RFo3C6EcXBhUxN2H+Cg4nWdqKT+LY+DMi0SLotHIpjG6AiNHn6JDG
	 IqxryAMtrX5fKm0CsFrAOraW9z6ajE9L/leHtRYHLDYsr9g905IOvkixKrlegpvWGJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444722;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ouDjAsctd4k59LXJ31oCrINPB6D1hBJpsOv936ifDDs=;
	b=oQ9AC/3vaASHtO51ORuu8HClHqv6a+s7f4IHH/RKPjO+yuNPm7D8N4vlNK16WbQkJtDU
	 Eh2z/wgWmTVnyO4E7xtCLZXVbMH7krMsndedjg+tE7hgOhGl42WDWK17bvlYTEB8jhoUl
	 xFaZ60zpgGGt/KNt0m0Hh1jEmoTd9BXJyz33R74n8fPygwLvLmPFSj2CO6KhJjBYYC5vp
	 0l3R2zSiynMmDorKyzPGsYdwd75HEnout20RHWPn0NOMprDFbP0CnqTCPzjkLNG9zgYp0
	 V8uE2CVqPs/W6eN8+LsVEAtj9kvaGTiWShKJqeaF233arskw6Yymqbi/XWMeTP8vVng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2bUukSrG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3083606A6AE;
	Wed, 16 Dec 2026 18:12:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2bUukSrG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 28A061F0156B;
	Wed, 16 Dec 2026 18:12:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444722;
	bh=ouDjAsctd4k59LXJ31oCrINPB6D1hBJpsOv936ifDDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2bUukSrGWCXuoiDp3QcGNnFqt50AsaFhi2sZQXdp52HSrO6Ra8vud4Ct08TALNYus
	 mPvGg32QQ7945U+M1g6nFZI0gtZj7Vjnqp3YsAAapAB2QtqZcPcCPwYjN6zcvKTwow
	 d5kheHy7+QnLPsAgRHX8VBpHq2ZhL4F4V7cQ4m4E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 159/540] bpf, sockmap: Subtract all dropped bytes from the return value
Date: Wed, 16 Dec 2026 15:46:56 +0100
Message-ID: <20261216145250.552396489@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit fa84be67b5bc2999c6962e18c5deee2e90483bfb ]

When an sk_msg prog returns SK_DROP, tcp_bpf_send_verdict() frees the full
message. It then subtracts tosend bytes from *copied, the return value of
sendmsg(). But tosend is the number of bytes that the verdict applies to.
After bpf_msg_apply_bytes() tosend can be less than the message size. Then
sendmsg() reports dropped bytes as sent.

Subtract the number of bytes that sk_msg_free() frees. After an error the
SK_PASS branch already does this. The SK_REDIRECT branch does the same if
the message is not the cork. Nothing changes when tosend is equal to the
message size. Otherwise sendmsg() now returns -EACCES if it sends nothing.

Fixes: ca70b8baf2bd ("tcp_bpf: Fix the sk_mem_uncharge logic in tcp_bpf_sendmsg")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Reviewed-by: John Fastabend <john.fastabend@gmail.com>
Link: https://patch.msgid.link/20261102072112.4160195-5-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 8f7d27d867d42..eaa3e22878fb0 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -490,12 +490,12 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 		break;
 	case __SK_DROP:
 	default:
-		sk_msg_free(sk, msg);
+		/* All of it is thrown away, not only tosend bytes */
+		*copied -= sk_msg_free(sk, msg) + delta;
 		sk_msg_apply_bytes(psock, tosend);
 		/* The verdict holds for apply_bytes, not for ever */
 		if (!psock->apply_bytes)
 			psock->eval = __SK_NONE;
-		*copied -= (tosend + delta);
 		return -EACCES;
 	}
 
-- 
2.53.0



