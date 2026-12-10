Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915010;
	b=2B/mULetUOF0dE73rGlUj0tdzCkLS1hBlosYaUXn+x+5QSAuIsGgrgDGsCdLUx6WJGVw
	 84YqRVuyOR3gf/gFbvaEuA6Nrue/0I0wuJT/xq7c3/2Y/gNVqweatWn6MDB6ukFRCYm4o
	 Aj4GZJGxaT1zrkKhHwH6REYghz7TlnGuKK3q0UXuxGEH2re7wodbcvgMucw3WUCdx40Qz
	 R01vDoY11uUDDHGW51bG2Od+gRtT3ZYky5ZgGhuukCGfEAcKtbRZZBKxgkItzvA7UOteg
	 2Tm23sWinfjXPfzDwFc+rXAB2pi06PIljLovnFqXgljiP3yoOuUXIIBCvUoHlvdrAPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915010;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=qulbCuBNZrBAhRoB7Wa3i6FH5/VZnhK9hcPGgoi3uDs=;
	b=ZkslvAoHo7QIsgSL3j6fi2FtxRlpY+bnps4F+k2A4kI5upFaJza7GSJhs9ADUcEGn73m
	 2ZGU3kMl40MMmes2T/tuHnCo/WZFlc3/89V6OwUrHP2AEX9uBQlGANdpXT8emQ1zsRWkz
	 8LJdhklK52cjsCWca5sxdhyvDBLOG3LIqJ4tpRbj3Q+XOKCSK/xk36sfNbRHdtb7p4fOc
	 5vXv9DDvzM9umr/326z9VVknsw14Y5g1jd7pT/TDwd83uIOaoCSHoULKLyDDxKDsIRdl3
	 FYMYpKvToaVbpR7OAuATsHsTk5ol6GunO5KNtmNn2VfBRP1rGxv0ZFVhA3kXs6AX5vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lQkMS1PL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E13F8606A31A;
	Thu, 10 Dec 2026 15:03:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lQkMS1PL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3CD741F0092B;
	Thu, 10 Dec 2026 15:03:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915009;
	bh=qulbCuBNZrBAhRoB7Wa3i6FH5/VZnhK9hcPGgoi3uDs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lQkMS1PLxj740EIcvFis2AvD+29y9A32eMAKRQySkIhzNqM6aNedmAp+79Robi9ad
	 aSGntLkMPCjSHLmoGu0eCA4TZcn6IQluj0HLa7LoBil+ftkHGNXbCTkW4Yd1EVrHcP
	 Ul7aVWtAjZl50S3FyV5++z9OGaE8/f39Qy6XAJnI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 469/592] drm/i915/psr: Clear CFF state on flip flush
Date: Thu, 10 Dec 2026 14:39:00 +0100
Message-ID: <20261210134044.156153271@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jouni Högander <jouni.hogander@intel.com>

[ Upstream commit 9bf9ced37e60a6c947a481385cd9ed919f14cf36 ]

An ORIGIN_FLIP flush can clear the last busy frontbuffer bits without
running _psr_flush_handle(), leaving the CFF state flag set.

Clear CFF state when no frontbuffer bits remain busy, and queue PSR
work only when inactive and not paused.

Fixes: 805f04d42a6b ("drm/i915/display/psr: Use continuos full frame to handle frontbuffer invalidations")
Cc: <stable@vger.kernel.org> # v5.19+
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Link: https://patch.msgid.link/20261102100051.272137-4-jouni.hogander@intel.com
(cherry picked from commit 233e3453eb705c0434f6f8467f211f0250c5832b)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
[ sashal: Kept both register writes under their original conditions in _psr_flush_handle() while moving only the CFF flag reset to the shared rearm path. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 29 ++++++++++++++----------
 1 file changed, 17 insertions(+), 12 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 03bd79f56a943..67b129c52f042 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -3228,9 +3228,8 @@ static void _psr_flush_handle(struct intel_dp *intel_dp)
 					man_trk_ctl_continuos_full_frame(display);
 
 				/*
-				 * Set psr2_sel_fetch_cff_enabled as false to allow selective
-				 * updates. Still keep cff bit enabled as we don't have proper
-				 * SU configuration in case update is sent for any reason after
+				 * Still keep cff bit enabled as we don't have proper SU
+				 * configuration in case update is sent for any reason after
 				 * sff bit gets cleared by the HW on next vblank.
 				 */
 				intel_de_write(display,
@@ -3239,7 +3238,6 @@ static void _psr_flush_handle(struct intel_dp *intel_dp)
 				intel_de_write(display,
 					       CURSURFLIVE(display, intel_dp->psr.pipe),
 					       0);
-				intel_dp->psr.psr2_sel_fetch_cff_enabled = false;
 			}
 		} else {
 			/*
@@ -3290,13 +3288,8 @@ void intel_psr_flush(struct intel_display *display,
 
 		intel_dp->psr.busy_frontbuffer_bits &= ~pipe_frontbuffer_bits;
 
-		/*
-		 * If the PSR is paused by an explicit intel_psr_paused() call,
-		 * we have to ensure that the PSR is not activated until
-		 * intel_psr_resume() is called.
-		 */
 		if (intel_dp->psr.paused)
-			goto unlock;
+			goto rearm;
 
 		if (origin == ORIGIN_FLIP ||
 		    (origin == ORIGIN_CURSOR_UPDATE &&
@@ -3309,8 +3302,20 @@ void intel_psr_flush(struct intel_display *display,
 		_psr_flush_handle(intel_dp);
 
 rearm:
-		if (!intel_dp->psr.active && !intel_dp->psr.busy_frontbuffer_bits)
-			queue_work(dev_priv->unordered_wq, &intel_dp->psr.work);
+		if (!intel_dp->psr.busy_frontbuffer_bits) {
+			if (intel_dp->psr.psr2_sel_fetch_cff_enabled)
+				intel_dp->psr.psr2_sel_fetch_cff_enabled = false;
+
+			/*
+			 * If the PSR is paused by an explicit
+			 * intel_psr_pause() call, we have to ensure that the
+			 * PSR is not activated until intel_psr_resume() is
+			 * called.
+			 */
+			if (!intel_dp->psr.active && !intel_dp->psr.paused)
+				queue_work(dev_priv->unordered_wq, &intel_dp->psr.work);
+		}
+
 unlock:
 		mutex_unlock(&intel_dp->psr.lock);
 	}
-- 
2.53.0



