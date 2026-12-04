Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385873;
	b=q5Puzn3ZtaiwqPZouub53k8+AM6ZO8HWHVhVbCvL1h9TJN3aQ0ER5aWeE7nhwGdsJWqJ
	 wY9wLsqafMk9fsdJ0tezOe0BmvtZEKpol61zSgLIeECc6Z6ed3+QtBa0zdv4HT+8zJhSJ
	 wKf59fHvmnVsFC5J0KuvR1DK2tGgAioZwfzCfiRHhA7jK3KavevjLoM/OBPm02u3iqGAd
	 l9fZBQB5se0GmQu7s1nnEqrGYnKXB348+qviQk3nnkRbuRZ/9TjmKAaQdIyyIizbEsMPq
	 wgmfFmxszzl0ncPARDZI7Z9L8aGnZR5AhxRoJqjzm69pR9I1HB5h0jVtGl/0UR9LU9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qDEykFMjJag+dnFS93+ft+V3aXrLsrCjCxOK6SHKif4=;
	b=5tcm3r+ojgNYiV5G2s3vvt5LLIxfOea1DEyhj7TFIb5Y4cekDB6nAgL1b5mjQJa1ssa0
	 e1flBN6OhwChH3NFlyGufLy5kr/vELm6IMl2GwJ0esYdJBIGStTf/cpLwl0ZDSthB2Zw6
	 e8ro5aaEU9ElPU04nckfwZ4QE/b4wcW9WlL4ptjQnXvuf3aoLCZO1QZLyY3hMC+Mkj7Po
	 i0+5lBWbuUKoK776e5sXz9uq4LoUmIDkM+RamPxPQljF8YjpzqcBf6UWvwZtAk0/UwThJ
	 ARX6fCClOSEHm0ZtArbZT2Bf7TAc1IdFqGNhXD3C0r3Yc+EwaCsTbMH7kLJqL+qWj4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mU1IOrWf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D01A606A32F;
	Fri,  4 Dec 2026 12:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mU1IOrWf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9DCBB1F000C2;
	Fri,  4 Dec 2026 12:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385873;
	bh=qDEykFMjJag+dnFS93+ft+V3aXrLsrCjCxOK6SHKif4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mU1IOrWfORzAfVdIvpBOYxRsyw34eP5R3cYI1SlIhc5tfXkgiglZpNWg/mVugSf80
	 Dug8cc4wC3KL9HdlCeKTYFjcbgDy3ve6EfTNj7DhjoK+A1Orl4TSSWeGMrbbJBVhJx
	 5YEkpw5Z8+eCYlqS8dNpUDkWoRwU4QIjJDFy/ryY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Daniel Zahka <daniel.zahka@gmail.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	"Matthieu Baerts (NGI0)" <matttbe@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0729/1167] tcp: Set unhashed_state in inet_twsk_hashdance_schedule().
Date: Fri,  4 Dec 2026 19:02:36 +0900
Message-ID: <20261204100721.062465592@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

[ Upstream commit 404381b4f1053a271a85679cc76a543b10ae043e ]

inet_unhash() sets inet_csk(sk)->unhashed_state only when the
socket is hashed because tcp_set_state(sk, TCP_CLOSE) could be
called multiple times, e.g. tcp_abort() calls it directly and
tcp_done_with_error().

However, inet_twsk_hashdance_schedule() also unhashes a socket
when replacing it with twsk, allowing the socket to bypass
checks for inet_csk(sk)->unhashed_state.

Let's update inet_csk(sk)->unhashed_state there as well.

Fixes: 8cc3aef0cb19 ("tcp: Do not allow buggy transitions between ehash and lhash2.")
Reported-by: Daniel Zahka <daniel.zahka@gmail.com>
Closes: https://lore.kernel.org/netdev/DLHLRA8GVI5B.2Q1IRQG5BVJNZ@gmail.com/
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Reviewed-by: Daniel Zahka <daniel.zahka@gmail.com>
Reviewed-by: Matthieu Baerts (NGI0) <matttbe@kernel.org>
Link: https://patch.msgid.link/20260917191554.1600494-1-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
[ sashal: Kept the existing ehead declaration that this older inet_twsk_hashdance() still has, and applied the unhashed_state assignment and icsk/inet reordering around it. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/ipv4/inet_timewait_sock.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/ipv4/inet_timewait_sock.c b/net/ipv4/inet_timewait_sock.c
index fff53144250c5..79d04f14e0edf 100644
--- a/net/ipv4/inet_timewait_sock.c
+++ b/net/ipv4/inet_timewait_sock.c
@@ -114,11 +114,13 @@ static void inet_twsk_add_bind2_node(struct inet_timewait_sock *tw,
 void inet_twsk_hashdance(struct inet_timewait_sock *tw, struct sock *sk,
 			   struct inet_hashinfo *hashinfo)
 {
-	const struct inet_sock *inet = inet_sk(sk);
-	const struct inet_connection_sock *icsk = inet_csk(sk);
 	struct inet_ehash_bucket *ehead = inet_ehash_bucket(hashinfo, sk->sk_hash);
 	spinlock_t *lock = inet_ehash_lockp(hashinfo, sk->sk_hash);
+	struct inet_connection_sock *icsk = inet_csk(sk);
 	struct inet_bind_hashbucket *bhead, *bhead2;
+	const struct inet_sock *inet = inet_sk(sk);
+
+	icsk->unhashed_state = sk->sk_state;
 
 	/* Step 1: Put TW into bind hash. Original socket stays there too.
 	   Note, that any socket with inet->num != 0 MUST be bound in
-- 
2.53.0



