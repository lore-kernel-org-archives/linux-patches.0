Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910820;
	b=oJINlpd6ofsJSCRQ2g5mSCgLLC3LxK3OpKnzowKvVqPurkvRVIC4ZkW0dMD6J3EEZctB
	 I2cqh3XGAxKAztvyHC7GflZ2JJ3gHEMTu5hbegkC505FIb0RPKQnWUw28Fi+cXP+ScqPX
	 dCYMYTdtzFOD91xdoJSD8T4s5NC4x777ri1JI+cP5VndqmwkiXX6WsvD7F0FWdx744hW3
	 5BESe3In91EYMU4xHdyinjJhwS6Wmk3AeY64Lg2k/NDrivYzTuzw+tgaMucHAXvw3kfP2
	 Lp2ZMNByh5WPZSA6SJlB53APDvXkNq/UoPPaG9V2+xwwwVAYZuDqqV6ILrSS7InOKBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910820;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G9ggoeHsTqrZb6OdCU+jyQeqQmOZZnrAG0SkHj7jEcs=;
	b=0tk5iLpeoU4X8RqxgJmPIdKDXVLu44ZyRL3hoFb+ZRl3itj3u7gxghEF3jJDcu0d0Hp3
	 4BGELuevGIP0+ppbqpY53wgdXCJql9sgergxI8/WFQ2ITxv5lumGTIpNOE6KeMmB1YkNP
	 vpJIzvgn+7geyWt0B4jsFiTvxR3kNRnckYC5iaQ4xrRJlB0jRS901/9DCvMUwE6+Denom
	 HPuZVcFTReypSqag3OA2BbYfSfCzUO9yAUkgD4jdDGnEPVBOskem9J+jSTCjpul93Z0r8
	 GT5GdTU4eq6m4O+BAcoRvXYR3pB6+CbuvTRIJBiPyqpoAyGM0TfhweMp1xeNZ0D1hEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xh7F3cy5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D08A606A329;
	Thu, 10 Dec 2026 13:53:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xh7F3cy5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D06551F0092B;
	Thu, 10 Dec 2026 13:53:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910820;
	bh=G9ggoeHsTqrZb6OdCU+jyQeqQmOZZnrAG0SkHj7jEcs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xh7F3cy54fZdbWdJ6rgo3Fpip2KiVWWdpXSNTT7CgUa3CVye66QHAkXMSZ+6FG6xu
	 LrOZop7hpcz6R/9T8z3up4qYEtZodfdtVebQBZUxPwXfCVkNoc2wsyVAE3tlGhDS0s
	 8rmV9K9tXKvE234L+ae9Hagy0rJhEa6iOTDwwUdg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 249/509] tipc: compute the rekeying delay without wrapping
Date: Thu, 10 Dec 2026 14:36:36 +0100
Message-ID: <20261210134029.970873182@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Kyuwon Cho <kyuwoncho18@gmail.com>

[ Upstream commit e2fb9368a41662bc54624f9be87ea8989b109306 ]

tipc_crypto_rekeying_sched() converts the rekeying interval, given in
minutes, to milliseconds in 32 bits:

	delay = (now) ? 0 : tx->rekeying_intv * 60 * 1000;

TIPC_NLA_NODE_REKEYING accepts any u32, so intervals of 71583 minutes
and more wrap. An interval of 134217728 minutes gives a delay of 0. The
TX rekeying work then requeues itself without delay, and while its new
key waits for a peer to take it, each run goes straight back to the
requeue: a kworker spins until the key is flushed or the interval is
changed.

Compute the delay in jiffies in 64 bits and cap it at MAX_JIFFY_OFFSET,
the largest delay msecs_to_jiffies() returns.

Fixes: 23700da29b83 ("tipc: add automatic rekeying for encryption key")
Signed-off-by: Kyuwon Cho <kyuwoncho18@gmail.com>
Reviewed-by: Tung Nguyen <tung.quang.nguyen@est.tech>
Link: https://patch.msgid.link/179552107131.1345245.11261172891282782083@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/tipc/crypto.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/net/tipc/crypto.c b/net/tipc/crypto.c
index 4409bdb70fe98..ef08524ce2ca4 100644
--- a/net/tipc/crypto.c
+++ b/net/tipc/crypto.c
@@ -2417,8 +2417,9 @@ void tipc_crypto_rekeying_sched(struct tipc_crypto *tx, bool changed,
 	}
 
 	if (tx->rekeying_intv || now) {
-		delay = (now) ? 0 : tx->rekeying_intv * 60 * 1000;
-		queue_delayed_work(tx->wq, &tx->work, msecs_to_jiffies(delay));
+		delay = now ? 0 : min_t(u64, (u64)tx->rekeying_intv * 60 * HZ,
+					MAX_JIFFY_OFFSET);
+		queue_delayed_work(tx->wq, &tx->work, delay);
 	}
 }
 
-- 
2.53.0



