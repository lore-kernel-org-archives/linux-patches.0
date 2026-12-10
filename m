Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917783;
	b=nLo0URw49Aplw2mbGOV53XkFI77nfa5Es2LCv0cu1uI4pTcsaXx9AkhTgcO1mrvt0SHf
	 0EXoD/2PeM4QTg5thBilvARmed3MbsqsYqMq2mYtyfbbpfbN0U5QwNu6gB51HrzrAmFMP
	 OuT370Isc164E2xRRCW4pZcWXpiuHc2WqM1whyHYV228JNY5dfizMK1wBEIFlGKWvzZom
	 xxvyEPeJweGUsfYbtMEz2h9Hu0mZIFTt8zsD57oRmaZg4du6CK1FGtfBWbNnquql5d9ke
	 tMnj/q+xR/YYiY777KBl1O827cmLxamsThMPZoi7C4cljC/XyV8CnFs9Uzbw8gYqPfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917783;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=P1zQ/ea7EPstCpUa2Q7llrVpmdSQ+31afY8p6uVoatM=;
	b=foPJl0EGGElIu1GMRgHe7MAaxWkv3J3WBL7fq17yVzx6w0TMGnJnCxYvZfORkxwr/jXM
	 nnhTMIzOXaEE1tVNmwSdKk7iSSiwjye2g7t2fCV56QDxloiSGmKqMw+6fmxkKO/OGFr4P
	 01Oqs66yk9bz1D0NkD0ENiSt9LoMJsXscI+p600mjtPL3/WgIDHxMt66T9MGaxKnWi4DK
	 dYw0Sl5pyxGrGNl/D8CfElkfm2E1KmLraJ08rMWltE7SgzYOJOky1gqtPmjnvaTlUec8o
	 1R2/T/O/c/Ak+wOpq5hCwAtOLxZQB1wXRomn1GcbUuPLRL4k0GHqGHLKG31DIBWo3Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IvPTkngB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 543D4606A327;
	Thu, 10 Dec 2026 15:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=IvPTkngB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A76161F00936;
	Thu, 10 Dec 2026 15:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917783;
	bh=P1zQ/ea7EPstCpUa2Q7llrVpmdSQ+31afY8p6uVoatM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IvPTkngBaQ2IOx5qDT88NTT5lNXE03dcIRUMQbLpnZpDmWskO7rWkz02/v+Se5LSk
	 tRinlSCPdcXZmYW6mCkuiTVmD8OzTju4MusppuyYnRkIjnybhGDP6YdMtCnwD+6B1f
	 gW7fVdGiZ9ew4e7LmMIMjEfu41A8ZvAmkLdS3ZpY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ambica Pramod <ambica.pramod@intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 350/443] drm/i915/psr: Re-arm PSR after flush
Date: Thu, 10 Dec 2026 14:39:13 +0100
Message-ID: <20261210134029.399157076@linuxfoundation.org>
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
[ sashal: Kept cursor flushes on the DC3CO path only when selective fetch is disabled. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 6839b8fd61aef..0e8d844bf39c3 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -2401,9 +2401,6 @@ static void _psr_flush_handle(struct intel_dp *intel_dp)
 		}
 	} else {
 		psr_force_hw_tracking_exit(intel_dp);
-
-		if (!intel_dp->psr.active && !intel_dp->psr.busy_frontbuffer_bits)
-			schedule_work(&intel_dp->psr.work);
 	}
 }
 
@@ -2437,6 +2434,10 @@ void intel_psr_flush(struct drm_i915_private *dev_priv,
 
 		pipe_frontbuffer_bits &=
 			INTEL_FRONTBUFFER_ALL_MASK(intel_dp->psr.pipe);
+
+		if (pipe_frontbuffer_bits == 0)
+			goto unlock;
+
 		intel_dp->psr.busy_frontbuffer_bits &= ~pipe_frontbuffer_bits;
 
 		/*
@@ -2451,14 +2452,15 @@ void intel_psr_flush(struct drm_i915_private *dev_priv,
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
+			schedule_work(&intel_dp->psr.work);
 unlock:
 		mutex_unlock(&intel_dp->psr.lock);
 	}
-- 
2.53.0



