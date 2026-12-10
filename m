Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916832;
	b=wzSRspsoVzDc5vnO8I3GBJMXIPpgweKgAWxasigqlz85xqqSSyBN4+GYJdP1G7g+VaIV
	 N6BH2sM/FkkL9I072Z8wb0puk7Q4oYNOlWzDiIs0qL96zAvEjgvtw1vB99JiZw2IZ69yJ
	 7fgHZSUCKaYMlxmLnUD6heCKCRqzEkHam/U9J4VrwwoPg5QV+kWOWhhJkaOM0vPM36Jlm
	 KftqbLi1cuuhG3qI+JH4JJuSKoNwWkUkQVmXcNGLszqdpAmfply3+QKGv+lPPNj11iW6/
	 kJcdyp/OoHSrPiOUsmO2ISSTtwS/AijJ0F92zVkffmXgP5926L+uZNrFpYqlPOnw1CA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916832;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2y0/Dlh/GwU2r9qM1Mnhs62/4hUnuFATE2GV2gVQ2SU=;
	b=YNSY3BWH8MrH+ka5HthvrfKioXXh4sEHVgEmVWrN4/4QaPlPsUQmQncvIWJOn9QvKwUM
	 kOYAhjuKaMNTKRAK6UBIifz3VBH3Umsz6pCYT+CsWLV/ea5W795gFNkijoKqa23ak4ld/
	 yydqhi+FfFEcmk8GiDujLiYf32xDQNr07P8+pB5zrC3dZHMVPQ5qNVq4GadrYfLWuinam
	 8Yg2avPf2Mfr8TReESH7Lpi4ylhFdmMACM0IvElx+BZeglkYGKiLfw1574EE5wAjWsoyW
	 R3E6gJ3+Ws4GNvX1MJox6ET2KBdzOuSH5jDg/hPJQEDtUY6trrwLdjfCChTfLkLxdcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uQVvgkWS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7590F606A33C;
	Thu, 10 Dec 2026 15:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uQVvgkWS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C8EBA1F0092B;
	Thu, 10 Dec 2026 15:33:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916832;
	bh=2y0/Dlh/GwU2r9qM1Mnhs62/4hUnuFATE2GV2gVQ2SU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uQVvgkWSaubnO4goFo2XNsBGsuAZMF5TOHZIwuxus/cDnlcDU5ulLNOJtd5l7SX4I
	 AysGobpAkU3owcUHVN47NRBNgTejcK6rnil1HBgNzTK5e7YJbtpbVsgd1ZQ6glnTko
	 ipAO2WbIrTRoRQ/3FNSLpZZuNCQgKva1LhMN7DmU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christoph Hellwig <hch@lst.de>,
	Chunhui He <hchunhui@mail.ustc.edu.cn>,
	Robin Murphy <roin.murphy@arm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 016/443] dma-pool: remove a __maybe_unused label in atomic_pool_expand
Date: Thu, 10 Dec 2026 14:33:39 +0100
Message-ID: <20261210134020.267353854@linuxfoundation.org>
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

From: Christoph Hellwig <hch@lst.de>

[ Upstream commit 765aa6b3a462ed69ddcb1c41a6f7f93b8abb7d43 ]

Move the #endif a line so that free_page label is only seen by the
compile pass when actually used.

Signed-off-by: Christoph Hellwig <hch@lst.de>
Reviewed-by: Chunhui He <hchunhui@mail.ustc.edu.cn>
Reviewed-by: Robin Murphy <roin.murphy@arm.com>
Stable-dep-of: ca010d38da7b ("dma-pool: release CMA pages on atomic_pool_expand() error path")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/dma/pool.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/kernel/dma/pool.c b/kernel/dma/pool.c
index 8fc6e3b8f8372..3037a260ad36d 100644
--- a/kernel/dma/pool.c
+++ b/kernel/dma/pool.c
@@ -135,9 +135,9 @@ static int atomic_pool_expand(struct gen_pool *pool, size_t pool_size,
 remove_mapping:
 #ifdef CONFIG_DMA_DIRECT_REMAP
 	dma_common_free_remap(addr, pool_size);
-#endif
-free_page: __maybe_unused
+free_page:
 	__free_pages(page, order);
+#endif
 out:
 	return ret;
 }
-- 
2.53.0



