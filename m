Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917580;
	b=NlD+aiSpJJTsA5/Lnfo3lIdvH+FxAiu4F1wgCA8p2OeKIwivuaLdxToSuSD+3NpObARr
	 KKnePk10cKi9236vtKy9ryd248ASDdzWcfmswK6e9L++L3xCmmNHdh99qCFSOILPEZquN
	 JRLE/Vf93OUPLdFzBj1ioJwKeB3XhRy+rQHOgnCSD2dhWVs/2sheUpb3IB2teGqCHRhGL
	 YBX5KnTccD+QSXUZWQ9TifEcIu/vR3xwVSta+HEq/HC+wNKIRr88MylhCfCVafeqqkeYn
	 Gjb2x32N1QfYYYzGBRSM8cIpM+FwPV2xWaJmeBrotBRR63ciq5en5AFTpPPdNWQ0J6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917580;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jJjuCBQQI0Fz9CxxvvpCTxeCoJa2s/zZVziXB56BDWo=;
	b=DeDMc6nRaaE/wktSqpOjTEoVXqfXJd9VdWDLrOn5qBb1R7UGHro0RT5preWdOLar7UR1
	 stMJf2alahduM0ii74+z7GIVZ5BmU2N8mJ/qEGiokx6j0WdW0XTBS8McQRFFiz3IuvrDt
	 TL0PFadK9J6FjyCA93//X2FqSlh9BTPjt7OOaEolQnIWt4XQSiaM3pnkYrtil7yt8cWEj
	 4vNsPtobbjBX2MJu2R+23NkTGemf3UTw4gZh5K34OseI68PTC/3z9Udb2EfjQ66v3KOer
	 +WNRmA5V/emZhzqgXwRf8o+UOlBs1MftfLrGM7cMfnUbAG8emjhmGi8lQo8TZwqP00w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2KxS1S7B;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCEAB606A31A;
	Thu, 10 Dec 2026 15:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2KxS1S7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1DEB61F0092B;
	Thu, 10 Dec 2026 15:46:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917580;
	bh=jJjuCBQQI0Fz9CxxvvpCTxeCoJa2s/zZVziXB56BDWo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2KxS1S7BS3/2vRlXw700zOXgDkQQQVXqQFFaUCS3tGXFBaI2VkCnaJlieTqGCdgW2
	 S+yEfjBcD7+lBHv82DTFhS1E36jFANC167XwIiBn/+cTLJPqDTXR2AAGlyc0X+x+Gy
	 OxKE3gGRGggrWz++mZ7hktZnS21lcOpdMPE/kpdo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	=?UTF-8?q?Antonio=20V=C3=A1zquez=20Blanco?= <antoniovazquezblanco@gmail.com>,
	Alexander Usyskin <alexander.usyskin@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 281/443] mei: me: add ice lake point LP iTouch DID
Date: Thu, 10 Dec 2026 14:38:04 +0100
Message-ID: <20261210134027.584125314@linuxfoundation.org>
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

From: Antonio Vázquez Blanco <antoniovazquezblanco@gmail.com>

[ Upstream commit 73383d06da9a1ded4c85845407cb4029aeecca39 ]

Add the device ID for the Intel Precise Touch & Stylus (iTouch) function
on Ice Lake Point LP. It appears as PCI device 8086:34e4, next to the
regular MEI function at 8086:34e0, on Microsoft Surface Pro 7 and
Surface Laptop 3.

Without this entry mei_me does not bind, the touch controller is
unreachable, and neither the touchscreen nor the pen work. Users
currently work around this by binding the device by hand at boot:

  echo "8086 34e4 ffffffff ffffffff 0 0 9" > \
          /sys/bus/pci/drivers/mei_me/new_id

where the trailing 9 is the mei_me_cfgs[] index of MEI_ME_PCH12_CFG.
That is fragile by construction, since the index is positional and any
reordering of the config array silently changes which config the device
gets.

This ID was first reported in June 2020, together with Sunrise Point's
0x9d3e, in "mei: me: Add itouch device IDs for SPT / ICP" [1]. That
submission was declined over the server platform ID conflict, and the
Sunrise Point half was subsequently added in commit 372a829862e5 ("mei:
me: add MEI device for SPT with ITPS capability"). Ice Lake Point was
never added.

Use MEI_ME_PCH12_SPS_ITOUCH_CFG, so that the device is reported with the
correct kind and the SPS firmware exclusion applies. Note this is not the
config the manual new_id workaround above selects: it reports kind
"itouch" rather than "mei", and it does not set up a DMA ring.

Link: https://lore.kernel.org/all/20200601155954.764558-1-dorian.stoll@tmsp.io/ [1]
Cc: stable <stable@kernel.org>
Signed-off-by: Antonio Vázquez Blanco <antoniovazquezblanco@gmail.com>
Acked-by: Alexander Usyskin <alexander.usyskin@intel.com>
Link: https://patch.msgid.link/20261029084859.4537-1-antoniovazquezblanco@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ sashal: Used this tree's older names (MEI_DEV_ID_ICP_LP_3 and MEI_PCI_DEVICE) in place of the upstream PCI_DEVICE_ID_INTEL_MEI_* and PCI_DEVICE_DATA macros. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/misc/mei/hw-me-regs.h | 1 +
 drivers/misc/mei/pci-me.c     | 1 +
 2 files changed, 2 insertions(+)

diff --git a/drivers/misc/mei/hw-me-regs.h b/drivers/misc/mei/hw-me-regs.h
index 1992784faa09f..19aaff4e2c309 100644
--- a/drivers/misc/mei/hw-me-regs.h
+++ b/drivers/misc/mei/hw-me-regs.h
@@ -92,6 +92,7 @@
 #define MEI_DEV_ID_CDF        0x18D3  /* Cedar Fork */
 
 #define MEI_DEV_ID_ICP_LP     0x34E0  /* Ice Lake Point LP */
+#define MEI_DEV_ID_ICP_LP_3   0x34E4  /* Ice Lake Point LP 3 (iTouch) */
 #define MEI_DEV_ID_ICP_N      0x38E0  /* Ice Lake Point N */
 
 #define MEI_DEV_ID_JSP_N      0x4DE0  /* Jasper Lake Point N */
diff --git a/drivers/misc/mei/pci-me.c b/drivers/misc/mei/pci-me.c
index ecb146ecc23cf..5f6c1f569c9dc 100644
--- a/drivers/misc/mei/pci-me.c
+++ b/drivers/misc/mei/pci-me.c
@@ -97,6 +97,7 @@ static const struct pci_device_id mei_me_pci_tbl[] = {
 	{MEI_PCI_DEVICE(MEI_DEV_ID_CMP_H_3, MEI_ME_PCH8_ITOUCH_CFG)},
 
 	{MEI_PCI_DEVICE(MEI_DEV_ID_ICP_LP, MEI_ME_PCH12_CFG)},
+	{MEI_PCI_DEVICE(MEI_DEV_ID_ICP_LP_3, MEI_ME_PCH12_SPS_ITOUCH_CFG)},
 	{MEI_PCI_DEVICE(MEI_DEV_ID_ICP_N, MEI_ME_PCH12_CFG)},
 
 	{MEI_PCI_DEVICE(MEI_DEV_ID_TGP_LP, MEI_ME_PCH15_CFG)},
-- 
2.53.0



