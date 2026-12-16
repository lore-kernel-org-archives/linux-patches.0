Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440990;
	b=OkJ69oG4O+9STwzOdOOVjdzD0BO5C8PNCGkTiBFAMzVIjLXbXngNWIWFZV7C9CRTYBxi
	 uwaUQLxf0Qt3whs0cr8MdEaWURjvsiKatUiXxjVl7LlRrgkig61PNKAAXkFwWYzq9wTaf
	 /+YjWurHWKZJe/ICJvBRseaKdZc0JgkVE4blxCVeDbB6p5DgbyzdUq1Y7e1VHBnfjtZIA
	 AiMxKr8Dv/mT5S3PURnQaJJxuCpFu0eMNa1fpK6XnurmhinwAq8/4JQacYJix/p9CJ1VG
	 V8c3IwRkFbpeooHH6l2coCKqxfGrlY9l4MuTaf11yzsS0rSSZIC8tUgqh0GDgqlBfaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440990;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Cz48n0INvUKC3wToIWqb7ph6m1z008gcd4E28+4HXIU=;
	b=Qsu9Ex/wP+VwUdj+vp7W83URyfcjwyeAKJuZ81U1KWrW1BLFBniJzfG6MW81LIXPnyzH
	 NwhgwH+vMuorCrIroVR89xvFvR0yKCXit5bk2MzzunOUhbrCwyqhrLOr6CuZFO4rOuDJU
	 TB7pOzbkX+1OZakOqe2LMsA+Dc5lTy1coSq4afb01f+0idwJegboweH39ApdoCEF1c2Zh
	 7BqJERzwUpEqSq6APuzgfZOEslL6kTkqOvFmzXQtNOC6WujJ6UPQ0z2VTstK9lsitpVmn
	 lt9r44VIfbBZIfMm70VG7rrqz4c2/93LHMsdkK9a3JVrHD8Unr07nVu1bP8iibMUi0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0T+xBAgo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9B6E606A321;
	Wed, 16 Dec 2026 17:09:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0T+xBAgo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BDCC1F00936;
	Wed, 16 Dec 2026 17:09:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440990;
	bh=Cz48n0INvUKC3wToIWqb7ph6m1z008gcd4E28+4HXIU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0T+xBAgo7JyQ+D1oOxoYnUAQD0RrKX3saFWPkWTkChTMuhSvD+hp8Wh+LdfDBhM2L
	 +buiPVXxCuTqoc5hloK8T+ssuIaO/wdpppq2PAjB0WlRWm/Ik7eUwhC6vksnn+sEmm
	 Fr9pb6rvGdTgFePaxBychevuW9l9+sgulCqPr7lI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 227/747] bpf, sockmap: Keep the rest of the cork after a redirect
Date: Wed, 16 Dec 2026 15:44:57 +0100
Message-ID: <20261216145311.958180592@linuxfoundation.org>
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
index fcb371361b5cb..e1169f78c13ec 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -542,6 +542,14 @@ static int tcp_bpf_send_verdict(struct sock *sk, struct sk_psock *psock,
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



