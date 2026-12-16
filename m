Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442807;
	b=L+ul65Rt/d0gwQT6lU0F6Vb0WLzNfoRD2Xux2jCmVdVOErNONmLU1IAU8yQR2CI1HsA8
	 cx8+SJV3PFanWOfQWJPLXRC0gMHJHRGGn6jGDGLN34HIIxCXFW8YRkSi6K3+nwNKSa8LF
	 574426D7fu9REmj0Z6cwNWqLhMZJ5KSZ1FAIyFel9NAmfyrrWeG8LoIp0+TtE6iWvw2x3
	 rLZgAssmeVz7yy1F8xxt6xjMphG48XwPKuXvBN3q1rlbDoqyHC1BSoHXNK8znmOd9iRGA
	 f2ZGgouAv8gePgl9WocLs3QNbDVLQl/YYN7oKvDHqUfFt0arLYR7kWlMXDtONQREw3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442807;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CDTknQ4ISMh/UbKswmMp0bHC3TRf6Pw6EjZwfKORfM8=;
	b=rsrmLESGdVmIJtcNiuFiyaUWUZR3ubUDwtoo7kZDGqTUNg6/qhDR6MDz+Qj7C61nO01/
	 rahKJRaOg0CPPZb6uc0UBUp9sqpIvmLAf36ycQQ3kP6AkOaloWLtaUdhs6bNZjfHfTXng
	 CtluIGaLkFzFyWr996FO7/s4UdiLDyAuDtDnvkKbSkH2gcICVNYyqitF72v6o5iJehHL0
	 NkmkN1NhbpqmNIDSsT9T0fFeag9tqCuSHRN46ceEhot2IrDfvhwrSaNm2Gt0798tt4ed8
	 O1kkxUpwp71pIxFN+3LNdfbw2uRb89d9iYi7UJ9/7lsI5Z8kZR6Fq+Iop039ygaRzsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eTX3noNF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBF1A606A31D;
	Wed, 16 Dec 2026 17:40:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eTX3noNF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11A4B1F01562;
	Wed, 16 Dec 2026 17:40:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442807;
	bh=CDTknQ4ISMh/UbKswmMp0bHC3TRf6Pw6EjZwfKORfM8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eTX3noNFsV6DgQfwsV0CKdineJkWfavSU/aL0/jElhi0Wkxy5ZEyNZndHVlvEzXWo
	 m5eZj2euav9eOmcfbOGCQ6hcleWoLv4pn/oCDbET54E2UYe3QcvrDy0zwxtZ6c+SHU
	 NsMtjxtK6dBDVht0O5xFKdBSgVa95x4fFpycy8uc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 169/631] bpf, sockmap: Subtract all dropped bytes from the return value
Date: Wed, 16 Dec 2026 15:45:45 +0100
Message-ID: <20261216145258.645171553@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
index 346e0a51dca42..29e9f6fc4ad66 100644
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



