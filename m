Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916482;
	b=fJatRRfDgCSWDdMsboG0ODs/YcEaUcXgClzXkrkleQ32Q96XDdSZVhsNse2u1nI5Jn2w
	 2xLXjHXXEvDayirtcpti0HPKXPThHQGW4BpmRMH3bM5XYBU8xBqKNk7wM/q84PkSlIgkF
	 lrvkt2HmSIoDusuVU+Fwxxzo3iubtsyxVD133/PTYozKMkowzSNplUxCE5/k4BQByO5pL
	 ggYAEiUFwzHT7nGUUPHXTyBqo65LwnV0l1E9gFTWdUICtCbwDqKiOOZb7GVQJdd0DQABj
	 z7RLmBOGO1QiMLbM3WpnwVrPNXddQZpJQSIMKr4rT9TuGMRLIUBr5zX6o64JJ0URA/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iX7gZI6GeyGXhvWu11P8L7UmsS2InlOEBJsQNlnEorI=;
	b=aqc++3HQB8G5iNKnQHkZXn6bergqRCkTxdWA/OfrvPvDAgMTnOwJb8q6LKtugfwRpGk3
	 IoJ081uTat51OJwkxtf+ygU5991knUS4eGUWRQXu4CzkkQmlQu0krcOPY/Ma7qhEmkxbx
	 BHaSclVwG7RjHcuSJ7F5sY30wS04ZYGDXQrbEBhhZ6fnSY8xTs/iNQyUAuwRph5b9CAPW
	 AbeAGMzXjW/pytKkgUiOWHFDFLmn7EaUtk8WVCtNjruvuRb72l+pPqZV+KgBe9ZwdLpH/
	 yePwuYtHXORuNpcJRD3ihX7AC9t/pLtfaf4ZJvPJ2kfm1qQ5J32THStjSiuaiVXrXHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="xr7E/wTU";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74A06606A31D;
	Thu, 10 Dec 2026 15:28:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xr7E/wTU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C0A321F00A07;
	Thu, 10 Dec 2026 15:28:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916482;
	bh=iX7gZI6GeyGXhvWu11P8L7UmsS2InlOEBJsQNlnEorI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xr7E/wTUFFh8Fb5DDPwYu/XHAIHpkQ2Ct8Cnp8qbIqClASSXtgtDiW/Ml4DcdKvSJ
	 mFL5NmhXwaPyxeVVUFMzi4u4M417+xJGhUW/MEVZuoMYUu0B1Ffxa7lMMPQaZ8GqDk
	 7t1G0y67VL4L/VGJ9Me6v25lvQweZnGxrsq1u+/o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 389/502] drm/i915/psr: Clear CFF state on flip flush
Date: Thu, 10 Dec 2026 14:38:57 +0100
Message-ID: <20261210134033.474189080@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adapted the rearm path to use the existing psr.paused flag and dev_priv->unordered_wq. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 30 ++++++++++++++----------
 1 file changed, 17 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index c1be091928c14..85c161df5dc5c 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -2636,7 +2636,6 @@ static void _psr_flush_handle(struct intel_dp *intel_dp)
 
 	if (intel_dp->psr.psr2_sel_fetch_enabled) {
 		if (intel_dp->psr.psr2_sel_fetch_cff_enabled) {
-			/* can we turn CFF off? */
 			if (intel_dp->psr.busy_frontbuffer_bits == 0) {
 				u32 val = man_trk_ctl_enable_bit_get(dev_priv) |
 					man_trk_ctl_partial_frame_bit_get(dev_priv) |
@@ -2644,15 +2643,13 @@ static void _psr_flush_handle(struct intel_dp *intel_dp)
 					man_trk_ctl_continuos_full_frame(dev_priv);
 
 				/*
-				 * Set psr2_sel_fetch_cff_enabled as false to allow selective
-				 * updates. Still keep cff bit enabled as we don't have proper
-				 * SU configuration in case update is sent for any reason after
+				 * Still keep cff bit enabled as we don't have proper SU
+				 * configuration in case update is sent for any reason after
 				 * sff bit gets cleared by the HW on next vblank.
 				 */
 				intel_de_write(dev_priv, PSR2_MAN_TRK_CTL(cpu_transcoder),
 					       val);
 				intel_de_write(dev_priv, CURSURFLIVE(intel_dp->psr.pipe), 0);
-				intel_dp->psr.psr2_sel_fetch_cff_enabled = false;
 			}
 		} else {
 			/*
@@ -2702,13 +2699,8 @@ void intel_psr_flush(struct drm_i915_private *dev_priv,
 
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
@@ -2721,8 +2713,20 @@ void intel_psr_flush(struct drm_i915_private *dev_priv,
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
+			 * intel_psr_paused() call, we have to ensure that the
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



