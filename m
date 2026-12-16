Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433557;
	b=AQyp7sQlem+rKqCynVj6GFjse/RAwHqRlQpT4mc7FmVJ0zr/0lKwleyV/sBxG3VW9PvF
	 3wlzBMZx4vOE8d9Ym2l4ZPQpOwt3HTlmIkzVrBxV3u170viWawT8/63SBLSwGsvx2+2iS
	 TRz+dBMyB6gWAPLn/jx6wfwe3kE7JJ6f8IcVAjDK9yHfYPPe/JF6RAlm+f2tVAUk6w5WM
	 maqKmH5Y7BbM710qBz/il7/t8v0F6hA0L0LsvbDmzyGouSkAp4UXulKIGpRwm05FJxePa
	 t1jzdr8ARVdTDbRfvd52kG1tBHbxibR5j/jg5Bwt2efoQmBKMi1nsQ85E4omMc9kuTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vsANO1gpiJNQu4oEZcElw9PRX1et0BPV9V2FT5xPCTw=;
	b=EeJLh+Olc2tpQrdg0c+zjDLxPCEvpJZvzx/zXXU0Ryd+iY6/noXyLqsIatsB75sa0JSL
	 //GlcNnxngEH8Hu4GeMOiq0/COfBrpgRJT9hGgLQQDN62b6lQDr1Pfeiylfx2FBexKORp
	 6+hQBxdxbzloNvmH7Bmef70a/WOagWF3yDlP/KYCzB2isI7pvvuSgEtBY2dBFsdZ5xyEp
	 GntE8fsxUtTISCSknuIOAtVKJo0on9crMp5n4NITLuuzC0Ko/3Mtw7+q1BMOnU81/5Y/2
	 8aEsld8Klzn1tzLujzpYYWqOPvKul4V6tY+zU/TAEA9vCzLakdIqTyTsg4XB2vMpWvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E4Qiyb4O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B81C606A31D;
	Wed, 16 Dec 2026 15:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=E4Qiyb4O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F0FB1F00936;
	Wed, 16 Dec 2026 15:05:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433557;
	bh=vsANO1gpiJNQu4oEZcElw9PRX1et0BPV9V2FT5xPCTw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E4Qiyb4OvIA4iGg2QUywzT/koR5GTWEptR287tb01VpYBshlpGdhjXH+WAgx9uVmT
	 OVRzkbBeBDfM7vpwJOU8a/CcTEEBVdwUbDSvEZDwebB92rgugPRHRHcVaATDlAoGct
	 XxPEY0tOl1t55015A2eMd5FUjQ0JyYwqLrvgVuLI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0206/1124] bpf, sockmap: Subtract all dropped bytes from the return value
Date: Wed, 16 Dec 2026 15:39:07 +0100
Message-ID: <20261216145347.686792927@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index e78cf6073dfad..4e0e6fad120cc 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -523,12 +523,12 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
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



