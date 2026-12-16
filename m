Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439065;
	b=B9yt301+R0Nu+/fRLqr2l3gWWo1S0QTf5Iq35SOuNnBrZtNmS8NTX3O8b5uKymWZSZTs
	 w0Jc+fiU3gXr+XH1wsJffWQV57UBPfNAHDrf8jmBQgDK0ORQXXmoNTi9tj4nru1V+7sIF
	 vQOjs9oXJ0mhY9ZMCILOBdNkLysnSAhG1aCJUK3B+DX6r6NUUwzxyrS+pnVik93m+rMi1
	 cP2LjuzPvqPpd+8QtEPMaQCmHggaKujwWy8+90/ocjW3PfPJE+R6tI1ETDpaDhpedTUEk
	 IlY9i07XfT3srmkCdCE8Wml0W8tGzQvkVniWLEbnBHb+unODLs+Z60yoPsooR7v0nxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439065;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=D8Df1IhmkdBCRLDcP4KX3+TVYpU6J8uZ22wx4MXQKZk=;
	b=k782ySn5blj7bCfWQ8EVIQIsNWVe67R3BeU0J3e9LFlhuoqGxBwyW2vIs8iQ+P+Tx5QE
	 hcRt8yXXZm7T3OFBz1Df77hbA+68SFygvXKNhu/kEQcVnJpO5GSMIRuW9FvXKAM6uLCZh
	 8za75Ac/kxmLBo8pzLIxvzuBlsnd2aLP30Dj2N3U/S9tQjQkNqtvpxaztTj90WcuqAzQY
	 GG1X/Lr5Bgti2HE47wJjgjGM+ztlgp8GGKsl+WSLLQQbkLhFaG/cs9miOlmS4A+ONrFFF
	 t8N3esjeOUVAXmgqhGbAriVum2E+Xv/pUra2gFNXvAnAOplFzOrWda9rteJB8fZWIVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DXJu7IlB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A6FF606A685;
	Wed, 16 Dec 2026 16:37:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DXJu7IlB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B10E1F00936;
	Wed, 16 Dec 2026 16:37:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439065;
	bh=D8Df1IhmkdBCRLDcP4KX3+TVYpU6J8uZ22wx4MXQKZk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DXJu7IlBLzAd6nNyoo/PmNmI6mJpjvEojAS4ODGaKNvv0nvwVMGOS1E8Hx8/oOvLc
	 OtolSn4FPVmdNOGdzjw8ycekMU29NiNPJ13CUy8VFMpMvKDqkzmIn29/QEq+iPCffj
	 VnqEbZoPfuhpvuO4k+UT3MwDWCNQcf0DfWNOAvTI=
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
Subject: [PATCH 6.18 566/986] drm/i915/dsc: Fix QP table index calculation for bpp selection
Date: Wed, 16 Dec 2026 15:47:05 +0100
Message-ID: <20261216145342.485613245@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -159,7 +159,7 @@ calculate_rc_params(struct drm_dsc_confi
 		 * For 420 format since bits_per_pixel (bpp) is set to target bpp * 2,
 		 * QP table values for target bpp 4.0 to 4.4375 (rounded to 4.0) are
 		 * actually for bpp 8 to 8.875 (rounded to 4.0 * 2 i.e 8).
-		 * Similarly values for target bpp 4.5 to 4.8375 (rounded to 4.5)
+		 * Similarly values for target bpp 4.5 to 4.9375 (rounded to 4.5)
 		 * are for bpp 9 to 9.875 (rounded to 4.5 * 2 i.e 9), and so on.
 		 */
 		bpp_i  = bpp - 8;
@@ -187,7 +187,7 @@ calculate_rc_params(struct drm_dsc_confi
 				range_bpg_offset & DSC_RANGE_BPG_OFFSET_MASK;
 		}
 	} else {
-		/* fractional bpp part * 10000 (for precision up to 4 decimal places) */
+		/* fractional bpp part, in Q4 format */
 		int fractional_bits = fxp_q4_to_frac(vdsc_cfg->bits_per_pixel);
 
 		static const s8 ofs_und6[] = {
@@ -207,9 +207,9 @@ calculate_rc_params(struct drm_dsc_confi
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


