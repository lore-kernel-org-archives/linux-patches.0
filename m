Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384299;
	b=bkQ1QZ3GmjT0cz+bZ1NRyWedJkiBr3PCD98CR+B4cnn1MeDZElqXEPV6vdzevzFcz1H5
	 wVT7UMlpwQx/cnQc+U6iB10Gng0Y+4OB1AQMdzCgmgWskYbxooNW49b/+XU2dUx9fabMI
	 YgFoqsON/M9NyoryltxS/gO9s9K1Ns7bATciudZ/DaIdzfYVEGH3WhCkd0fRu5R1M9WlH
	 st6Dzpre8M1NELY1CsdEaxiBsboVuu9+ehNGgtRMZrDf8U99Q6sC8XNBULJVx6i6yc6ct
	 ArhYHVxm3ijBppPLrCeD7Gz7h0VF/3zMbq3AdcxaIm9xWl4mSW5TwFsOu51kszVdgvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384299;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3+LAD3IJ17ONQqTaz4Opw/ZosuK4r9uBvaU/Ct2y1jA=;
	b=fyltbCWUBzzfZxVpTEDThSpULdApboF2Q+cUzgwjoacETONZ3rf6Pc4rd2M5bRfsehUK
	 OnV8rqxDhMOSg9HqCGCrb8FhRhM6snStxDhOxw4r0gMPy4KQRpYPERtH6sIlqmSwz0pN8
	 rELPiE2MxzbWZa1OIra0/fR+fcG+czLCHDOgYNCzmrYZaxO/u0Q2KHI3fFQQFexUhwFF1
	 iFqtnaLVpfXX5ryPFmjoDm3EF0mVuN7vY9m3QztR9K/tewbp7JFFaGGCceYYsnLmG1Ks7
	 fvhVNzvLCl6dWXw4GbErkbJU0rjYLxZTXRTrzAjpOJ5zOzbohJE+TqOzboCRKsaQX9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VC+SQbAG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6944E606A32D;
	Fri,  4 Dec 2026 11:38:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VC+SQbAG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D67BD1F000C2;
	Fri,  4 Dec 2026 11:38:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384299;
	bh=3+LAD3IJ17ONQqTaz4Opw/ZosuK4r9uBvaU/Ct2y1jA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VC+SQbAGk6VFJSJ+QwH06t1BeoZLEdP4wb6u+WSeN8sUeSlfN+u8CFmouMvbDRBZQ
	 wRM2DrkvWCFzBI6yOafv3zq4Q3XEhXqSPCK0s6hX+ajogenBtysI7yumhZNkiHUdUz
	 ImEkmb+qrtOPbctOdtk0jF15P3XpnJuasGUclfwI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alex Austin <alex.austin@amd.com>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0092/1167] sfc: ptp: drop the stale frequency reset in efx_ptp_start()
Date: Fri,  4 Dec 2026 18:51:59 +0900
Message-ID: <20261204100704.493437662@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alex Austin <alex.austin@amd.com>

[ Upstream commit 21d4917cfc8b6837c44d8aa186941a6a16ec17a0 ]

FW does not touch the clock frequency state on MC_CMD_PTP_OP_DISABLE or
MC_CMD_PTP_OP_ENABLE, so the driver doesn't need to either. Doing so
just desyncs the driver's cached current_adjfreq from what FW still has
programmed.

Resetting current_adjfreq to 0 here means the first efx_phc_adjtime()
call after efx_ptp_start() reprograms the NIC's clock frequency to 0,
since efx_phc_adjtime() always sends current_adjfreq to FW alongside
the time step. efx_ptp_start() runs on every SIOCSHWTSTAMP mode change,
on ifup, and on the reset_required path in efx_ptp_worker(), so each of
those silently drops any frequency correction the PTP servo had already
applied.

efx_ptp_start() is also reached from reset recovery, but that is fine:
on an FLR or PCIe reset FW does not touch the NIC clock, and on a full
MC reboot the clock is reset to 1970, so a stale current_adjfreq from
before the reset is hardly consequential - especially as it is bound to
MAX_PPB, 1000000 ppb.

Fixes: 7c236c43b838 ("sfc: Add support for IEEE-1588 PTP")
Signed-off-by: Alex Austin <alex.austin@amd.com>
Link: https://patch.msgid.link/20261026123023.3566549-2-alex.austin@amd.com
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/ethernet/sfc/ptp.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/net/ethernet/sfc/ptp.c b/drivers/net/ethernet/sfc/ptp.c
index f5227ae8cc436..6a1b1e03910f5 100644
--- a/drivers/net/ethernet/sfc/ptp.c
+++ b/drivers/net/ethernet/sfc/ptp.c
@@ -1445,7 +1445,6 @@ static int efx_ptp_start(struct efx_nic *efx)
 		goto fail;
 
 	ptp->evt_frag_idx = 0;
-	ptp->current_adjfreq = 0;
 
 	return 0;
 
-- 
2.53.0



