Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389471;
	b=TRBDhgvfHWILFJBVuOg/SjGziYr4DUc2K6K/QtngcLN0sSlvr8ucPdvhpVeW3kIO34JE
	 Cgh46uH0TbiBoLTX+Z6FPFmWFBM+RNazQK/zCBS0BgCS7ulsQB68Z2pBLfzjQclLTyZYc
	 BgnBICTU8w5nW2qm2OjyaI+EH86R7rrdSHz+dpG03nT80+qG/svKaBS5dFF6ZhVa26Myj
	 pSZ8Z6feh56/SFsS8m61dZuw/srETNtrcojYlMtY51lkW+Or7hYufGpiO3y/9VZ7yzake
	 VssN53DmjibgiZSMYAL3uyCO2iYxHW/kods3BjvPgpz4xLPwkGu4aLiJ9teBCxfg5Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389471;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IA1+s8ci/arf8zNUpwWACSK2Jav/OcdRnk2TinsMoRI=;
	b=4wZSGHf1Cbs5wjhWelSYaJcByLZZ1RM2FwBoN+pmmYQyzvjGZClWYTDSuwYupBPTTpLz
	 YfosrSxKRslZqEsf5OsTx9ZTT4wNvQJ9DdnGBWYyFRyKHRDxyq0to2bISGsHD2/G/V0BR
	 4VHuwKgIVMX8CiUvFF5SPCK9CFrxqpY2E9VtP2PzOqTKhR8obX6tXsQQFkIiFDRG4v400
	 E0/bHgWirmt2N0u/BO4JuB+ujGuR/wkoEoIl2sXJjQAHgxetxudjDyjyikqxe2sNr54TC
	 YwRpPhjRzfKUwx7sufBBNeMt3gJzhoQhwPUB023cyir87eLuUeeSd2lBtMdoccQC/rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Msf1MQMj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A172606A322;
	Fri,  4 Dec 2026 13:04:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Msf1MQMj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AEAFC1F000C2;
	Fri,  4 Dec 2026 13:04:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389471;
	bh=IA1+s8ci/arf8zNUpwWACSK2Jav/OcdRnk2TinsMoRI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Msf1MQMjFA/eSVBMI5ne1cKTMRwfGZLAbYH6YrxPiV1rBMNl5cHFmhYYBzIjZADgV
	 P2l3buVOdo0QUagLNWY9FVQlE5AE2UdmvEsi0t63jmX4Ats5xUI6cNw2m0tBZVb2yG
	 IP/RI+Y5e8keWEryLrJNl/j2v45g4pD01dq5NjI0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christian Schmidbauer <opensource@grische.xyz>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.1 1003/1059] net: stmmac: dwmac1000: dont discard frames with only a checksum error
Date: Fri,  4 Dec 2026 19:08:54 +0900
Message-ID: <20261204100709.967954933@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Christian Schmidbauer <opensource@grische.xyz>

commit 596c9408682feba536d7f39de97959807eb3ba1c upstream.

On dwmac1000 with enhanced descriptors, the hardware sets the Error
Summary (ES) bit of the Rx descriptor not only for L2 errors but also
for an L3/L4 checksum error. enh_desc_get_rx_status() returns
discard_frame whenever ES is set, and since commit 1b746ce8b397 ("net:
stmmac: don't overwrite discard_frame status") the checksum status is
only evaluated for good frames.

Return discard_frame only when ES comes with one of the L2 error bits.
A frame with only a checksum error is then reported as csum_none and
reaches the stack as CHECKSUM_NONE, so the stack verifies the checksum
itself. This matches dwmac4, whose Error Summary bit does not cover
checksum errors.

RDES0 bit 7 is not in the mask, because depending on the core and on
Rx checksum offload it reports a timestamp, an IP header checksum error
or a giant frame, and enh_desc_get_rx_status() cannot tell which. In
threshold Rx mode, a giant frame that fits one buffer therefore reaches
the stack with a verified FCS.

Also remove the pr_err that enh_desc_get_rx_status() prints when bit 7
is set. Once the MAC stops dropping checksum-error frames, any host on
the link can flood the kernel log by sending frames with a bad IPv4
header checksum.

This prepares for setting DMA_CONTROL_DT, which makes the MAC deliver
checksum-error frames instead of dropping them in its Rx FIFO.

Fixes: 1b746ce8b397 ("net: stmmac: don't overwrite discard_frame status")
Cc: <stable@vger.kernel.org> # 6.6.x: ee0aace5f844: net: stmmac: Correctly handle Rx checksum offload errors
Cc: <stable@vger.kernel.org> # 6.6.x
Signed-off-by: Christian Schmidbauer <opensource@grische.xyz>
Reviewed-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Tested-by: Maxime Chevallier <maxime.chevallier@bootlin.com>
Link: https://patch.msgid.link/20261114133640.3285413-3-opensource@grische.xyz
Signed-off-by: Paolo Abeni <pabeni@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/stmicro/stmmac/enh_desc.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/net/ethernet/stmicro/stmmac/enh_desc.c
+++ b/drivers/net/ethernet/stmicro/stmmac/enh_desc.c
@@ -221,9 +221,6 @@ static int enh_desc_get_rx_status(struct
 		if (unlikely(rdes0 & RDES0_OVERFLOW_ERROR))
 			x->rx_gmac_overflow++;
 
-		if (unlikely(rdes0 & RDES0_IPC_CSUM_ERROR))
-			pr_err("\tIPC Csum Error/Giant frame\n");
-
 		if (unlikely(rdes0 & RDES0_COLLISION))
 			x->rx_collision++;
 		if (unlikely(rdes0 & RDES0_RECEIVE_WATCHDOG))
@@ -235,7 +232,10 @@ static int enh_desc_get_rx_status(struct
 		if (unlikely(rdes0 & RDES0_CRC_ERROR)) {
 			x->rx_crc_errors++;
 		}
-		ret = discard_frame;
+		if (rdes0 & (RDES0_DESCRIPTOR_ERROR | RDES0_OVERFLOW_ERROR |
+			     RDES0_COLLISION | RDES0_RECEIVE_WATCHDOG |
+			     RDES0_MII_ERROR | RDES0_CRC_ERROR))
+			ret = discard_frame;
 	}
 
 	/* After a payload csum error, the ES bit is set.


