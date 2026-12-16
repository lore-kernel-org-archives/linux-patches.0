Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436920;
	b=RNtbT0jumogRK19NALaZ9FtbiPxTGb2QWZnXDCQsVpz1UVFgdoDX1vJptTZHq27XHhZL
	 g0hKG4gGxcRwfUxqEmBSzyDje8oXwIs/564e+uLBOV02o5FCAKU9X8ul8yxXe0P2aPDgV
	 RSZhDU197gB5hvnvfM/9hRvgN+Hy+j5Vo/lACXNBLhFJ00LcHIVarQLpgiJ2GjQKFoohR
	 5sDpOqZeO1tZnLBY0r0SSGc7lNVFjSARTpE/ijYPC/YWPADfYiqhMNY5O86c8mT/VddoP
	 BnYwhB9iStrp+nhk+qZvc90Oh+ZXA7mahLF3sT1I3pKLER4Mxj9H9oeaaSG8elLYJZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436920;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aKwIWfxaR+sopu7fyzOAm12Q+YThak7fbRk715qxpPM=;
	b=UW+mBMuB7d5p+YkfAXvscAvNRyHGJY7pcMiOUz5D2pHIBqdt2c6tZ3g4tTJF0Qw0M55W
	 CSQKPig2TZzftaMgjm4POc62jXNIp1g+YBdpL2S2sxFu1iZQSS6N6jw7lTVBILvqLH+3F
	 6rIGQ4B4ouTiA/ka5iYn4FvR2tlUSEE30beEmtrX13PojqJbxP4sauUw2AmfbX6b6QKDi
	 yXjNbuDy+yHLZs4xWL3mXWT7XeAAIFQCbMdIAntYyZiPX2xt7Cw7PsXQCF2amaHYwfd1H
	 wleo5OsZkOi/8vflKmROHJGfPDaouqj5skP/flKNAZbBI0CuXl4JY7oV6Z32rtOb3Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pE61aq6R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26D5A606A31D;
	Wed, 16 Dec 2026 16:02:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pE61aq6R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7ED1C1F00936;
	Wed, 16 Dec 2026 16:01:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436920;
	bh=aKwIWfxaR+sopu7fyzOAm12Q+YThak7fbRk715qxpPM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pE61aq6RA6Lmbre+cJJNjSLqWVz6cg0dfLQda0RLWpJ6mHI4EgLmP8++per/zP+C/
	 s5PNQqQ+qgaiBxnLBTVAVw8pouhGVX0H3xaTf2jRiQq3F72anRgfzvwPDD7pRE5CqQ
	 jl0yysJOdWUp/dtYKY9gZSQTSlIzukEF+iokxo8E=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Grzegorz Nitka <grzegorz.nitka@intel.com>,
	Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
	Milena Olech <milena.olech@intel.com>,
	Simon Horman <horms@kernel.org>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Sasha Levin <sashal@kernel.org>,
	Ayush Singh <ayush1x.singh@intel.com>
Subject: [PATCH 6.18 067/986] ice: remove redundant cross-timestamp PTP command
Date: Wed, 16 Dec 2026 15:38:46 +0100
Message-ID: <20261216145331.240313817@linuxfoundation.org>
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

From: Grzegorz Nitka <grzegorz.nitka@intel.com>

[ Upstream commit 7a1eb6afe95a67f9d2be8ef75d74dfbfd0673672 ]

The cross-timestamp capture path programs GLTSYN_CMD with READ_TIME before
starting the ART/device capture and clears it with NOP afterwards.

Since GLTSYN_CMD is shared with other PTP operations, concurrent executions
will race and cause desync across PHY timers causing PHY timestamps to be
incorrect and resulting in faulty PTP behavior. Remove the redundant source
command programming instead of adding another guard around it.

This was found on an early pre-production stepping of a device, and it was
assumed that it would be required for all E823 devices. We discovered that
this isn't actually required on E823 production devices as originally
believed. The only device SKUs that actually require this are
pre-production and have device IDs which aren't supported by the driver.
We tested this across a wide array of E823 silicon steppings.

Testing hints:
Verify crosstimestamp path, for example with phc2sys tool, on
E822/E823/E825/E830 devices. Please note that the phc2sys tool performs
cross-timestamping by default when supported by the hardware. This can
be observed when the reported delay is 0, indicating that the system
time and PHC time were latched simultaneously.

Fixes: 88c360e49f51 ("ice: Support cross-timestamping for E823 devices")
Signed-off-by: Grzegorz Nitka <grzegorz.nitka@intel.com>
Reviewed-by: Sergey Temerkhanov <sergey.temerkhanov@intel.com>
Reviewed-by: Milena Olech <milena.olech@intel.com>
Reviewed-by: Simon Horman <horms@kernel.org>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Tested-by: Ayush Singh <ayush1x.singh@intel.com> (A Contingent worker at Intel)
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/intel/ice/ice_ptp.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/net/ethernet/intel/ice/ice_ptp.c b/drivers/net/ethernet/intel/ice/ice_ptp.c
index 09e9550096a09..2ffdb0d2a5f91 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -2130,9 +2130,6 @@ static int ice_capture_crosststamp(ktime_t *device,
 	/* Snapshot system time for historic interpolation */
 	ktime_get_snapshot(&ctx->snapshot);
 
-	/* Program cmd to master timer */
-	ice_ptp_src_cmd(hw, ICE_PTP_READ_TIME);
-
 	/* Start the ART and device clock sync sequence */
 	ctl = rd32(hw, cfg->ctl_reg);
 	ctl |= cfg->ctl_active;
@@ -2159,9 +2156,6 @@ static int ice_capture_crosststamp(ktime_t *device,
 	*device = ns_to_ktime(ts);
 
 err_timeout:
-	/* Clear the master timer */
-	ice_ptp_src_cmd(hw, ICE_PTP_NOP);
-
 	/* Release HW lock */
 	lock = rd32(hw, cfg->lock_reg);
 	lock &= ~cfg->lock_busy;
-- 
2.53.0



