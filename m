Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442834;
	b=aIL8SUytC6AjREdq7mqKPLonaYnCZz4As3kjB7acsUSdiELQ337dJtqBTNv14HEE3v2F
	 d1pAJj7cOb75OJpGaSwwDxIBYQhVfeQVMhnSVUPg/YMz6J1JPtv1xlu6L7vpfx4vhxOLu
	 D3oR0Ispq3ultwQvr4i03WYj4eUC70cfjebGG+ULMH/x14IWn9HuggySD4q2byuhRBioX
	 rQRGo6su9VoMB8mMJHstIWnCWd3ldJHfftKNXrsfc/+QXk6XIcmEXWT9Y7kQ8dzKzSg+1
	 ldm+vqE96bJxZ9IvlwphS0velaKWcU68d9R1qSMBTQ2EZIMxWR8ygG7Ra8+xbvQxdFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442834;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yuycw9FB5ZfTmc7vGeCCMJgPkLFxhDJ708fwv8yhJec=;
	b=VKZO5b3PFAD+0h9atE4cCBj3wGFuj0bqxo8DFGu8aUeNS6MsWKGVXQb3Lf/tvI+N8fxd
	 rbacuBC48aHE1g5Fh47zdhI50+jrm4h9WQtwla2MJvFy2vB0NHT2OFHZGn5WsYvy2Aifa
	 KnibYRomSIQP6nbjgrPgaFtBXwLUEwkVmVDrPYiEwIpXMiPSWILhvAACQtzBUU8xGCqjd
	 oJ0VncFc3kAL0cLtDkfItcptTpwm/XB/0rI3sn8y/9OIdop8XJ2RexvFq8lrvjq4YRxTS
	 6eCQguy1y/dF7m8Q1tWewoDhZVnTuUU5sfrsYDIv+AqCEgLniY9iOn75kFU7JA6caSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUSmiSlA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15987606A33D;
	Wed, 16 Dec 2026 17:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sUSmiSlA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B9FF1F00936;
	Wed, 16 Dec 2026 17:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442833;
	bh=yuycw9FB5ZfTmc7vGeCCMJgPkLFxhDJ708fwv8yhJec=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sUSmiSlA0MjoZA0/ONKPMyM4VU2PHMeP0B2nVWZmCUCYZlwB5dXSLmrj/y3JPRt9U
	 791aAKd3gdX/WRF5JBM7O2DbdECT1FMOUgidr5GdG84g9bN07cb1rm2c7vhSna2EgY
	 Vh4vyPuo/XeCZtlHo80sQ5qUEaCR1dVbsAhaaxJ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 177/631] bpf, sockmap: Clear the redirect target before the sk_msg prog runs
Date: Wed, 16 Dec 2026 15:45:53 +0100
Message-ID: <20261216145258.857564876@linuxfoundation.org>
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

[ Upstream commit e4c2fe0b9a6206420cc71e1ba4675238b43cb18f ]

bpf_msg_redirect_{map,hash}() store the target in msg->sk_redir, without a
reference. After the prog has run, sk_psock_msg_verdict() makes SK_PASS a
redirect if this field is set. But tcp_bpf_send_verdict() runs the prog
again on a cork, and on the rest of a partly sent message. Nothing clears
the field between runs. Thus SK_PASS without a new target is a redirect to
the old target. If that sock is already free, this is a use after free.

Clear msg->sk_redir before each run, as the skb verdict paths do with
skb_bpf_redirect_clear(). Only SK_PASS without a target changes. It now
sends the data on psock->sk. Then sendmsg() can return another value. A
redirect that applies to more bytes uses psock->sk_redir, with its own
reference. The counts msg->apply_bytes and msg->cork_bytes stay as today.

Fixes: e5cd3abcb31a ("bpf: sockmap, refactor sockmap routines to work with hashmap")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-13-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 7ac65c75dd780..0792159f756d0 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -936,6 +936,13 @@ int sk_psock_msg_verdict(struct sock *sk, struct sk_psock *psock,
 
 	sk_msg_compute_data_pointers(msg);
 	msg->sk = sk;
+	/*
+	 * The prog may have run on this sk_msg before: it is a cork, or the
+	 * rest of a message of which only a part was sent. The target of that
+	 * run is not the target of this run, and the sk_msg holds no reference
+	 * to it.
+	 */
+	msg->sk_redir = NULL;
 	ret = bpf_prog_run_pin_on_cpu(prog, msg);
 	msg->sk = NULL;
 	ret = sk_psock_map_verd(ret, msg->sk_redir);
-- 
2.53.0



