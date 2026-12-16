Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433451;
	b=FqRWabufynt8+psiEmz/1GLzv8JEYerAVx5nOBLWbcrfqv2WCpzWyoctEvSGzNEyhEtr
	 EJCFgwBW528/QkERT2X//u3nAgiGE8MOjEpdB3Zb11SdiOfCtKX8TOQxDZ+Js4j5ZNSh7
	 8xipZXnm426JO59FmEBDOBfm3ra7VHMBYYVNknW+hFzAd6cEvqLfzSrp4MRvLTbNmu4GG
	 ih4URkgNRjRQZwggVqEZndWSsj6fd5Ra2oIgV8TCMNIj/ZOH/UJC5fUEWXK9SV03gMYNf
	 HYC31zd/DIOkWIdCCqgXlywYZMyicWNZ9GVYCA2Z4201r3SnwRLsqP6UbycI1R2Z1AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433451;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UL3Mse+I5hMykgDq/HnvPS5omzENQBUsqGMD1jYEJOo=;
	b=rtXqhlGxUqo+Zr5GWHVef3f90QyNp+X1ZfVYF5pK+2G9+whKbbTR393ZT2OLc91UMpmV
	 ToGs6Uwc0il9pGWvM0U0qRHLSnAnSCs937CobxRND9Or6xu6vaFnowVV/7WeCNzI9wQZq
	 L4gVly6hE2jkY5egeFrHHZ474RYdFD436t79SsR/4vOPKGHFYa++XWmkwdxKcyjZN8IBm
	 ZdqOkWqmZLo+/lHs5p8Ph+xbwmgW0WAiVd6iKcLzDedPOM+r6egkWLiHeLuMkVJgMM0zI
	 Z3YIa0L9bmaYAehUw/NauVhV0Et0kMpEFF6WHBIT+aZx+oldqrgviAZNV6Jt196cLtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1qLQ1gVT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C02C6606A31D;
	Wed, 16 Dec 2026 15:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1qLQ1gVT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E1021F00936;
	Wed, 16 Dec 2026 15:04:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433451;
	bh=UL3Mse+I5hMykgDq/HnvPS5omzENQBUsqGMD1jYEJOo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1qLQ1gVTJqybLPzXJCZr7AQBcoMUD1g6kLGjmlo59X36W7iHriKsG99Ay8OjgjxEx
	 pkdKLeOg8GM3vtScKIPJB0boc7qboIbS9nnOS5cIdkvfFHnrzoq19VWaw7+eJgDo77
	 EqwUDVxJDAn1EQ0YIClKweYYVkymtJkuq5TdEXPU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0210/1124] net: Leave sk_stream_wait_memory() once the socket is dead
Date: Wed, 16 Dec 2026 15:39:11 +0100
Message-ID: <20261216145347.785874959@linuxfoundation.org>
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

[ Upstream commit 430775a30b1f2d3998d2201b74be0e8e502dedbf ]

When an sk_msg prog redirects data to the egress of another socket, the
sender calls tcp_sendmsg_locked() on that socket. The sender holds a
reference to the sock, but not to its file. Thus __tcp_close() can call
sock_orphan() while the sender sleeps in sk_stream_wait_memory().
sock_orphan() sets SOCK_DEAD and sets sk_wq to NULL.

After the sleep the loop continues and does not test SOCK_DEAD. The
subsequent sk_set_bit() can dereference the NULL sk_wq. The tests of sk_err
and sk_shutdown do not always stop the sender. sock_error() clears sk_err,
and __tcp_close() can call tcp_disconnect(), which clears sk_shutdown. The
sender then adds data to the write queue of the dead socket, and
inet_sock_destruct() warns.

Leave the loop with -EPIPE when the socket is dead after the sleep. The
function already tests SOCK_DEAD before remove_wait_queue() for the same
reason. A caller that has the socket open never sees SOCK_DEAD.

Fixes: 4f738adba30a ("bpf: create tcp_bpf_ulp allowing BPF to monitor socket TX/RX data")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-9-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/stream.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/net/core/stream.c b/net/core/stream.c
index 2d748581862d0..5c4530449a8d0 100644
--- a/net/core/stream.c
+++ b/net/core/stream.c
@@ -150,7 +150,11 @@ int sk_stream_wait_memory(struct sock *sk, long *timeo_p)
 				    (sk_stream_memory_free(sk) && !vm_wait),
 				    &wait);
 		sk->sk_write_pending--;
-		if (ret < 0)
+		/*
+		 * A sender which sockmap has redirected to sk does not keep it
+		 * open. A dead socket has no sk_wq.
+		 */
+		if (ret < 0 || sock_flag(sk, SOCK_DEAD))
 			goto do_error;
 
 		if (vm_wait) {
-- 
2.53.0



