Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444714;
	b=XASQB9+Xtl+Y7wX64TsxfvK/voIKTbrahf+sCVioaKbkmb8hWhR6gUoV3TlAycrzAd9O
	 Y7d+3CKPuuUfHUS3UFv1x4Mugf3MGhuFZKKqQrQrm1N4tQmvk2//poWXIKBvV+vOTdlur
	 93rmUO+xphUURPMsm6XzfzLXRqLz9JAv8igUjG/emKwZ4i7NFBWdyOeHIajx1bqAJqSp8
	 SiZI+OElpA5qq2T4X9ljshYWhEeS5qlORG5MxdJ1J4P3ExRNrU2/UTBnMqQ2tUJYiCgvz
	 WAgVAGP76JnaABoiaAOs2WD6aLZGxg/palx8FeU/uTA2mAtiPInFPrQ+yuP+7XMF0Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444714;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pk7A4eV7KFjSNH/U7WPf/ZcM/KEA/OrOASOAf/jZdQE=;
	b=Tw2h5JUNtFTFMUL2nVq835Wp/WKksaPpmVXoDdX1u9b/r0D3iM0WSHA3XxTnxUqYo9IT
	 9C5lN3jhkbbVy+Nt117aMGzawpGWPcNrFlUP4OEJotXpMmOqcr3z8UDG6nito3BUJRRWY
	 /exV4F72rxBvmB/hbv1L3dCL9E6CN3aZnXfpfMMbnvBsLB1XnWs7wz8U9hhjlYnT/dGFF
	 g/pWyamXUy/HCFUhAFUWvo8WOWR69kMdOhSOdmUL3+5SAKhGw4isnbiCsaDHrTNXHGuQg
	 7bOD8znyw95PZUfXS2mWL4SwmU/0HQmBkEia9jxW2u0glUHDobt6AY70q8MbkNDf0cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UJMKI5cM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 955E9606A696;
	Wed, 16 Dec 2026 18:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UJMKI5cM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 93DFF1F00936;
	Wed, 16 Dec 2026 18:11:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444714;
	bh=pk7A4eV7KFjSNH/U7WPf/ZcM/KEA/OrOASOAf/jZdQE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UJMKI5cMUF2oVCIoflZt9+W1tDT6zM4gV2NorI6p/CpE2Ovl5Favoqx2BwMY8JyDj
	 +i5NN+3VepZA/jr8SqFuLdhxUi/wBGSrCkDzek1Xbn4zyTPHu6dg6sCffzwTWFSBrV
	 czLpOLhPK+vPTHesInBwR6cSsyo5nZuUbT2F1fkI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 166/540] bpf, sockmap: Check that the redirected message is the cork
Date: Wed, 16 Dec 2026 15:47:03 +0100
Message-ID: <20261216145250.728754481@linuxfoundation.org>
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
index 4a477691b2e29..c904943f06513 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -459,7 +459,11 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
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



