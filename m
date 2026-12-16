Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797432988;
	b=dsag90Wsj45ja86B+aQ6/YlS8feLOjSxTRmBD7M7CfIpuIxNXyJaIeJM43vrNaoDX+uL
	 p5/jPwiupfKQNywNNWFghpqsa5jvQ6BREXYQ8+6k7Na8RCRvtcuAquKTeO6aMD/cS34Fq
	 QWhWGOgXM+m+Tp92hxGYQNclt0LGo0vTbk1AZ/3Zv5Qxna6RcybrrEjBROEbb5TpyMdt9
	 Iz6WBnr5aMZROQSiUzuaA2UYd3TUNY7s1yrLllxGMfVE7yI4XtVPiHYjAutCy3+duVWqE
	 +c6NdxLgRvlbRLiwLDeR0Vm8VKnalUsg/SJVu+qLlyRSgVXmC/x+c91Z/lWQk31Pi9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797432988;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9n6U/U1yFqRvDn0QhXNCKwWmSdRgmlpN+jkk2A4zFcI=;
	b=wxGtxjFkQ4TT/jCPqnzsStXyUCqchf8U2cbPnJda3+1Kmpxw4h9FY+pRlOfmkHhKXXwz
	 0KuTxKZFakIdQfWdIa+4c3W5aRe3Xjn9/Ioa1lDXjmatEXyworqGlRaMXRf8jD8cXPTGm
	 rIAd/Vh7qkO10SIzuQZKKPLtbECrtme4ilr6uj060zbvEe7SEhb9nd8srmSgGPGlFD+L+
	 gB7nNFgTQ5IfLu5fjXnK2Gmx0AB2JbNecxEx+kBhcPEImGbuy+rvPwIal5BUWVj09pFw2
	 G7mXbNB/VOtwoznsL88Ta2hcKKz45GR1YqD+GjChI+cdmsW8vYVt6gH2bUkyNfZsLuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hEc+esM3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8D4E606A322;
	Wed, 16 Dec 2026 14:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hEc+esM3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E9A51F01565;
	Wed, 16 Dec 2026 14:56:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797432988;
	bh=9n6U/U1yFqRvDn0QhXNCKwWmSdRgmlpN+jkk2A4zFcI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hEc+esM3/5E0oPqtLabSAW6yDx4lEsgzpW/Hovbz5dKpI1e+XvOlrJZ/WnDRKFHtE
	 WTT9AusxcPSqg6VUvw7pub5UnUoojHVgFPKeRTx+El993/dtDGG1jKMieoGDYCcgmg
	 bD8cyA9Txrayum2rhV108yC1uYKZTDPsN9kDlb1k=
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
Subject: [PATCH 7.3 0046/1124] ice: remove redundant cross-timestamp PTP command
Date: Wed, 16 Dec 2026 15:36:27 +0100
Message-ID: <20261216145343.837853255@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

7.3-stable review patch.  If anyone has any objections, please let me know.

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
index 07c315f3f5a1d..2d2d358a66335 100644
--- a/drivers/net/ethernet/intel/ice/ice_ptp.c
+++ b/drivers/net/ethernet/intel/ice/ice_ptp.c
@@ -2180,9 +2180,6 @@ static int ice_capture_crosststamp(ktime_t *device,
 	/* Snapshot system time for historic interpolation */
 	ktime_get_snapshot_id(ctx->snapshot_clock_id, &ctx->snapshot);
 
-	/* Program cmd to master timer */
-	ice_ptp_src_cmd(hw, ICE_PTP_READ_TIME);
-
 	/* Start the ART and device clock sync sequence */
 	ctl = rd32(hw, cfg->ctl_reg);
 	ctl |= cfg->ctl_active;
@@ -2209,9 +2206,6 @@ static int ice_capture_crosststamp(ktime_t *device,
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



