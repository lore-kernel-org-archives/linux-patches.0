Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915993;
	b=WkhdpJP8CSo6JGK1two8blECx90FnyVJcTrY3FiqESyfnH9pknubpoqJp3aeKAKchhX1
	 k1vRA7ur+AwvKeA8Skq4PAb8XEPOXKATMbpmRW5zQXT7WAKo0xUy6fn/K68Ai+WUnF2cn
	 bzL9U14YymsqbO0nY0/NGn2P6xXQdQ9C9wJ1BaofRnPQiC/J0JCNP9FaLg5xMdeqOk0bM
	 Bhk1shwLtTYcNIn8JCk5PrzrhPCI/V69ZZQKTgxcfibZkQ2rzKhb4JyrMj+8hz2iFM7E9
	 ZCHfuYVQflyQM7hht+jVYEVqFPs3P8sWewohsg2VMJBFTanzYibeyIP7caHeZASV8ew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B1Bap4CVHx9iIkX0JBge+91H3PGFUfun7X7g/KeYq0o=;
	b=W28TS39DkK8IYAbazmI4QThU7luAwkx3ZGCInm2PEiIkEcHC/T77UQ/91wn2KjEAoG1b
	 HhJqYb5K4Mk8s3LZlZXA+2nTh4aGtFKiJn3tJ5sZxkCTuvrfO90KfErhmmVNFHpJUvP0/
	 VMpGsyWMeHZYG3xEvzhwZq/n8mGSQih6baGt2pb0MFx+anp6UAYmNBEvJVpMC2uAzYOoE
	 3PmhaAJ0++FGViQWFgGED3jTAunE0py4MpEiKpLI/YBBCKeibKO2WGYH+BSb5M0gcfnom
	 8L+QPzWpBu0ZIcFvUsPNzefUEHeunuCY6hzNK0TrElCeEAcIPEyuO6Ig+s5MttZqclw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2axA4Pf4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0291606A31A;
	Thu, 10 Dec 2026 15:19:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2axA4Pf4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B8C61F0092B;
	Thu, 10 Dec 2026 15:19:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915992;
	bh=B1Bap4CVHx9iIkX0JBge+91H3PGFUfun7X7g/KeYq0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2axA4Pf4vEx5kmsascQ/+o0fffUU2TNDsHpI88meshrCdWmRHcWXJSvctJ7XQnb8z
	 Vp8AUBCJqExTtqU6Zy8K1klfEeJb98Qj5i3QgHn9Nynpo8D9qZuZVpkZv87VycTStk
	 xnywR/hLjj8xGQSxC5GRYPOUQjmtBij0QzyMrEgs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 187/502] tipc: compute the rekeying delay without wrapping
Date: Thu, 10 Dec 2026 14:35:35 +0100
Message-ID: <20261210134028.161875663@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
index 9c3ef67eb5f41..e83a40301940b 100644
--- a/net/tipc/crypto.c
+++ b/net/tipc/crypto.c
@@ -2426,8 +2426,9 @@ void tipc_crypto_rekeying_sched(struct tipc_crypto *tx, bool changed,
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



