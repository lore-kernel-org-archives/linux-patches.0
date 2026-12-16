Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433551;
	b=LF1WyRk/iDHwz19mxySIEWaqzfw20y/rvnukPEyD5tkryr95nTUV9D6YA5ukXNUOxd3b
	 Kx3nFlqhjGZ3If4+It3AUGOXEwtEs+lCGL3l7K6Oo+smPqayByB+n+8/CtNjabQvG2mo/
	 k7/Ueh6yF97jiLideG3dQ3n3qboy4rkJZyMTMMnBZYwyHYUZaXVWAcpFAyHnvHUtfZ7Xk
	 yGJhaWVBzbc3jji7n/V8DOC+A2SingdSQq7roVBom1XkiQHHeNaWuCZY5w+JzU33Dj5pR
	 qVJt+NTMMwRa/qyZqSMrjSYCzIww5vW9FUi5tlfkE+IKV/dRRrVHLcdEui4fJRC6Xrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433551;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rAfyEIQmB2EvP97+EMqazhY1xMp0L1Tv4LCezOQWXMs=;
	b=g5ilgbnT3Eej9/+9IbV6HQVWA0dUKZc034ecv/1AKrjmtBwHHJulrLeV8y53V5fQZB54
	 HiiIapdCm2K7THH8yAD7illXHOUKhlsXvoIaHh5D3tFhWHrpAxqdXvHcXDdjdoPN0QhNV
	 0Lw/pagX6pthqrhZMe4W8bxVqfcVpHpTHYhISk7JLvqzf5WYfK03yEzUoWNmf9DjNio7J
	 3dqTSqZ/PRUXKPi4gFqd5vKZVGLISgAim5rf1JDdUfBOGNz5+loqqM7NTT0eJ3yg1JbSD
	 czxMfsy/M9q19utsx83F6Q3QplazO5c0W+skEiWdivYdDZwgKAJmaLgHdRa8IWK5HKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=grd6swCG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90185606A31D;
	Wed, 16 Dec 2026 15:05:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=grd6swCG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E38C51F00936;
	Wed, 16 Dec 2026 15:05:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433551;
	bh=rAfyEIQmB2EvP97+EMqazhY1xMp0L1Tv4LCezOQWXMs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=grd6swCGCm749IFwgC5q6bNKeubYKx9OfxD5icvHF+4/+lAV6PNLMaRD9sBJuEc+x
	 1tA8zw27jaSiP5gUEk3+DTBZ/wbKnB2KGsM0ShflnQdJn4lg9xowTiy+9dHFly1fyI
	 givGvWfsR6Vt1C45F1CZF+uKwYcxG4JreaSx+R5o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Josef Bacik <josef@toxicpanda.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	John Fastabend <john.fastabend@gmail.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0204/1124] bpf, sockmap: Dont let an SK_DROP verdict stick
Date: Wed, 16 Dec 2026 15:39:05 +0100
Message-ID: <20261216145347.638479533@linuxfoundation.org>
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
index 0ce583f68d3b7..93053b5002ecf 100644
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



