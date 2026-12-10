Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917786;
	b=Jj16ATPWA4CrpRY0G25170GTpCXPP9Fq7wKKM7Yy4DOU/n/ROU5WehuPbpVfEEFT/4To
	 O1DQAqokch/MeTCIVDxMvf3O3JZTMrW9SKfFa9tTzMrdp+HUDB5eQFoAP7RB88RK0pE1v
	 YIXOX3ugXXsbQULHhhYCJ109ym+bFOeNLQbPuxfrZqA0rC4rWZuCXBGa85P5kDytA0APW
	 ftXXsm6o03F4T+0DoKQL/kPSrvCkcfXFfENMjnDEqClkjMqcJiXdSGKL8xmdfcKlLj7r0
	 TLLe3lCGxAqO2vcTUukD48VW+35sKD6qKm9FC7IHtxktnDw9PQafGJUQl6LPtBrITWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917786;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Yfyi59Hf88hamm37RPud87tRjuatEh4l/bFeRRDSKlE=;
	b=dCIZut5gt2CfJZeBNPKAyVHH5J7zv1GGfykaZShhhR7PtSzvLCA4/w6wafMRE0CZh25j
	 iZr/PJNkoqVTx3K3cSy+Eg0oNfj0xqrLUEvPKvtb+fZCzMcApjL9fWg/DwUFoQDhnyw/e
	 t1Y0C9eaamvlU4zhSkhqSmA8gPOGgg0rYeT2Omk8/VPZF5wiFhcLchHknxa4IvdMd8b+r
	 /1hD3ScKS39sA0C5Sn7EMfUmHcTbAEhMLB8/2SeuyN2JIAWKmTHV0Tf0Rn4b9uvFdabaT
	 7bxixgrw66agYY6dBZ8NzjXB1F9mVwsguBroYL7bQrkQWJSaQHK0tJKrY2uVqZx5IjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Juek/Iqr";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24E12606A31A;
	Thu, 10 Dec 2026 15:49:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Juek/Iqr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 741241F00936;
	Thu, 10 Dec 2026 15:49:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917786;
	bh=Yfyi59Hf88hamm37RPud87tRjuatEh4l/bFeRRDSKlE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Juek/IqrdaXjsGLYO3Lx79XkvpBnHAIAisAElj2yJGHSKbCS2UUywCUsLr/pjUePP
	 kBfvLw3bx0mOBLNtT9HieD8HCfsvwgZS7xaImhL1HxUzqKyHIyIfdiFSR+qBYIDOhE
	 d+K0NXb08gNjB5xO/n88EdneECE497OOV4iNDCjs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 351/443] drm/i915/psr: Clear CFF state on flip flush
Date: Thu, 10 Dec 2026 14:39:14 +0100
Message-ID: <20261210134029.426297459@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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
[ sashal: Adjusted the context around the CFF flag clear to match the two register writes in _psr_flush_handle(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 24 +++++++++++++++---------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 0e8d844bf39c3..9c45925f3af3e 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -2390,7 +2390,6 @@ static void _psr_flush_handle(struct intel_dp *intel_dp)
 				intel_de_write(dev_priv, PSR2_MAN_TRK_CTL(intel_dp->psr.transcoder),
 					       val);
 				intel_de_write(dev_priv, CURSURFLIVE(intel_dp->psr.pipe), 0);
-				intel_dp->psr.psr2_sel_fetch_cff_enabled = false;
 			}
 		} else {
 			/*
@@ -2440,13 +2439,8 @@ void intel_psr_flush(struct drm_i915_private *dev_priv,
 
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
@@ -2459,8 +2453,20 @@ void intel_psr_flush(struct drm_i915_private *dev_priv,
 		_psr_flush_handle(intel_dp);
 
 rearm:
-		if (!intel_dp->psr.active && !intel_dp->psr.busy_frontbuffer_bits)
-			schedule_work(&intel_dp->psr.work);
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
+				schedule_work(&intel_dp->psr.work);
+		}
+
 unlock:
 		mutex_unlock(&intel_dp->psr.lock);
 	}
-- 
2.53.0



