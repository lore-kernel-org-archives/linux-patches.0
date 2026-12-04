Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380605;
	b=edTJi6RuxMfLKMSDLaneCASFTDNs+Pj+tTSj9IlZzvO95QG1qreQYHs1tfkts/MlaJ6J
	 ZZdlbX2DTMWqDOvy3zAo4bXs/iSELfdX4sbLf0o2Ncv4+mayCnu7kSJzFZToGrE/HqxoD
	 BpAiWJ2wvTd1qWdE4hXFux2j15odsOBzkpHkU86AaIw+SDmnbeDFkmDAAZCAlud6bS/YK
	 nrvmsFTkRaw5/1LEOpVdNuztU73RKRBeRpdsHki4OT89YAuMm42sY8vQ72dyYY/sZnw5K
	 pd1osOg55zgdqnqUn8OVfN+OQ6zkXIOn5J2NJQBUoQxOkkAOj7z1XbZgSNO3yxUw11Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380605;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=tQeVfAV9vwTqr4xvaz3G/sxzyv1AOx1t6oYYd/o+9zA=;
	b=DK1JyqUM9tpXUb2A8KY0BSpHkSrqjRvruI+kJfMFQsIbcdK4eGB2d2vkuDZlhumzB+Um
	 q6rTtcCs1rP7ReQYV/weBosc78Pn6YtkAydpf2nLM+twqi3yBMnto+cF08oicNLfpZ+6I
	 byL/tw4/bsywaDLwm144Y8qjQpMAFkRiBftFNIK0rBI+08sBogIo7I2GvqgI+jLydeIMG
	 Eqst8f9/WszhJxURzRa7z1NizHnSHZOx/19CGMYRAx7L5JqSl/HpXiREyJkffs+dmfdS2
	 7Gd0bjC9VQKQhXR/JCM0K6fr5t8eKIbOa9FFqsTiAaRF4+7FQKi/6rjeMdBnYfZBVwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cXLSk78B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 132AD606A681;
	Fri,  4 Dec 2026 10:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cXLSk78B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C47F1F00897;
	Fri,  4 Dec 2026 10:36:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380604;
	bh=tQeVfAV9vwTqr4xvaz3G/sxzyv1AOx1t6oYYd/o+9zA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cXLSk78BIwrRIyl3JwQS0Kw5Syu5PnizBhCpJreS3tqQlZR+dpAOU+r5YJPlKCdjN
	 yDGdaZyauba7DPSi6C8jSVPZcG2T8wLdyjbEZr2rHq7ZazMDaWVkoUomr6Tu/CfbK4
	 wKTogIr8s3DJEXs8r3uM53nZd4wyqX2KuPlJCnBM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ambica Pramod <ambica.pramod@intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>
Subject: [PATCH 7.3 345/742] drm/i915/psr: Re-arm PSR after flush
Date: Fri,  4 Dec 2026 19:03:29 +0900
Message-ID: <20261204100644.224504583@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jouni Högander <jouni.hogander@intel.com>

commit 4247f4e2c10eac8c17fc23c2db0e14911b1ba5ff upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/i915/display/intel_psr.c |   16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -3672,9 +3672,6 @@ static void _psr_flush_handle(struct int
 		 */
 		intel_psr_force_update(intel_dp);
 	}
-
-	if (!intel_dp->psr.active && !intel_dp->psr.busy_frontbuffer_bits)
-		queue_work(display->wq.unordered, &intel_dp->psr.work);
 }
 
 /**
@@ -3707,6 +3704,10 @@ void intel_psr_flush(struct intel_displa
 
 		pipe_frontbuffer_bits &=
 			INTEL_FRONTBUFFER_ALL_MASK(intel_dp->psr.pipe);
+
+		if (pipe_frontbuffer_bits == 0)
+			goto unlock;
+
 		intel_dp->psr.busy_frontbuffer_bits &= ~pipe_frontbuffer_bits;
 
 		/*
@@ -3721,13 +3722,14 @@ void intel_psr_flush(struct intel_displa
 			psr2_dc3co_flush_locked(intel_dp, frontbuffer_bits);
 
 		if (origin == ORIGIN_FLIP)
-			goto unlock;
-
-		if (pipe_frontbuffer_bits == 0)
-			goto unlock;
+			goto rearm;
 
 		/* By definition flush = invalidate + flush */
 		_psr_flush_handle(intel_dp);
+
+rearm:
+		if (!intel_dp->psr.active && !intel_dp->psr.busy_frontbuffer_bits)
+			queue_work(display->wq.unordered, &intel_dp->psr.work);
 unlock:
 		mutex_unlock(&intel_dp->psr.lock);
 	}


