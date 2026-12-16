Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433468;
	b=zJks2umLeqffWuR59Gvg07lkm1gLPx6vkrxx5nKZqGDhMp+TQ/tIFHFEFeGLWq3bLchP
	 qLsNV49Vlc/mYN2tloVp3wnuYSIYLsjCvxWZzy0ijHLpNzlXWvdjBPJrgw7D5az4pG//N
	 eaMz5bW82pBatI/qq7OQ5GupRQDm7TKJjYc009CcH+EfbAcTyV9dOvKa2MQjmDfWGJi0n
	 T482Fs7EFrxuIxAhjLymNuuHSx6miPSxEZk+dPaf39ehHLs77zTJccg8gYTPEx11K9uQS
	 tMW6hOdtQI1DZO7H8NpeLlH5ef6OWprYmtuUPQCGEvHxFVeokr85Ze1GaclaCMSptkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433468;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AFkyQ2WLQagcENI+Z6gr+JgJMp8hq3LDwHqS49YSbJY=;
	b=NViAOymPRqhli06BeT7Wgwlz+9ucS2SyqhBcKwpgAPmqbT1Ccaft4Kh17QsTeV8E6WdY
	 bP2D4cWnxJQxQ66nbxBqzYrhPtRg7iNCnVJ5dnxAYDaxNh4Rr7OGu/sygQoknCY4j4IJs
	 M6s2MsK6K0/FsurJ6tJpItgIQJeD6/W6FefXjIy6M+6wqDgNQ4X4jh7+UbBZCD1J/6MXz
	 q6yZHR/bLtYbgh9Ncv/PTMa7lGiOzDmhf+AOzgMYWCx5uOGqe3VwPn92/Hq2t1YHCrHAt
	 nz+bVn1d4pvb67yGGl9lv/B0FZt1/0TShGNTpok7tmHdUcK14n0tsq5LK88Tq3X5/Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ATt/mFEj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A98F0606A31D;
	Wed, 16 Dec 2026 15:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ATt/mFEj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0144D1F00936;
	Wed, 16 Dec 2026 15:04:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433468;
	bh=AFkyQ2WLQagcENI+Z6gr+JgJMp8hq3LDwHqS49YSbJY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ATt/mFEjaZ/e55kn/MtIYqB1EDzLmoBUsKusrOgs0wNt5Gj1PB17bFWIIamsA1GZJ
	 ruInftrifOtX2i02pRLHlTmfcIjSyfzjvEjPV1DDUzkmSO1bL2AIyWLuZoP3zvXJwC
	 598gcNStIzgTl6MmRJMDJ0ecMilaK898H6NaX6uc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0216/1124] bpf, sockmap: Keep the rest of the cork after a redirect
Date: Wed, 16 Dec 2026 15:39:17 +0100
Message-ID: <20261216145347.928318409@linuxfoundation.org>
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

[ Upstream commit 13c41b87e4a7f587cfec463c7b02bdbb543caa80 ]

After bpf_msg_apply_bytes() a verdict can apply to a part of the message.
Then tcp_bpf_send_verdict() sends this part and goes to more_data, and the
sk_msg prog runs on the rest. The SK_REDIRECT branch does not go there if
the message is the cork. It removes the cork from the psock before it
releases the socket lock. After the redirect it frees the cork together
with the rest. Thus the rest is lost, and sendmsg() reports it as sent.

If bytes remain after the redirect, put the cork back into the psock. Then
the prog runs on the rest, as after SK_PASS. If the new verdict is SK_DROP
or the push fails, sendmsg() now returns a smaller value or the error.

msg->cork_bytes keeps its value, thus the rest can stay in the cork. If the
psock has a new cork after lock_sock(), the kernel still frees the rest. If
the redirect of a cork fails, sendmsg() still returns success and frees it.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-15-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index c3aa390a70714..3d4e53087b238 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -546,6 +546,14 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
 			if (!cork)
 				*copied -= free;
 		}
+		/*
+		 * The verdict was for tosend bytes. The rest goes back, unless
+		 * another thread made a new cork while the lock was released.
+		 */
+		if (cork && msg->sg.size && !psock->cork) {
+			psock->cork = msg;
+			cork = false;
+		}
 		if (cork) {
 			sk_msg_free(sk, msg);
 			kfree(msg);
-- 
2.53.0



