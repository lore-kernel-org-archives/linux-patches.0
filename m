Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444635;
	b=yaliCV5RvtPlYGvE9ivuo09R2Y3FU6dkklYbTUutPxomI+uwj2ADUzE26e59Rk2KRV3H
	 mrXqetQR+9nW2i/uhB0Vt05ieSlz/NXhch2EIjIXcLyHWa8nGgtNvRQeHoKS57xByi6NN
	 PJI2sTmYtMuoTJtOaXDErh03/+bxl2IAkuR3UDueSxaT4vCIiqKEw/C7uxkWhF8Gw41KW
	 4hhgEkigGInsbJvKnTZzfFiPF7JbE5J/PTAVXNiuf3EDAImvfruJwkG8qZnK7ElyYC6BD
	 H/EVc45kEenO10imgH+rm1gej9l7QOXuhTIMIeMhBNBGESx2IPmFKhUdc5PoD1RvP7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HMkaHPbd5iSax2wAPlvqYBcVY1b0kYt+14RI4c2/wFQ=;
	b=mU+y/FyS0bjC1xUH8B/7SpBEcz4FDFNgKMyL/naxebPaYmIZukGC9ERRWLFNyE0E7asV
	 peEZXj/cJM658ldWe7KwxwyPZx1Bavxz9Id0sPBVztiWWz8B8kWFdkcWCmINOZiCM8D5o
	 dmBZrJhF42Jrit0JiqjZDj8jmofqsYYHmlfVXr9nLLGuMsW2iD17p371yKaDOb9WMM7Jt
	 8TlDJgElyU5S5AE7noXnYAIuSP/PTYjN9h5E5/dP87Qs0MWM01bK0uJO10pJ4HrH944Fq
	 UkcGF5IluTunxuQ9yPpb+Z3eXOONiqrZp+94V6Pq8DUsGE7sec9DdsjWVOHy1r+i6Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQ5CJ7AA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F41C606A336;
	Wed, 16 Dec 2026 18:10:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=OQ5CJ7AA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B89B21F00936;
	Wed, 16 Dec 2026 18:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444635;
	bh=HMkaHPbd5iSax2wAPlvqYBcVY1b0kYt+14RI4c2/wFQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OQ5CJ7AAL2OKAsMUIp1U6WnxGNc0ZNPtVzaET91GrXTjn4QkmE1LvitgZ9uDxRpDk
	 +f+Deft/XmJW+aOk5KCyzEE3imQ8Z4FxSq9qb/devcGQahogoAliRDhGppEZdOsSPV
	 IsGS8xCznJuWkxmJuAHhY287oYSSw0eBqSug7m4E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 161/540] net: Leave sk_stream_wait_memory() once the socket is dead
Date: Wed, 16 Dec 2026 15:46:58 +0100
Message-ID: <20261216145250.602509213@linuxfoundation.org>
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
index 30e7deff4c551..f2b68c3a7a457 100644
--- a/net/core/stream.c
+++ b/net/core/stream.c
@@ -147,7 +147,11 @@ int sk_stream_wait_memory(struct sock *sk, long *timeo_p)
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



