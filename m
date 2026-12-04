Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384042;
	b=B3py3M7joHM47VUVObHOzTRdXnhSC+XnfE5c6aFy/PbwrdLLKOVxrOdonaquCYa7/ECi
	 pxeMDtV5SHjvHmrwUF1khaBm7/4oBOAB5WzcoH8O20/c/02da1uijeW7oXIOmuNvnGL5Y
	 29uno0NtxHEMkhtL14X+OsIOdjQAbGhvvP7zLWZtl6UdMfe0ND30NElNKn0FtJOCRk16u
	 vp1v+Dfzu4k+RkxioYZRui6HxrdHL6jIweg7e0HvDH46jpAYPIlUZSHh6tH/q1PVU5Nj6
	 2mbDysc2eOT4dcssvwYSUq417FM4QfEK8Jfag9DB9Filw/maM4qDlWYirnNonHNsrmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384042;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=c4btN9NTts4HrshUnnhgK8yeX1j6ktQoPluahXG2RDU=;
	b=gmpS8DfkXPCMU+IOSb/d8r+g8K1kUJoUerFWO7TyedVAQZ8GYoNGyBoGDh7b3Obll1PN
	 oDSBg/uq3IqG/49qdZU+TJw2Le+eF8wwuU57vfeDUqirhb8lRnnZwYL5Ul9MJQhUY63MO
	 UJUWO2+0+dbEMhETnBBxgecz+99DPB50Bcq9EniTOYHh5zwSwzK2tRQC5CGrmGYY3Ij9S
	 cwmaWMERwEkHMZdvrR8a0ITLQwBs8JYampZbq+veZMUlca0kea+AZBuoNWfYk/CJvlhwj
	 5k/ZwVq8uiNjoL9keezQmDsY0FRxPKaKFq/VLkoRq67ACF1FsChhEgoQA9dWVQHBFOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WmJqc85+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D573606A333;
	Fri,  4 Dec 2026 11:34:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WmJqc85+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51F691F0092C;
	Fri,  4 Dec 2026 11:34:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384041;
	bh=c4btN9NTts4HrshUnnhgK8yeX1j6ktQoPluahXG2RDU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WmJqc85+qbajN1uTEeOSvArElFA4+DDSKN4mkce+JNyZmkivvDXrnE+6bPKrjBFPn
	 KTKVyz2SQzrF6X+lqAO8SLm41XjUbFiPkrA+R4o6TXnDLhs3AnihS3/mRrP4QxsZz9
	 r5/2BtKT9yM0PCX3DFOyYPO8XpQPmLndjUnbDizw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Christian Schmidbauer <opensource@grische.xyz>,
	Maxime Chevallier <maxime.chevallier@bootlin.com>,
	Paolo Abeni <pabeni@redhat.com>
Subject: [PATCH 6.12 472/555] net: stmmac: dwmac1000: dont discard frames with only a checksum error
Date: Fri,  4 Dec 2026 19:08:35 +0900
Message-ID: <20261204100627.247702105@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


