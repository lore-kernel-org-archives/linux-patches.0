Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438062;
	b=Mu99Cm3ioBAjL88iKjjKGmRErtDiVIngJpyBycwvZfOLfnP+HDTB5PBmTYsw4Q0Lz/Qh
	 G1y3ksayluq1O9PQvUz8X4v7a+nJGkRUGM6ShSNBMlLN/4yTZUZ3OLNcQZrDT9axIlm2m
	 H1mblrPBaoRtOx3S2YW8qEwxGikwtQAa6BeXsHL5ChP8P+TxGWj97oJ6jxjrwrydTI7zL
	 3e31WOAn8Pj+fw0IZcKzKTIym5XTDuTykEpJJSyMJbbHLgajyxuG9H5ffpr1sDlWIdbOm
	 P0lo8EzOobmUi83cX6kkGzGTzRFdAIabU1I4Ln9azhaoEOlPvF95snSQ32lLxTmbhkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438062;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nXo+sSmBigSvuDomt9/MUkltSlEbhWeJ8aEhBW7UP1A=;
	b=kT9bhMpGcRe3yoUGeUhE1AWZ2/+FVn5T/jVU1cDIF7NKFffZMaslkGlhubDZFOpPj71k
	 qtId4Xi62oIYtBHveaGyMXZe4MvnfpF64l2MghCX9AqJMMWXOlynmVE3w2D7i/qqso3sS
	 R0Z+GebUPwn47z3YrB2CLlftcKNfzhag+0PADjTsx0Yj/rQe7Na3HHRfmOxp2YGpWIGEo
	 puqMNtwhxdbqJkKVNVDXP5A56nliTVQYkUBravSH9kJVMcFUk9wAeKAkp0sAZayH1h254
	 Qf7+358eePn1qQxaKon67gJ2KS61NvQDkZiaQ88jwS6R1BQJQCXEkr6IwTqMjNC+vDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PQtMeI1E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 164B9606A31D;
	Wed, 16 Dec 2026 16:21:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PQtMeI1E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66E411F00936;
	Wed, 16 Dec 2026 16:21:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438061;
	bh=nXo+sSmBigSvuDomt9/MUkltSlEbhWeJ8aEhBW7UP1A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PQtMeI1Em6JEAnKm0puLOJJ0S33VJss4Ywuhd9J5S10c5GR4UPYcpvVdc+PffceeP
	 +jCh2DDCnaGzrpcukVg8GBok1J723P4DJoMvlQupbXuRHGhxsR3SKqD13Kf7NU8Ma9
	 D+X+/aoiBEcFkktdqXg4QwjunModCLlBtGCAU0Mw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Jiayuan Chen <jiayuan.chen@linux.dev>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 208/986] bpf, sockmap: Clear the redirect target before the sk_msg prog runs
Date: Wed, 16 Dec 2026 15:41:07 +0100
Message-ID: <20261216145334.456685212@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit e4c2fe0b9a6206420cc71e1ba4675238b43cb18f ]

bpf_msg_redirect_{map,hash}() store the target in msg->sk_redir, without a
reference. After the prog has run, sk_psock_msg_verdict() makes SK_PASS a
redirect if this field is set. But tcp_bpf_send_verdict() runs the prog
again on a cork, and on the rest of a partly sent message. Nothing clears
the field between runs. Thus SK_PASS without a new target is a redirect to
the old target. If that sock is already free, this is a use after free.

Clear msg->sk_redir before each run, as the skb verdict paths do with
skb_bpf_redirect_clear(). Only SK_PASS without a target changes. It now
sends the data on psock->sk. Then sendmsg() can return another value. A
redirect that applies to more bytes uses psock->sk_redir, with its own
reference. The counts msg->apply_bytes and msg->cork_bytes stay as today.

Fixes: e5cd3abcb31a ("bpf: sockmap, refactor sockmap routines to work with hashmap")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Reviewed-by: Jiayuan Chen <jiayuan.chen@linux.dev>
Link: https://patch.msgid.link/20261102072112.4160195-13-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index a40b1eb430f72..917a00f925686 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -937,6 +937,13 @@ int sk_psock_msg_verdict(struct sock *sk, struct sk_psock *psock,
 
 	sk_msg_compute_data_pointers(msg);
 	msg->sk = sk;
+	/*
+	 * The prog may have run on this sk_msg before: it is a cork, or the
+	 * rest of a message of which only a part was sent. The target of that
+	 * run is not the target of this run, and the sk_msg holds no reference
+	 * to it.
+	 */
+	msg->sk_redir = NULL;
 	ret = bpf_prog_run_pin_on_cpu(prog, msg);
 	msg->sk = NULL;
 	ret = sk_psock_map_verd(ret, msg->sk_redir);
-- 
2.53.0



