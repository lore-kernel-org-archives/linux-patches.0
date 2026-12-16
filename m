Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441665;
	b=dwTipvVBHxDspTdvRqnvVtbeJ3OknT1k7mmFTL5YWdQaAt8+leruMFweay6X0J+yI09S
	 eSEbMhFyDPJDe6W7c9gkyNeh96lJynL9w6LG9qHPMRZVvO/CjQZHEYgGeVWFsIyaOkNZq
	 31bO6CMX81+2lF3cfhmsFdK81QgJJ6Z15vI3dY9CZKUAmobKqmgoMIZjrRpKx00aIcNSf
	 XEEZaGZ2emOMbcgy4WprtK5UeutVkdt1+1V7u8Z6E9MWG0QlPQx5bhihL3Aorh6CkQ675
	 PwqhSGxGRjgr6x6CW2qwoxPCqmBjpIK1jxwYor2LncW3EnXHoDyzaHniJ5AQR2zQdqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441665;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WXvEv95ztly2wzisZFpTd+I8MAxwSOUBqv1A7ru9Z+0=;
	b=pLPDJypp/E7Vwvh9PnMAZB50fTu+2N3nDOcKkbbnQa7eMtUMT+p0EDM/gziTOf37xRCE
	 Ek2htFsKu2fWBl2JMbnzeFLF7r9+Ju4cwD/s9yKSWMSn/rYsvyQzRg2AfkiiBWOJ2cbf7
	 3RguW7ZqSCbeOXKZgw0m42lA7nsSBPdohcTNq9Wj7P05cotZbZQFo+mGpWRO6AHW+Dx9m
	 tvO8kqGwDjzjOoyXLE/N/9V3+BykKt5U5vtHzPzQaXqrc1+5opKvuXTqxQKGNRUEegSPm
	 yMawLHUDg/S5cQDMYBBf4wlAVlI2PDYdDs95PR942riKtGcIwJdsnvOwpT+o/5F/G1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Ehp/cjY2";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89080606A31D;
	Wed, 16 Dec 2026 17:21:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Ehp/cjY2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E70801F00936;
	Wed, 16 Dec 2026 17:21:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441665;
	bh=WXvEv95ztly2wzisZFpTd+I8MAxwSOUBqv1A7ru9Z+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ehp/cjY2U2yJW1bUvopoUHnZSZM6mxz5TiMhsbOlOYAaiO7AZSnzKdHzDBenf6dOA
	 uCxQUk+ATxUKJKIr5OI/orO+K9DuuFP0E3zA5bcW+FMkTWwpKyxp8p9kfHRtUinc94
	 vfnKdC/qlj2q725bgsRkCQ6CGEPfDVLZhfTNx53E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ankit Nautiyal <ankit.k.nautiyal@intel.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Sui Jingfeng <suijingfeng@loongson.cn>,
	Ivan Aslamov <ivan.aslamov@gmail.com>,
	Krzysztof Karas <krzysztof.karas@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 6.12 504/747] drm/i915/dsc: Fix QP table index calculation for bpp selection
Date: Wed, 16 Dec 2026 15:49:34 +0100
Message-ID: <20261216145319.529828195@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Ankit Nautiyal <ankit.k.nautiyal@intel.com>

commit 2ebfb7a793b7da25ab767bcbf7bd753a27ca98f7 upstream.

The QP table rows increment in steps of 0.5 bpp, meaning each integer
bpp step corresponds to 2 rows in the table. While refactoring the index
calculation to support fractional bpp, the multiplier of 2 was dropped for
the integer bpp portion.

Also, the check for a fractional bpp of 0.5 or more compared
fractional_bits against 5000 which was a leftover threshold from an earlier
decimal-scaled (*10000) version of the change.

Restore the missing factor of 2 in the integer part of the bpp calculation,
and compare fractional_bits against 8 (0.5 in Q4 format, i.e. 8/16) instead
of 5000, to correctly align the QP selection with the table layout.

Also fix a typo in the native_420 comment: the second bpp sub-range was
written as 4.5 to 4.8375 instead of 4.5 to 4.9375, inconsistent with the
9.875 value it maps to.

v2:
 - Fix fractional_bits threshold. (Sashiko)
 - Fix typo in native_420 comment (4.8375 -> 4.9375).

Fixes: 2df50cb46a4c ("drm/i915/dsc/mtl: Add support for fractional bpp")
Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Sui Jingfeng <suijingfeng@loongson.cn>
Cc: <stable@vger.kernel.org> # v6.8+
Suggested-by: Ivan Aslamov <ivan.aslamov@gmail.com>
Signed-off-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Reviewed-by: Suraj Kandpal <suraj.kandpal@intel.com>
Reviewed-by: Krzysztof Karas <krzysztof.karas@intel.com>
Link: https://patch.msgid.link/20261025124720.953439-1-ankit.k.nautiyal@intel.com
(cherry picked from commit e94662a4422098fffc71275c0440de1706d7bec8)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_vdsc.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_vdsc.c
+++ b/drivers/gpu/drm/i915/display/intel_vdsc.c
@@ -152,7 +152,7 @@ calculate_rc_params(struct drm_dsc_confi
 		 * For 420 format since bits_per_pixel (bpp) is set to target bpp * 2,
 		 * QP table values for target bpp 4.0 to 4.4375 (rounded to 4.0) are
 		 * actually for bpp 8 to 8.875 (rounded to 4.0 * 2 i.e 8).
-		 * Similarly values for target bpp 4.5 to 4.8375 (rounded to 4.5)
+		 * Similarly values for target bpp 4.5 to 4.9375 (rounded to 4.5)
 		 * are for bpp 9 to 9.875 (rounded to 4.5 * 2 i.e 9), and so on.
 		 */
 		bpp_i  = bpp - 8;
@@ -184,7 +184,7 @@ calculate_rc_params(struct drm_dsc_confi
 				range_bpg_offset & DSC_RANGE_BPG_OFFSET_MASK;
 		}
 	} else {
-		/* fractional bpp part * 10000 (for precision up to 4 decimal places) */
+		/* fractional bpp part, in Q4 format */
 		int fractional_bits = fxp_q4_to_frac(vdsc_cfg->bits_per_pixel);
 
 		static const s8 ofs_und6[] = {
@@ -204,9 +204,9 @@ calculate_rc_params(struct drm_dsc_confi
 		 * QP table rows have values in increment of 0.5.
 		 * So 6.0 bpp to 6.4375 will have index 0, 6.5 to 6.9375 will have index 1,
 		 * and so on.
-		 * 0.5 fractional part with 4 decimal precision becomes 5000
+		 * 0.5 in Q4 fractional format is 8 (i.e. 8/16)
 		 */
-		bpp_i  = ((bpp - 6) + (fractional_bits < 5000 ? 0 : 1));
+		bpp_i  = (2 * (bpp - 6) + (fractional_bits < 8 ? 0 : 1));
 
 		for (buf_i = 0; buf_i < DSC_NUM_BUF_RANGES; buf_i++) {
 			u8 range_bpg_offset;


