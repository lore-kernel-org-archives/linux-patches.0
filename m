Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915004;
	b=aN2VO3Z1R7BZjhqiaMNrA9c/8DSN+AkaM3O3xzQKtGYRmTaUewINU2qf+1ypeMz3/qnh
	 QQq3NDxeu2joIMvdRq6Fy3xrTV/+FJibGlGUHDkkmfwNQJNZICly+fgy+Zmch2pOtZSia
	 CRrj/5QKwKFxP3/uuKfQ/zUrPz8jSwrW87C8dFtewS4IeEJDdEfW7bOee/7cadYbWyYQg
	 M3agrych0wA9hXjSxtJYWWqUtA+nUvU7l322DTM7PsEsyHaCmoh3+BcC9VJnw875SYXtq
	 TpBvQKXPX+knfzv9f4MS/iMG4R+0GfVQZ8jlw11QEV5fQFEwzpaQCjYTmtlNCjNTvAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zf1Q8IkAYYaY72m1rPzx8xPQPpxvSUWCoW7t/As3jzo=;
	b=AYPFhNa9JbWx9b2tKJWVc19fsbTGRfvHHTiGuDuVqz2rlL61jLFa+2w+CHt4Iy3Jsl9j
	 ifaeiq+tt3UYGO9hW3Kv1hoFNFzVRru0L3c3iCfK9j4k10Ak2Krl46lfT/ZqVHzBzQGU/
	 jRo5JThcl+lYqHMV7bKBXTj5ClnoHK8XsoCIGriWBdLyNx67tde47H3+9nLFKV5Qa3qSe
	 xKocg1CFeolkfWwmZdSTuyn+S8s2O9U3zY62MBSCiaAXQZrUpgkc+pL2VFRntH5sIhDMn
	 AYWi0mDXtEpkxVJqqi+X0p8zii0hFC6RDUdn1Q0o9h1KDf93dSNdIst8ibnzJXA/H4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sZ8V7SuH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B1F606A31A;
	Thu, 10 Dec 2026 15:03:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sZ8V7SuH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90CB21F0092B;
	Thu, 10 Dec 2026 15:03:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915004;
	bh=zf1Q8IkAYYaY72m1rPzx8xPQPpxvSUWCoW7t/As3jzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sZ8V7SuHaUiwDWr6IxlpD1CL9tQ6J4O4oLfFAos1LSsdIjWQ8eelZ4+q6hO/dNjGv
	 aOm0zGtEuv79H59/H9jvVzmjyZf6Cn3U4wJjjbg79s/m4v+F4Azo1RgcxjbK+lRpxN
	 arJLdHIsvwLCBV1xb2ZP8G7lApbtUcFyoQylh+HA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ambica Pramod <ambica.pramod@intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 468/592] drm/i915/psr: Re-arm PSR after flush
Date: Thu, 10 Dec 2026 14:38:59 +0100
Message-ID: <20261210134044.130285430@linuxfoundation.org>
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

[ Upstream commit 4247f4e2c10eac8c17fc23c2db0e14911b1ba5ff ]

An ORIGIN_FLIP flush can clear the last busy frontbuffer bits without
queuing the work that re-arms PSR.

Queue the re-arm work after each flush when PSR is inactive and no
frontbuffers are busy.

Move also pipe_frontbuffer_bits ==0 check to done right after pipe
frontbuffer bits are figured out. Anyways nothing is currently done after
in intel_psr_flush if the bits are 0.

v2: Do not re-activate PSR on other pipe frontbuffer bits.

Fixes: ef39826c12b4 ("drm/i915/display: Fix glitches when moving cursor with PSR2 selective fetch enabled")
Cc: <stable@vger.kernel.org> # v5.16+
Tested-by: Ambica Pramod <ambica.pramod@intel.com>
Signed-off-by: Jouni Högander <jouni.hogander@intel.com>
Reviewed-by: Mika Kahola <mika.kahola@intel.com>
Link: https://patch.msgid.link/20261102100051.272137-3-jouni.hogander@intel.com
(cherry picked from commit 731ed8af13bdead02924b39a8c01d5f60d6a2e68)
Signed-off-by: Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
[ sashal: Moved the existing re-arm queue call from _psr_flush_handle() to a point in intel_psr_flush() shared with the DC3CO path. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 7a9b1baaa4435..03bd79f56a943 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -3216,7 +3216,6 @@ tgl_dc3co_flush_locked(struct intel_dp *intel_dp, unsigned int frontbuffer_bits,
 static void _psr_flush_handle(struct intel_dp *intel_dp)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
-	struct drm_i915_private *dev_priv = to_i915(display->drm);
 	enum transcoder cpu_transcoder = intel_dp->psr.transcoder;
 
 	if (intel_dp->psr.psr2_sel_fetch_enabled) {
@@ -3251,9 +3250,6 @@ static void _psr_flush_handle(struct intel_dp *intel_dp)
 		}
 	} else {
 		psr_force_hw_tracking_exit(intel_dp);
-
-		if (!intel_dp->psr.active && !intel_dp->psr.busy_frontbuffer_bits)
-			queue_work(dev_priv->unordered_wq, &intel_dp->psr.work);
 	}
 }
 
@@ -3273,6 +3269,7 @@ static void _psr_flush_handle(struct intel_dp *intel_dp)
 void intel_psr_flush(struct intel_display *display,
 		     unsigned frontbuffer_bits, enum fb_op_origin origin)
 {
+	struct drm_i915_private *dev_priv = to_i915(display->drm);
 	struct intel_encoder *encoder;
 
 	for_each_intel_encoder_with_psr(display->drm, encoder) {
@@ -3287,6 +3284,10 @@ void intel_psr_flush(struct intel_display *display,
 
 		pipe_frontbuffer_bits &=
 			INTEL_FRONTBUFFER_ALL_MASK(intel_dp->psr.pipe);
+
+		if (pipe_frontbuffer_bits == 0)
+			goto unlock;
+
 		intel_dp->psr.busy_frontbuffer_bits &= ~pipe_frontbuffer_bits;
 
 		/*
@@ -3301,14 +3302,15 @@ void intel_psr_flush(struct intel_display *display,
 		    (origin == ORIGIN_CURSOR_UPDATE &&
 		     !intel_dp->psr.psr2_sel_fetch_enabled)) {
 			tgl_dc3co_flush_locked(intel_dp, frontbuffer_bits, origin);
-			goto unlock;
+			goto rearm;
 		}
 
-		if (pipe_frontbuffer_bits == 0)
-			goto unlock;
-
 		/* By definition flush = invalidate + flush */
 		_psr_flush_handle(intel_dp);
+
+rearm:
+		if (!intel_dp->psr.active && !intel_dp->psr.busy_frontbuffer_bits)
+			queue_work(dev_priv->unordered_wq, &intel_dp->psr.work);
 unlock:
 		mutex_unlock(&intel_dp->psr.lock);
 	}
-- 
2.53.0



