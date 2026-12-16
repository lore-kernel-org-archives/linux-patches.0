Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440988;
	b=dPODO+Vf334SdQ+B2YnbYfkqt0rWvrYxTazJZjB9RngF76JuijQ9BEsZm+Y5ydHVOtGP
	 HNN3ZaVpVWmnww1r23hI+6/AXLhIua2s5+3N3lXxLl4AUc80bN5OaOXDVKvdXxA2Y9sTG
	 AYwAm7KYtaC3elKmmoVlTy73iBVN8qGnm7Ytwlfzyf04SaMc2Ki4n9mWtZ4nHGILtsvxT
	 5Jmfc9McCN5A1xLVouKcbOb6nKuER8iCsk4U/Vmnktugodd15yzfwgtpUTht2x9Wc4o21
	 ngzgAwKZ14yRdotD0C/5XzGkqSug8DwbAXp3TGVyg9j41PJxzdr6igIHJ2cjkTdaksw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440988;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=z0KPtGUoBphGjVXHeQJ/qPN5yEKKJQXsn+e9Gv4Em9I=;
	b=wrE2nVd5u5SIWSefqx/jsWzZ9Tl4jBSjuf/KUkt1VS6gYqT97FuRCNnRkKBKhkV7geg3
	 mEKXflLYY/sLGLKb1TZcYsOqWH7UqMwgkV1DjrMfmvjmqNHdLnOFzqzHmAmEnyfTj+Soq
	 9KVwmiU0nQnXiRJO2w807PDGvE+Lr3Qq4pxdljuwdEB057A7/qDsawOfn+4MBin24yDHi
	 7fYQewn5QApaIl/PXfzG6fniwW5w3Pau1ea2YAcpY9ZsSSdsDMRhyj8qSoC604oN30ARn
	 nFj13py32pYjLza/+LnO/Ct7LVZmwWP62s5RpErzWmmxQZIExhmzYfVSTuPKX+oSPGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WyKAw1s0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F657606A31D;
	Wed, 16 Dec 2026 17:09:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WyKAw1s0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 63EA81F01565;
	Wed, 16 Dec 2026 17:09:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440987;
	bh=z0KPtGUoBphGjVXHeQJ/qPN5yEKKJQXsn+e9Gv4Em9I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WyKAw1s05s6w0RVVF+y6Y+DF0K4Xvajc5+bGyBQ+kR8iqysrxSEt1Ua4dRwlMGuWA
	 e/ed4y/LsKp64ETnomd/uo4qAXafrchehaq7wZ/i82VvIKwvoKW8JtRClNCfLeNA5I
	 DaUNQSCTzVMXWCTOqbee2tufrDF4m5EjfEEnIP2g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 226/747] bpf, sockmap: Check that the redirected message is the cork
Date: Wed, 16 Dec 2026 15:44:56 +0100
Message-ID: <20261216145311.929141720@linuxfoundation.org>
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

[ Upstream commit 815cfc482e631f713d18944d4e81c1d41fe91fcb ]

In tcp_bpf_send_verdict(), msg is psock->cork or the sk_msg on the stack of
tcp_bpf_sendmsg(). If psock->cork is not NULL, the SK_REDIRECT branch sets
it to NULL before release_sock() and calls kfree(msg) after the redirect.
Thus the branch assumes that a cork is msg.

This is not true after release_sock(), because a second sender on the same
socket can make a cork. The first sender can run the branch again, and then
psock->cork is not its msg. Nobody sends or frees the cork of the second
sender. kfree() gets the sk_msg on the stack, and the kernel crashes.

Compare psock->cork with msg. Nothing changes for one sender, because
psock->cork is then NULL or msg. The other branches do not change, and a
cork is still not safe for two senders on one socket.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-14-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index c55035a711ab9..fcb371361b5cb 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -515,7 +515,11 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 			psock->eval = __SK_NONE;
 			psock->sk_redir = NULL;
 		}
-		if (psock->cork) {
+		/*
+		 * Another thread can make a cork while this one sends msg
+		 * without the socket lock. Leave that cork alone.
+		 */
+		if (psock->cork == msg) {
 			cork = true;
 			psock->cork = NULL;
 		}
-- 
2.53.0



