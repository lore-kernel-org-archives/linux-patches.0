Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912237;
	b=YtT+Pc6tkYHZJJXvhVzcJMTWa4GaAlhHnliD0ZZcviQNk17ugDuvEIwVdz0joU1PBwps
	 XZQbRhoMU8Ggv3l75O87LaQgp4n3g34LV/MwTJ7Stti4cKQY+6VPkWzPNS5HFgEQchKr/
	 7O2N+iZTzh1KNHyHjACwEbBW1DGMRAM4Wq3huBSyjrCA+VLqv8siafvPkZyBRk1WurATv
	 31h9XoAKpfQletgSa9rtPS6DfRdFlk6COpwW5szJWP3qpgp38aQqt9WyrwFHVbKt2vgSz
	 zEqgJ34iyVSvuohltQWgO+w90usrHF2qgJQAa3qbZdYtENrQsG+zQxuGkbMJFF2nJmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912237;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ccgJIpRerdZySfll47UWXy+P6rjGDvvoku7GWwFxKtE=;
	b=hDWZpZv72MjDYlNN/GB2+wb1TefBbnWHM5/EGm9MNd8n0HqSiDauXAEkSgwCBT006dT/
	 SYy0+bOFJU5QJyGUGf2JmpklVdl1seJ9F8bjdRlzHpbTJHemuU4XkaV3Au0zxmeX0btZC
	 t68EiqTwiAICut+w6rIajx/ZsZZvdoXEOVXpW7gQJoVzcTKguEkctxnweV1VpNxg6u7G9
	 BbY766NvxLPg2d+V4JFlKFN3nTS1o0d7vHxmLRZJMRdBjorWjvtSwkNMXWfezMjepSh+l
	 Qls18MlQPwlLyygZNIKRDTo/P+fN3UkBUyE5a5BordDt872D7X8n6O4iS7720ybDDgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HheYcoe9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34428606A31D;
	Thu, 10 Dec 2026 14:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HheYcoe9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41B561F00936;
	Thu, 10 Dec 2026 14:17:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912236;
	bh=ccgJIpRerdZySfll47UWXy+P6rjGDvvoku7GWwFxKtE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HheYcoe9NGMSGRmr316tmOMP8K249gfA+hMTuZG4SqXrHfDjbrge7bGNiH8PIYvWA
	 UHE4/16M8sm7ethEu5JM5xhClUrijwbuSIezMCHCeJ+q1TtUXVi4GdYiG2aTnVzuPA
	 g1GIhfRUC+BxU0CjMe1r/fpsVVEY9vS5djzdbRsA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 226/588] tipc: compute the rekeying delay without wrapping
Date: Thu, 10 Dec 2026 14:34:58 +0100
Message-ID: <20261210134037.900044070@linuxfoundation.org>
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
index b450802936aa8..d9e0e14aef935 100644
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



