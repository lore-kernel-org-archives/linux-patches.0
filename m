Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917315;
	b=uSKmWk68mVSd0WjIw5D2vHVRZlNRiS5Olzn90UdVRUJSNNHeLcZqJ55NAPOVSrrekoqf
	 5oB5rq0kerDBlBuBUVT87B+fcuLI13WJ+YxZHdIHdqbKKP422xO1YXx0Gcj3L9EXZfQw5
	 tGpRURjIl8/Lu8hTbrj3YkbyTMgM9inn0eucP3D0VBI+VskIapGbnvg4bW4Rw5CRu/7iw
	 s/4xOA6WlNZFCyAW+odbugG7yRfug+QZDg5Typ4omNyEtY62HokytAANt3oQFp6YgisGv
	 hUw/QEeBzkhm1Yq5vEwRR7n8r34GKk2alOoQ80Nqj+EfiIABirRCZQ/X0a3dF+3Hu/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917315;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XAPJszqoiIrgZxwMPy8F0iRiJEk39E1bVsFv2lc+16g=;
	b=uy2k+CncZC4nBCB99lUWZM5ecZuty5m2QykuixS2VAEX9B4RjVJv80HvJjYY7MzLOJcx
	 W99FKtoxLqqR1cMBer27QJhoKWpcqUf1lGCv/AmmtcZQy5EwHWHL2aMgkqAcBezJExnU4
	 5Pm08CrmOxBe8Al62hdhm89c0g2HDIW1ezjNakI/qX+tPDSa9/0gpbJBOQq6LW7yYV7XZ
	 p3k5r09LsuivGZ+PVCNasZkadfDLEIkEFFr7QrDA+BCMA2+JREZVSdFJAxc1bQOAQ09iu
	 KK86esI0pR837y47Fin8AkEetbGOEjA4Pidit2x7fEXjv879rZev/4vCWmMr609UI8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zs1sP1p+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 666D3606A31D;
	Thu, 10 Dec 2026 15:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zs1sP1p+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6DE871F00936;
	Thu, 10 Dec 2026 15:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917315;
	bh=XAPJszqoiIrgZxwMPy8F0iRiJEk39E1bVsFv2lc+16g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zs1sP1p+1n1PeyebuQGUERb61oMWOwaUHRT17wCRLUCpo/JvNjQYR4OSic2eb7/3e
	 e3iBEFBMPynrrhWN9eos3r2qw6bV7CoQROsV7sr114al5RGnSLj4up1o+J946arp88
	 hm9peiT588HjYePr5GbPNoHWZf91lMrqjic874WE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kyuwon Cho <kyuwoncho18@gmail.com>,
	Tung Nguyen <tung.quang.nguyen@est.tech>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 147/443] tipc: compute the rekeying delay without wrapping
Date: Thu, 10 Dec 2026 14:35:50 +0100
Message-ID: <20261210134023.962555437@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
index dc2239b2cf852..47beca5b75b36 100644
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



