Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435349;
	b=VhYXFARmomnuNUy+ScrHRFDhamzu8PxBEhRC9vUQQNq251Z6mgJ4BtdrlY00S8BA+LWN
	 fy82755xvNkCM8ZhPFt+JZfxlNJejtm90nT/Ler3Mc3rMeCMKvBV1UO5/LF1qxRqBDKGb
	 S7L0agMKRCznWaFt6mCRaB5LdItCSa0Xp7Av/XaKIl9Q34W1THZyvCE/Vo59gyFAYyS0F
	 +zI5B3qUw9K102IhgBRQfNbx1gPKIlj+Htb6NmjDmSj5MqaLEahc+2Q/CANsCZ2U2gI3G
	 MakD5tHIQusJz/oTg0UvsPhxQmKj79OS7mEvqW7/Zm9hQbC8CdJaTAHu2xIfGsSP6ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435349;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eZuFxp4uz0+FuAsVp9vUqYf1/Qj1J82zwo2Obz4Gwyw=;
	b=AgqsfeybZ+7yU+7/hrgHnbbYKuorPsek3Z0iIrp45/ZDAHWYNUwTR4Gq1HbPqVOXY0LK
	 dT9VI/GWPozQmyPekv/Avt0E+uXEG3mDZfEG8E3uLlKjlmalmi9cGhZWusbc4Bhc84Ah5
	 yhqbXfq/Sabqfsu79eBKVzZkF2pnuUZg5B+iPf30d7J5XcWxdlvYSut42AyXwdxlKhU1g
	 XJn9rNFgpls8zHqhmTl+531VOg68btV1Q0SGGDdW/tajd2dLb3nOK4q4YLx7GJSJ26pfQ
	 9d0fzDF5Rc8uT3uUolj8SXorYsaeFPClswmGejsLctgFGi6OoaD4C3roRlFCKuYe4Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TGurXU2e;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27260606A31D;
	Wed, 16 Dec 2026 15:35:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TGurXU2e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7AD1F1F00936;
	Wed, 16 Dec 2026 15:35:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435349;
	bh=eZuFxp4uz0+FuAsVp9vUqYf1/Qj1J82zwo2Obz4Gwyw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TGurXU2e9P2CK+zCH2x9/Ynf3WT6mvqZiysTOBwFbBkkxthzCvH+TxMtEd4nV07Y1
	 HURLWpIi1j0dwXiQ+HWx2qIUAjdwc2aFA4XqwvVUeMVhw52Rk1mgRHkr7cqLzTzTAG
	 aA5uLnWqCfp5R7NPJchWhsQRBHLCPHYhlbDVGbpY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Krzysztof Karas <krzysztof.karas@intel.com>,
	Andi Shyti <andi.shyti@linux.intel.com>,
	Sebastian Brzezinka <sebastian.brzezinka@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 7.3 0669/1124] drm/i915/gem: Free sg table on failure to acquire second folio
Date: Wed, 16 Dec 2026 15:46:50 +0100
Message-ID: <20261216145359.453693194@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
@@ -188,7 +188,7 @@ int shmem_sg_alloc_table(struct drm_i915
 	return 0;
 err_sg:
 	sg_mark_end(sg);
-	if (sg != st->sgl) {
+	if (st->nents) {
 		shmem_sg_free_table(st, mapping, false, false);
 	} else {
 		mapping_clear_unevictable(mapping);


