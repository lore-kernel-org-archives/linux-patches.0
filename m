Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913158;
	b=Y8TGV5ADFNSsr6RMkbfznPTtQveIlTWtfiV1WSFAVfFD3pKZFsNEKBC+MUw1hcFV7994
	 qBW7pB00HwUQ4JjSRn6NxduO5vJN1bJuKO+xr7qwGFwPgGhCoM8Udl9gxCXwxbNKGXpfs
	 LX1M5RoDmY6tKsi4TIdkO5SJwNijGJxifuHJT9ak0j/Yzx7C0hgMi2K4myWNrXsFiGbGu
	 HgiBe9Yg1MGWpTJBgwcHbwqid7shtYEtaydpz3wPo/3DiRCnACwYtrtcXM4u81FEQB0dH
	 7M9KxUp5Lz0VfLCuy//pYEIt7hwYrFT4UsyFippdB8kGlkVgAg7+aUX5fZ2usQxF1WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913158;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nnaUCW7R2tevNjDfpr30x9bAz3BIeswP0F133yYaxEs=;
	b=sWRI58RQ4ACqS1Iw4p9Bf82mrrLbrA43yM/uSX0vMrPJnXtN75i8ToCM9Lvx2+4iFgDc
	 yZF2dYZCqlWuUx/jundyHE/7mREQNUl5+mhMcoerpdPgxvmEI2EexmmA3nOi49frUuHCQ
	 oXvG5nqCAKnHYqvOr9NihOuac5SsrOdIl975RkxGENUFj3RdDRrENmDiqrzZcou2CpXhN
	 q90Du3uH0RqDNHPbDKY8wxB3ccq2G70cJ7BuFPGnmhZMXAyiGrC6T/Eyyd0LrMyIx+b/U
	 1DvFQRpYgU55v3aSXiTjQPXlGdn/nTbK3hcXXdHElPQ6dy566F+FEOis6cif0QOscow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1xWNGoGi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87DAF606A31D;
	Thu, 10 Dec 2026 14:32:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1xWNGoGi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D31371F0092B;
	Thu, 10 Dec 2026 14:32:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913158;
	bh=nnaUCW7R2tevNjDfpr30x9bAz3BIeswP0F133yYaxEs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1xWNGoGihTCHtwn0TpKunfv3dTtxayaULN44I6eF/IDR705/FNcuMv9P58L7UO42e
	 RuLUmm+OTHzE0azLIsL2e7JOY4ItNwOBMqVtLEsGoO6EKRwjnZrkPUeeiaQuAvly3E
	 iPJ0NxENrDzqJhXy7DngTeIa+T26zCqPJmAMf//s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 414/588] bpf, sockmap: Keep the parser and sk_data_ready in sync
Date: Thu, 10 Dec 2026 14:38:06 +0100
Message-ID: <20261210134042.496624121@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

[ Upstream commit b3a433f20f0a247cb2c4664b6e1400253287da63 ]

sk_psock_strp_data_ready() takes the psock that the socket has at the
call. An update from a program does not wait for the owner of the
socket, so that is not always the psock that has set the callback, and
it may have no parser. strp_data_ready() dereferences a NULL strp->sk
then. Look at SK_PSOCK_RX_STRP_ENABLED, it is set under
sk_callback_lock. The event is dropped, as it is when the socket has no
psock.

A socket can be in a map with a verdict program and not have it, the
program was attached after the update. Another map can start the parser
then. The delete from the first map restores sk_data_ready and nobody
stops the parser:

  WARNING: net/strparser/strparser.c:451 at strp_done+0xef/0x130

Stop the parser when its callback goes away. The psock can outlive the
stop, and a later update must not run strp_init() on works that are
still pending. Start the stopped parser again instead.

Fixes: 0126240f448d ("bpf: sockmap: Allow update from BPF")
Fixes: ef5659280eb1 ("bpf, sockmap: Allow skipping sk_skb parser program")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-45-alexei.starovoitov@gmail.com
[ sashal: Adapted the sock_map_del_link() change to the existing strp_stop/verdict_stop structure, and put the sk_psock_strp_data_ready() guard in the non-TLS else branch. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/core/skmsg.c    | 12 +++++++++---
 net/core/sock_map.c |  3 ++-
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/net/core/skmsg.c b/net/core/skmsg.c
index 04cd168f919bb..5a978dd68520d 100644
--- a/net/core/skmsg.c
+++ b/net/core/skmsg.c
@@ -1179,7 +1179,9 @@ static void sk_psock_strp_data_ready(struct sock *sk)
 			psock->saved_data_ready(sk);
 		} else {
 			read_lock_bh(&sk->sk_callback_lock);
-			strp_data_ready(&psock->strp);
+			/* This psock may be not the one that has set the callback */
+			if (likely(sk_psock_test_state(psock, SK_PSOCK_RX_STRP_ENABLED)))
+				strp_data_ready(&psock->strp);
 			read_unlock_bh(&sk->sk_callback_lock);
 		}
 	}
@@ -1188,7 +1190,7 @@ static void sk_psock_strp_data_ready(struct sock *sk)
 
 int sk_psock_init_strp(struct sock *sk, struct sk_psock *psock)
 {
-	int ret;
+	int ret = 0;
 
 	static const struct strp_callbacks cb = {
 		.rcv_msg	= sk_psock_strp_read,
@@ -1196,7 +1198,11 @@ int sk_psock_init_strp(struct sock *sk, struct sk_psock *psock)
 		.parse_msg	= sk_psock_strp_parse,
 	};
 
-	ret = strp_init(&psock->strp, sk, &cb);
+	/* A stopped parser keeps its works and its skb until strp_done() */
+	if (sk_psock_test_state(psock, SK_PSOCK_RX_STRP_ENABLED))
+		psock->strp.stopped = 0;
+	else
+		ret = strp_init(&psock->strp, sk, &cb);
 	if (!ret)
 		sk_psock_set_state(psock, SK_PSOCK_RX_STRP_ENABLED);
 
diff --git a/net/core/sock_map.c b/net/core/sock_map.c
index ebe8e166b6a73..bee9caf41508b 100644
--- a/net/core/sock_map.c
+++ b/net/core/sock_map.c
@@ -166,7 +166,8 @@ static void sock_map_del_link(struct sock *sk,
 	spin_unlock_bh(&psock->link_lock);
 	if (strp_stop || verdict_stop) {
 		write_lock_bh(&sk->sk_callback_lock);
-		if (strp_stop)
+		/* The parser can be from another map, it loses sk_data_ready too */
+		if (strp_stop || psock->progs.stream_parser)
 			sk_psock_stop_strp(sk, psock);
 		if (verdict_stop)
 			sk_psock_stop_verdict(sk, psock);
-- 
2.53.0



