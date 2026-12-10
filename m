Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916477;
	b=DPoFMRkSBi3+0+4Xtf/WakFDVyAJ1UGBFGIkz1hMo8+X+5gSgAqTCwOEGi/z4Z3eFS6f
	 cGx6ER97Nptsx3bZqMCtAld1jOUIik8HZvFpj0T3phFF7z+ZNC95UgykSg5ZxeTPU23jb
	 fQeLFRDOuRIPJRSMLJoZ2EXx83bKfF2Z4VL8b+OwI3FaGISOzyqWCL4J0pKdgmRGewsMy
	 55coizTrsbErcg4IYyT3yIJq0DpFcO8V3KHl0n8qen1UfDlkXtSuTkjZGj72o5+I/ybBX
	 Zyo1/7tkS9G7qk0IC9reBECCfuWBNhsydMbHUSe0acllsoG9EbJKG2kf2qGf1sSUDoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=xlTYZCyvlDbeCGdR6eOKmc14omcS/wx7fFDbhVTR6gM=;
	b=H+gUbxlx4eVH9QTcloixnsAHauaIEEI007ZeLT+k+CaL9kAsQXybEKgEWc9ablpnBxlR
	 7B0RwH8o4bOs69hqFZ0vbKNxF5BMvvSpHr9j3eKfF7fvO+k75G4hhME4S7QNjJp4Nm5v8
	 trellZdrltvtijt5Xt3eldJ/OctRHGxhTIP+zBOHjYMvf5+QyFTWc6mB8syqrwpDQqL0G
	 QYrG7XrRHHJ2Zag2SPpvHCNXjwlQ/5BGOAasAJsnTakf96p1Ed0vDLDAgTG7p5a/Cco1c
	 qcf0dbCL+IeBFvIlneqVmYTql96EsfFs869adgvFN7zKDPdmkHA2peUjaumMXA+YQ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eIA76OV5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E22F8606A33E;
	Thu, 10 Dec 2026 15:27:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eIA76OV5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 155C81F00A18;
	Thu, 10 Dec 2026 15:27:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916476;
	bh=xlTYZCyvlDbeCGdR6eOKmc14omcS/wx7fFDbhVTR6gM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eIA76OV57mvHX4/fJ/kjeK+b4+sLfe/ckq+I5rlnM6oiS6ePawksJH4ZB9aRPXScp
	 PLgYGM6tvINK3aD4xqUjqy52w3G2eg1H5XXSJgpwqshax5xHpvsVrAaFS7EwKsViCU
	 UlTrFuTm/DYAYmSCpWLy9zakSQFBblwnCvq+Zeaw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ambica Pramod <ambica.pramod@intel.com>,
	=?UTF-8?q?Jouni=20H=C3=B6gander?= <jouni.hogander@intel.com>,
	Mika Kahola <mika.kahola@intel.com>,
	Joonas Lahtinen <joonas.lahtinen@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 388/502] drm/i915/psr: Re-arm PSR after flush
Date: Thu, 10 Dec 2026 14:38:56 +0100
Message-ID: <20261210134033.447505476@linuxfoundation.org>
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
[ sashal: Placed the re-arm check after the existing DC3CO handling for flips and cursor updates in intel_psr_flush(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/i915/display/intel_psr.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 3533ef97ce58d..c1be091928c14 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -2663,9 +2663,6 @@ static void _psr_flush_handle(struct intel_dp *intel_dp)
 		}
 	} else {
 		psr_force_hw_tracking_exit(intel_dp);
-
-		if (!intel_dp->psr.active && !intel_dp->psr.busy_frontbuffer_bits)
-			queue_work(dev_priv->unordered_wq, &intel_dp->psr.work);
 	}
 }
 
@@ -2699,6 +2696,10 @@ void intel_psr_flush(struct drm_i915_private *dev_priv,
 
 		pipe_frontbuffer_bits &=
 			INTEL_FRONTBUFFER_ALL_MASK(intel_dp->psr.pipe);
+
+		if (pipe_frontbuffer_bits == 0)
+			goto unlock;
+
 		intel_dp->psr.busy_frontbuffer_bits &= ~pipe_frontbuffer_bits;
 
 		/*
@@ -2713,14 +2714,15 @@ void intel_psr_flush(struct drm_i915_private *dev_priv,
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



