Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442830;
	b=jkfFfZ5nsjbBL5B/gI/qtSW4/QtJtyHNQTECAxyuSrUe+ziXnXw0KV8NLf7MzYAgL9/8
	 xo0HVZySEzGbOPxXFnU3R5VMxllxZSAuvEJqSdD4ZGNugv94HfhrKjGTibetFVaYzSBBW
	 r2rC8kgv893m0CcxzXvzYgg35w+VLoNE05PUEoosKAJxarM31BnthxGbx6x/HWqOfp6v1
	 b0BKetQfBM23rekDwohzejJFs+bSN8l9WQzRgw5B9iJSgnCmy3fFWkUKFKKudO4benBCB
	 5q408XTBK+qxATvqi2bECfHCb3RJB5CX2CTOen8180SalJKcJXQF3K/RxU3p9383kCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442830;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c4DPJ+KHPQz1MgjC5bXbrHljJDpYbzZjM0op9E71YtU=;
	b=XCSHToIVP/oDV5OF5lyxUwlTdnOzhwkQBs6ZglkjSwd0LeXDsbSuu4eBKp7T1AYZNMHX
	 RUZ2qmUbgNVct4BufRSh0jcSKM/VUSRRPxvg1lo+bBgcH14aVi0dwahzRGXW+ZVyWnGeD
	 +hH69plOGpG8emYqXugGYczp6U+yzvp82JHgLyZmNa7hmollX/b0IOShVPjkpKYHS80bY
	 snuWJNA4a86VDEkh3IBaM9K9h88q2SwShUZm6ysqU2iN91xKxRaZWEsq+CQE4po94xoNu
	 4KKwj8OtnUqma7iJCWpSrGJylO7lMhV/pVjt6WvRO9TpAtpYot66xDf6L7y5nXUkT0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vptwvHd7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7AF0606A31D;
	Wed, 16 Dec 2026 17:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vptwvHd7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00E411F0156D;
	Wed, 16 Dec 2026 17:40:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442830;
	bh=c4DPJ+KHPQz1MgjC5bXbrHljJDpYbzZjM0op9E71YtU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vptwvHd7b0jWh7KCnut32X4Y6Ht8c7O6vvi9qR0azOsqHlRrE5fNZZy7VJO2x1926
	 4krMg5eMJII16scoRpgbK15aKIJapzEDTdhnKHz5TQsQ8EVZayIWiGyquFUC72w3+r
	 AyIGYRcCObnI66p3KqjgMpUdwuFiXI0H+B4G1CNA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 176/631] bpf, sockmap: Dont copy 0 bytes into a full cork
Date: Wed, 16 Dec 2026 15:45:52 +0100
Message-ID: <20261216145258.831492859@linuxfoundation.org>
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
index f1306583384d2..585269e2dff91 100644
--- a/net/ipv4/tcp_bpf.c
+++ b/net/ipv4/tcp_bpf.c
@@ -618,8 +618,15 @@ static int tcp_bpf_sendmsg(struct sock *sk, struct msghdr *msg, size_t size)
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
 			goto out_err;
-- 
2.53.0



