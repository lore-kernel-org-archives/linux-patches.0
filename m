Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914340;
	b=q/xFwBrCxtI6mKzS9kUKUyTNr9GgaI4dvR177+xxxPc+ll2iHBKptsnFK/INTd+qeUKQ
	 6YC8i21N7mqWKkX8fTP7EjvJh79jFjDJ2gf7kiVYboLUC3eJ62kUNZ1x0pcv9xaYCGr8C
	 y5NOH29JNhILnDwoUlxNehhndf+bV9MS4vrSr3AHTpFECOloj91t8T5dioVozaSXeTAkI
	 eipm0B7xmwgkvZgOtxOs/+wDKHqPlByVlkVa5cyK8YQYMPUW1hYyvxdjSaTozvTSjUmpc
	 FWHsPUAu+p7POotXBVLGhSJeIAwJn/PY9Ievzstr+qG6be1RBQAQVlN1CevZlBaxXmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914340;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4vV9XMtWorhdwELC8l0NPJ4ptO1A+qz2LYcYesb99do=;
	b=ZXRCp0WJKsJMWbJZk4K9t7u0x7ANXKwZjpDS8e9N+UZG4qEX9reB3WyIjVUeEgVG3bLQ
	 p/Q3jGZnLLELJ+h7foBjwWPcmKdj7n7feZ9WvO4hJ7meBu77ppPI7e2gbcb9RLyTZ1gkn
	 mhFzm6G4JAnIZp4ySJ/yL10PpR1ZR+UeWR44v+HR1EOzwpO0NCaYZ1ttyco0oXxz/XAgN
	 TBiBg/kDRAugEarq1fZNbxYSrYoxGceFSL0yu0m4ABQL/69CpJBJ5lVKU6ggtsgkBppYu
	 1G+zht51+h2KLSOOkSwened5y8Gzl6Gvf/SzLODF114/iyrClWYi5UIwEsn86sXWFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UH86PPud;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B5B4606A31A;
	Thu, 10 Dec 2026 14:52:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UH86PPud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90A1B1F0092B;
	Thu, 10 Dec 2026 14:52:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914340;
	bh=4vV9XMtWorhdwELC8l0NPJ4ptO1A+qz2LYcYesb99do=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UH86PPudJoHYqw43csWVlFY2xC8QETv44YMt7sjUSCDwJjLx0kiiYdY+an6KAyiib
	 NC/pyuLff5yTJ5K6d6GdTHhEnDb6OCIIaHXAyrBS7J9NpMKEnTNRi5eNqR8QiZuNFD
	 UW0j8jTiopE4HAPVBsUwF6uUAWXGF+pisHLyGy2E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 234/592] tipc: compute the rekeying delay without wrapping
Date: Thu, 10 Dec 2026 14:35:05 +0100
Message-ID: <20261210134038.409389495@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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



