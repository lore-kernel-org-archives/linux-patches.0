Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443588;
	b=ZWKKi5HR8muAZARb2KmbqJ4guxermttpa437dJE+UKPap840ffKpZBByzN9NwYWLN/93
	 3qLUfJPliEYGS+58alo5WBcbm356RsyszhxZsOCG6qjOezJ5058use54835HYa1qW87h9
	 K/ruAgO6FCoP5GQU2IVTI7LWMHIll+yj2J/jGROUnfGwM5CzgrmAR2jo9Nx9pjcCHZU7S
	 B1fyHKWxff1U7z8MxihjF/omHT+tHbtiJsvk5Z1FYquDKdAx6PwArxTBIigstzqTw1h3Q
	 ERx+BFDqMLrm6GZcE63TllCJNZqYDPZieCHqwwfq7IS4CUeUy12KP6sv+VbAucmp0Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443588;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=VDvMpaf7pTanX+E2Hd9N0dFyD8mSgGJYbYL4NqA/Dk8=;
	b=aX6vglzG7Osbuxp8pBEouTxbhAsaUr/lRWAXxsnX1gCNyBbSLHm/sWc40qgrshirvVlB
	 IqZm65zY7f4rFJUfgQ+VCPvqmicj6QHeNjpiCu3iJPdH6Rhyqz9VRD2aSuSO9uCkT8MR9
	 KsdLnUTaO4h/XRBVdR9z9CROeDowNiDo+9LzM0KE01O1oPckVi7fkcK+XP7ZLIUzzVhQE
	 Ic3V7Zpe3WwYsi4ed/1I5QerhM2XALYNJGIYMeqF2gME9M0r0GNC0oi2xjoqagVuzTeBM
	 BN3CqE9a3S1BLFA8rfv+nh/CmZulEb1N5oUgB+51MuLN2uEGU0vqd1ednlUjX2GAuAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=amhpiwq4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0707F606A31D;
	Wed, 16 Dec 2026 17:53:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=amhpiwq4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AA2D1F00936;
	Wed, 16 Dec 2026 17:53:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443587;
	bh=VDvMpaf7pTanX+E2Hd9N0dFyD8mSgGJYbYL4NqA/Dk8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=amhpiwq41UdOzeNE+TNXJrGjp7gKm09EtnMEEhFGcswtendsR+9zKXPLWME3gcIty
	 wJWoVpDJEmD5eza2ar9e4sEMK8FUL9um3crcSSKG5o4EuTlKTX0fHdwXlWgSd9OE2+
	 apvBLA1VBOd4fQXGIDr9r4/KhIZldeGe9ZD5XcBg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Krzysztof Karas <krzysztof.karas@intel.com>,
	Andi Shyti <andi.shyti@linux.intel.com>,
	Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.6 438/631] drm/i915/gem: Free sg table on failure to acquire second folio
Date: Wed, 16 Dec 2026 15:50:14 +0100
Message-ID: <20261216145305.635851622@linuxfoundation.org>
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

From: Krzysztof Karas <krzysztof.karas@intel.com>

commit 4d6c459103197d6a7fe77919b11cf2c682fdc0ed upstream.

We should release folios if the first entry was populated, but
loop failed before sg advanced (st->nents == 1 && sg == st->sgl).

Fixes: 957ad9a02be6 ("drm/i915/gem: Avoid iterating an empty list")
Cc: stable@vger.kernel.org
Signed-off-by: Krzysztof Karas <krzysztof.karas@intel.com>
Reviewed-by: Andi Shyti <andi.shyti@linux.intel.com>
Reviewed-by: Sebastian Brzezinka <sebastian.brzezinka@intel.com>
Signed-off-by: Andi Shyti <andi.shyti@linux.intel.com>
Link: https://patch.msgid.link/20261109113758.1491891-4-krzysztof.karas@intel.com
(cherry picked from commit fafc6928a0626d637a2ff8f055c88534236838c5)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/gem/i915_gem_shmem.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
+++ b/drivers/gpu/drm/i915/gem/i915_gem_shmem.c
@@ -186,7 +186,7 @@ int shmem_sg_alloc_table(struct drm_i915
 	return 0;
 err_sg:
 	sg_mark_end(sg);
-	if (sg != st->sgl) {
+	if (st->nents) {
 		shmem_sg_free_table(st, mapping, false, false);
 	} else {
 		mapping_clear_unevictable(mapping);


