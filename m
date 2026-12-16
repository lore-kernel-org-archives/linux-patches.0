Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443585;
	b=eQ9FlSyNbbij8T7mJaanSezCa6HLhWjOIR5E/7CwQqdvdyPTssRu3nxHGE1v6hHvyXoh
	 REojMqm2biFt4RyyTR8WOGrhD5F7Eai+09/qGVF9fkAwIbLU3ZTb2gTpdu45CQNNpq5KJ
	 8A8B9Qg5N3uyNLZGwkwGSzm34sHhfQH/yOJ33NZ63NVUrSz5uX3twS2mg/pJmgrBvMT6t
	 ti/0tlPGorjDMMW+NM5rRBw4ZXOoaLjHk1554LTJ0mUjs9ARqfpIHF8Md0uuhRAgBSlw2
	 XYrL3u3UeghTmVLYpL2D6IKCFcKBKA1CMB9h41mXkCFvtUIQAIXSu/3BR+JY5hlln+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443585;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jsnJtomwcmmNHk5tf7Z+eiQ8mujWmMR8GZClRzWUb8g=;
	b=25x/oaHaqaDkqk/cy0FOco3UkdpM6DC7eTiNd4kyOyK7t8uscqj6Jo0462RyeZw06QfT
	 UnNrxQQFEDtpFcr4MyXimNFT98MlslOteRFQRMApLPIWE5lDZ4CepUY7smW+PgE0/M7/t
	 l5L4ze1YPrYr+8UK5xwPvS3Vg3hRQyi2sKEek3KBXryb95TX0f1Zfs0FWmYFDP77ns29G
	 FWIVvO408b8WNKDSohwc71Rt1gserXYfo0Z0Zm6aviPZf2qXA53HLKgmMPdIxEoeaKHh1
	 J5EdEBRpMC9aAYL2sA+C64cEmBGg++5laqIHgC1PZBgZnjUfnMkLY/CVo4vAOmZWA6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k6AwLCLu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 651ED606A31D;
	Wed, 16 Dec 2026 17:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k6AwLCLu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A2AA1F00936;
	Wed, 16 Dec 2026 17:53:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443585;
	bh=jsnJtomwcmmNHk5tf7Z+eiQ8mujWmMR8GZClRzWUb8g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k6AwLCLuzgbXwChyWOPJWHOm5btMb2upFm4q+ytCEGMpa0sYp82DPpMl4D3q1gobJ
	 TtgnQ40GLntPrYEiJkQG+lz6aut2fV4O03iXB3B9B/HlSMG63whzGYq2apiWOw7icz
	 3AvTNH3wRqFQK+E8rGR8LbNsbiK3fF7hF1kd4QPA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tvrtko Ursulin <tvrtko.ursulin@igalia.com>,
	Lucas Stach <l.stach@pengutronix.de>,
	Russell King <linux+etnaviv@armlinux.org.uk>,
	Christian Gmeiner <christian.gmeiner@gmail.com>,
	etnaviv@lists.freedesktop.org,
	Christian Gmeiner <cgmeiner@igalia.com>,
	Tvrtko Ursulin <tursulin@ursulin.net>
Subject: [PATCH 6.6 437/631] drm/etnaviv: Release context id on failure
Date: Wed, 16 Dec 2026 15:50:13 +0100
Message-ID: <20261216145305.609711157@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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

From: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>

commit f6764fb95e197944bdacfdc718a43d7fd6529ee0 upstream.

Cleanup on the etnaviv_open() failure path is incomplete in that the
context id is left allocated. Fix it by adding proper onion unwind.

Failure mode is that when more than ETNAVIV_PTA_ENTRIES files are opened,
subsequent open attempts leak kernel memory via dangling XArray entries.

Signed-off-by: Tvrtko Ursulin <tvrtko.ursulin@igalia.com>
Fixes: d306788b6e1b ("drm/etnaviv: allocate unique ID per drm_file")
Cc: Lucas Stach <l.stach@pengutronix.de>
Cc: Russell King <linux+etnaviv@armlinux.org.uk>
Cc: Christian Gmeiner <christian.gmeiner@gmail.com>
Cc: etnaviv@lists.freedesktop.org
Cc: <stable@vger.kernel.org> # v6.3+
Reviewed-by: Christian Gmeiner <cgmeiner@igalia.com>
Signed-off-by: Tvrtko Ursulin <tursulin@ursulin.net>
Link: https://lore.kernel.org/r/20261203143607.7351-1-tvrtko.ursulin@igalia.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/etnaviv/etnaviv_drv.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/etnaviv/etnaviv_drv.c
+++ b/drivers/gpu/drm/etnaviv/etnaviv_drv.c
@@ -67,7 +67,7 @@ static int etnaviv_open(struct drm_devic
 					      priv->cmdbuf_suballoc);
 	if (!ctx->mmu) {
 		ret = -ENOMEM;
-		goto out_free;
+		goto out_id;
 	}
 
 	for (i = 0; i < ETNA_MAX_PIPES; i++) {
@@ -86,6 +86,8 @@ static int etnaviv_open(struct drm_devic
 
 	return 0;
 
+out_id:
+	xa_erase(&priv->active_contexts, ctx->id);
 out_free:
 	kfree(ctx);
 	return ret;


