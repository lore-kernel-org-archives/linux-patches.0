Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440859;
	b=f4Lxz5jTFqI6YQKhTsr4h/PmjN20q7/y9rQjY2nL4cj963ENIdapR79vkfHKByLHQrtV
	 6x8l8TuZJS75ehPp9HYSidQ+ewypZlltBA3ZzL6JV+8jI5fcf1d+O4RU1KVU2MBGy5rTI
	 LcTDxbpIMVxdc42uTEe8f5pGV5An2JzQzLxcY4yJPX9HniPLVcHl65d1nFPWBCtlBKDoo
	 bGKKkCksfRKkvYRS4ih7sPoEPeLFt8BeAUve9wF9M9c9IonVIU98DypvgE+LNwyOcSXQc
	 NfqVTUvsqL+Z9oLYzn1AFnrDlc6mZj+siQV6I2rNE4rYuHRFUbKOkCIaW1ygAuLYXrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440859;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=TlEiWrjeJ5WSEAuzXJXx/o+dELfoHtQXEcSJQoq1E2U=;
	b=v+p70DgdGGEbKIi4OW1op003pwYduo5MptMEVc6yxpQUvNDqguDa7CjqZAq1txQZqegr
	 p64GY2ejxD6b3YDhaErP/IkroZIevxTi2WQln70aW5zjX1qSscFzdog4RqYC6PXwXXo76
	 H25LfPgxbH8qVS3TlY+6X7V6f4+0uPM4TaR07C4SQvRI/zi+egghVOY7ZIZKRMGD2QXMa
	 panyy0l8W1oITzBqtsgiufKawSiIsdpDvwi0oTdoi9dC8/qnX5lXM8faDuRGRGrtXhlZG
	 E6Go0Y5jlNR5YT5XSLJG4cJSdRR2roLWBP2KxR/alou5lTk8BfsI3DQ9IyO8Lsl5nvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Ro3VE/fW";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B9B606A31D;
	Wed, 16 Dec 2026 17:07:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ro3VE/fW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4648C1F01566;
	Wed, 16 Dec 2026 17:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440858;
	bh=TlEiWrjeJ5WSEAuzXJXx/o+dELfoHtQXEcSJQoq1E2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ro3VE/fWZ5WCLThYVB5+vfoPJ6qAm3Q4410C/T+NWcTKIkwRRO8DP4z7LN/oZu1t+
	 RRfxhZlhHHgg1vjuCro+dgCO8LEGQuRLTkkSU+yKcodqoFroPIsSVzf4RS/Hl4IKSq
	 iyHurqOIhRNr10QKbh+eRo+ag8T0RVu4UUAuXdbI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 217/747] bpf, sockmap: Subtract all dropped bytes from the return value
Date: Wed, 16 Dec 2026 15:44:47 +0100
Message-ID: <20261216145311.678280114@linuxfoundation.org>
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
index 56e6755add19b..c771e8da485e8 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -524,12 +524,12 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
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



