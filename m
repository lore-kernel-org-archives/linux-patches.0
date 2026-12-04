Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383206;
	b=ydLyG6dkaMJxOERAX5nJLwiVMlutt+o+Nc1U8XBlhVodqm0JirkVocscK5+MEDYKBUUM
	 tpage9266Wim0vsGhtXpOgL/gk5uyqe3atK80v3GVLN+qxjHCtNePCNwRovoJvrtn6riz
	 G8MBO+g1NUFvnf6u1fpx6hrrc2NOmhMqfNPkIHStgp0GG7/12LdhCkMyyP+hwBNqZtOHb
	 yckM6+Ffha7mPamtuFBM0pfurZ2Ez6QXMlXqYQaoo7t7PxEGgCGXSmrizYzqKj9LrOss1
	 LVs03FQTmu+BJ8wZo0zMgHopfTl+KBRI84jVPLy0LztINghBQ9CauFEeo7qBhg0WHfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383206;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5zD8mYwVulKoMh5CRG5oukaAcj2peukmURRm48cY5Yc=;
	b=ywfVRRTBb6rU6fmOWc/GctIM1zYttLSOkaghx1hILKDHmP4UmWBUNQLFi/Zi7nvdCI/B
	 VF2OdewFoD0oWl73GbdaA7Jxzwx1ftWYnWWBdsBggOFOf/1FNba/Pevs7uQ+Jo1RUqrdQ
	 rB/4iYXziEVoeaRANOvFZbs7epolR5UgOpSTripYFbMJpb1KRJd9oQtpQQmBDFksKQXB4
	 LMiWR6HcsF1gaaxCsn3V7OBtkp7yyatG8Con+Ynbx12l6mf3z2A1Pv3k6Mz2vyml3ewzp
	 yUwA+8lsyng19B+LpQvMDKz47qln1yqSNOynEOwqRnEybF6KHKcdck9kmOKAjSnOVjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DsMLmnoI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D6FD606A322;
	Fri,  4 Dec 2026 11:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DsMLmnoI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC4CC1F000CE;
	Fri,  4 Dec 2026 11:20:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383206;
	bh=5zD8mYwVulKoMh5CRG5oukaAcj2peukmURRm48cY5Yc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DsMLmnoITz71a5jW54G0i4Ufe/Zj4sGUSYYpZucrqVNTr7UsSxSQ0rHrKLW11zUZe
	 cAxW7PrIGBsofy8nHD4Utd2TJrkDYms8eSiNvh7Ciek1qBZ3INydLvQKIrX4L4XfWS
	 73xaDonJwAexNi4oqHwnIT41B3Gh18hS1RPq04qg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kuniyuki Iwashima <kuniyu@amazon.com>,
	Ignat Korchagin <ignat@cloudflare.com>,
	Eric Dumazet <edumazet@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 090/555] net: warn, if pf->create does not clear sock->sk on error
Date: Fri,  4 Dec 2026 19:02:13 +0900
Message-ID: <20261204100610.538426137@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Ignat Korchagin <ignat@cloudflare.com>

[ Upstream commit 48156296a08c615a6baae514096c4b2e543d1157 ]

All pf->create implementations have been fixed now to clear sock->sk on
error, when they deallocate the allocated sk object.

Put a warning in place to make sure we don't break this promise in the
future.

Suggested-by: Kuniyuki Iwashima <kuniyu@amazon.com>
Signed-off-by: Ignat Korchagin <ignat@cloudflare.com>
Reviewed-by: Kuniyuki Iwashima <kuniyu@amazon.com>
Reviewed-by: Eric Dumazet <edumazet@google.com>
Link: https://patch.msgid.link/20241014153808.51894-9-ignat@cloudflare.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Stable-dep-of: 82052e5b5ec3 ("netfilter: nf_dup: preserve guard across NFQUEUE reinjection")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/socket.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/net/socket.c b/net/socket.c
index a143b8f577bd9..b63029bfdee92 100644
--- a/net/socket.c
+++ b/net/socket.c
@@ -1559,9 +1559,9 @@ int __sock_create(struct net *net, int family, int type, int protocol,
 	err = pf->create(net, sock, protocol, kern);
 	if (err < 0) {
 		/* ->create should release the allocated sock->sk object on error
-		 * but it may leave the dangling pointer
+		 * and make sure sock->sk is set to NULL to avoid use-after-free
 		 */
-		sock->sk = NULL;
+		DEBUG_NET_WARN_ON_ONCE(sock->sk);
 		goto out_module_put;
 	}
 
-- 
2.53.0



