Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388026;
	b=abBfm23xY5zCuBboyPkaWmv7fN5RPYYmuso3IvEZz2ft1sXCpr1P6sabQtobtViOs45Q
	 56/NuB3k7ctxIY1/YY46XnMfKbtzUBXVJlVhEjADiAXew1iS5HPr+2OX8CZvkmx3pNpWg
	 XQzVIthKos3P1nuzYulWTWCEInvdC1WurmGMCnuCJI7kcQLzcPHW940i5WrJYoJKOsVCl
	 JlwhLe67dEPcUpoyXdGm0EA2bCe9qIVSMMa08osvfCSsrr+zTsfwzJwmMUiXBuSu51ZkP
	 tW1zghcoNoRa55mA4JyILOIbxPN0c2Ah0k86uvR3hArcw7NGTXilXaZVe11iNBujY7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=AoCE57YrW3zvfsdL0yTURgdBSe1QR7GZEQnbHVzMMTY=;
	b=RBlUTIvL0BYh/cLN8opK31pzndpolfXSfZWdKn2qicxCBUXt5XsSN6jhVQWlJlB1Mkxl
	 oy9e0u8tbqVhxsF45SK2iqTZqc/EM0MbBs9hrEjNzuK4yHnOZwn2Awvu3/xhpXLw29cC/
	 2i9a5RPfuQAeSHFfPs8Mstv2RUAdtarScEUVcHGYy/REtb206AzYmnVy82BO+yqhFZMT5
	 5EvDY8PNyvTCIfhgqm1Lc1JKg0blSiAjmJ+v8pX73MMe38USQgrBPrbOCO6D9ji+voxGt
	 YdZKYdHh0qIjWNrd+RDLZqUr4+1XoRccV1q6by8HTwnnLTSixGFAsLSC6R0TCakY3oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FVovk19e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E49B606A322;
	Fri,  4 Dec 2026 12:40:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FVovk19e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC6F21F000C2;
	Fri,  4 Dec 2026 12:40:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388026;
	bh=AoCE57YrW3zvfsdL0yTURgdBSe1QR7GZEQnbHVzMMTY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FVovk19eUhKJRl7E4mf+3VJBUOVkqHiJS6+ndiHL2DKyxMuzDXy3n/Jsc082FbtZw
	 Qepu7gNzM+usWhsosIXatW2n9pjf+An2J7ikOG93lqo+/Ykt08Fxf3ofEqFbPzgIZz
	 ThUUqG1TTekxwjbl8YaKttHjYWrSp+5dogx036FA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chuck Lever <cel@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0449/1059] tls: Honor O_NONBLOCK in tls_sw_splice_read()
Date: Fri,  4 Dec 2026 18:59:40 +0900
Message-ID: <20261204100655.927765744@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Chuck Lever <cel@kernel.org>

[ Upstream commit 78ded647d43e335891f981f68c5992a2e763cfcc ]

tls_sw_splice_read() takes its blocking behavior from
SPLICE_F_NONBLOCK alone. When splicing from a socket to a pipe,
do_splice() sets that flag from the pipe's O_NONBLOCK, not the
socket's. On a nonblocking socket, a splice(2) call without
SPLICE_F_NONBLOCK therefore sleeps in tls_rx_rec_wait() until a
record arrives. tcp_splice_read() instead reads sock->file->f_flags
and returns -EAGAIN.

Polling first does not avoid the sleep once tls_sw_splice_read()
consumes zero-length records, as it does after a later patch in this
series. tls_sw_sock_is_readable() reports the socket readable while
any record sits on rx_list, including a zero-length record that
delivers no bytes to the pipe. For TLS 1.3 the strparser announces a
record before decryption, when its plaintext length is still unknown,
so the readiness test cannot screen such a record out. A splice that
consumes the record and waits for the next stalls every connection
an event loop multiplexes.

An LLM audit of the TLS read paths found this defect.

Treat the socket's O_NONBLOCK as nonblocking too. A caller that
sets O_NONBLOCK on the socket and splices without SPLICE_F_NONBLOCK
now gets -EAGAIN where the splice blocked before. sendfile(2) from
a TLS socket changes the same way, because do_sendfile() leaves the
input file's O_NONBLOCK out of the splice flags. Both now behave as
they do on a plain TCP socket.

Fixes: c46234ebb4d1 ("tls: RX path for ktls")
Signed-off-by: Chuck Lever <cel@kernel.org>
Link: https://patch.msgid.link/20261027015215.605919-2-kuba@kernel.org
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Changed the tls_rx_rec_wait() call to the older (sk, psock, nonblock, released) signature, passing nonblock as the third argument in place of flags & SPLICE_F_NONBLOCK. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tls/tls_sw.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/net/tls/tls_sw.c b/net/tls/tls_sw.c
index 6354cb42cbe13..12dcafd4b6b5a 100644
--- a/net/tls/tls_sw.c
+++ b/net/tls/tls_sw.c
@@ -2353,10 +2353,14 @@ ssize_t tls_sw_splice_read(struct socket *sock,  loff_t *ppos,
 	struct tls_msg *tlm;
 	struct sk_buff *skb;
 	ssize_t copied = 0;
+	bool nonblock;
 	int chunk;
 	int err;
 
-	err = tls_rx_reader_lock(sk, ctx, flags & SPLICE_F_NONBLOCK);
+	nonblock = flags & SPLICE_F_NONBLOCK ||
+		   sock->file->f_flags & O_NONBLOCK;
+
+	err = tls_rx_reader_lock(sk, ctx, nonblock);
 	if (err < 0)
 		return err;
 
@@ -2370,8 +2374,7 @@ ssize_t tls_sw_splice_read(struct socket *sock,  loff_t *ppos,
 	} else {
 		struct tls_decrypt_arg darg;
 
-		err = tls_rx_rec_wait(sk, NULL, flags & SPLICE_F_NONBLOCK,
-				      true);
+		err = tls_rx_rec_wait(sk, NULL, nonblock, true);
 		if (err <= 0)
 			goto splice_read_end;
 
-- 
2.53.0



