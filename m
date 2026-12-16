Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433460;
	b=OH93go5P0bQ/KLReecHaNz6+GtNgrI0ULUc5OzAV1JnrDsCtXsRGWJvdOII5pex9nW1q
	 moMKtETG5BGgpliGPQY2m/BzFEpyHmE54/juQdAYWm3p9+Gi4AUZ2ZXGBMh6Z/oFjLiSW
	 4WVIaP5JPYLBN2a/o6mszpIn1ACUQlfNkGrsOgcApmCjdESGA8Byy1XrXqrhu+LJHVYL2
	 2vouXoTGczrRFl6lGyVvBVGYjL0P2w+7LaSQgIOjW3jhiHRWstNWqF6fH0YnKl+QQFexB
	 GBUdIbpmmabG+A/+OT8aiSaICFDk8xsExE511DaIp+21s5kZh4LqeKIgvgP4OjYrpbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433460;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=tCFGS5T/35kSBRmWIY2BJSNJSyRbbesJ5lXBmZrR1L4=;
	b=RI5jaT7UAr164kJTlD39zEBZKm5yysNUbZqnBI8Su6Xf/kKsesGZIKtHYfT75RiZX8Sc
	 XexjBqwzXbcHExdO3mULJu6S7a5QPV/2yo3Ny0ZyHm3pSmNHvYZfOPTYR521WD56iYp1C
	 zevLB3vhSH2knM4z5W6wsdtN+rbR6oJDoWWn72xuHEeeADBfGCykoJhbwZpxBshajn8p1
	 vFS1pSBxnbIeH8ynz2wywmNF6648WDMjvS5k4Hse2ddS4IJbIOkPIcjsiTlczu4r4l+ct
	 OgSgJB+Dz0qUMGAflIZuPQnGI51foWcvKV/i6zwRYuSOlU33eh6CYMDeVBBKHTjn4TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="fClFKZ/r";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23617606A320;
	Wed, 16 Dec 2026 15:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fClFKZ/r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7427D1F00936;
	Wed, 16 Dec 2026 15:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433460;
	bh=tCFGS5T/35kSBRmWIY2BJSNJSyRbbesJ5lXBmZrR1L4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fClFKZ/r5yMSD76gLeZ4jmhYO9BanjH+pFENXQ4zEbx4M9hx0TjuoB6NkebcM2zhP
	 r9yqcK1/rfcKxGM6G8fhCgcc7rxhvGEXdq4ce1WufWJzLxDkJIXazQ7wtxLRlPLKEH
	 wF1ahc2Ko7+7r07Uiz+iW81bi7ka/lzlt5ucUyMQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0213/1124] bpf, sockmap: Dont copy 0 bytes into a full cork
Date: Wed, 16 Dec 2026 15:39:14 +0100
Message-ID: <20261216145347.856495625@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit a912358996f8f9ac16690c358b05bbcfc59f7666 ]

psock->cork is a ring. sk_msg_memcopy_from_iter() writes at sg.curr.
sk_msg_alloc() adds room at sg.end, where a full ring has a spare element.

When only a part of the data fits, tcp_bpf_sendmsg() copies this part and
flushes the cork. If nothing fits, it copies 0 bytes. This copy writes
nothing, but it moves sg.curr to sg.end and returns -ENOSPC. Thus sendmsg()
fails without a flush. sg.curr stays at sg.end, and from there a copy moves
it past the spare element. Then a copy can skip the first new element, and
the peer gets memory that nobody wrote.

Skip the copy when sk_msg_alloc() adds nothing, as tls_sw_sendmsg_locked()
does. This pass of the loop flushes the cork. The flush empties the element
at sg.curr, thus the copy in the next pass starts at the first new element.
Now sendmsg() on a full cork does not fail with ENOSPC. The prog runs on
less data than it wants to cork, as it does when a part fits.

The first Fixes tag is for the -ENOSPC without a flush. The commit in the
second tag added the spare element. Since then sg.curr can move past it.

Fixes: 604326b41a6f ("bpf, sockmap: convert to generic sk_msg interface")
Fixes: 031097d9e079 ("net: skmsg: fix TLS 1.3 crash with full sk_msg")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-12-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/tcp_bpf.c | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/tcp_bpf.c b/net/ipv4/tcp_bpf.c
index 7d89d74d43497..68002d68afe32 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -622,8 +622,15 @@ static int tcp_bpf_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
 			copy = msg_tx->sg.size - osize;
 		}
 
-		ret = sk_msg_memcopy_from_iter(sk, &msg->msg_iter, msg_tx,
-					       copy);
+		/*
+		 * copy is 0 if the ring of the cork was full already and its
+		 * last element could not be extended. Flush the cork below,
+		 * and let the next pass take the data.
+		 */
+		ret = 0;
+		if (copy)
+			ret = sk_msg_memcopy_from_iter(sk, &msg->msg_iter,
+						       msg_tx, copy);
 		if (ret < 0) {
 			sk_msg_trim(sk, msg_tx, osize);
 			err = ret;
-- 
2.53.0



