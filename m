Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916310;
	b=gYQO22FtqZI9vjRTzZX0TUO57WCemTHfnPwEDy1FQHBU1HP1mDNtJY0hseQviRkQEoOQ
	 R7zPHC7TJWLKecdI4q/JPBo0Scz7ustKUdrcl3ZePlXoJxnJW6+d0t9K7EcsLEI+o4jSa
	 noOH5VVxggcHVeD9RfeJZXkz41oO/u2ws9vy0uI03UgeTIfPhz7d4lbombTNSIy9jiyB+
	 O2eVXIcC6+/KXCH6MxQqG/3Do2y9pfCMCq0nBVzLJuuSeTOBtFZM2n1keJnN5s8S6TKUI
	 KjVtZlGUyUYQ5hrOIwB0akCI+Hm4cJLemVdpHeKvbRbOWm+vFBcl9QCqqQERgEKaXww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916310;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WY6u6SjPs/o0cDnFEizcZMxyLYxJCtnRrXkW1V4UvT0=;
	b=bpb0c+ww9J1D+UpmF/NFGY/0gG3jLX8F/RJqsgH55kB7U2pNzh0f4Tbeb3O9bLx2+AL8
	 B6rpMPbIcmrX+8KL9g4mCCVXeslqGzhkKeSbVN1SX2socYDrPEvTrn/LhCx5pIe6Evw1W
	 NOBS/Poy/24g+hwx/0io4LP/vAXdz4w8985gu9ZZZsxSAno4Qpverr3vShRkwsLoXooGm
	 rwhJ4eisc0B3oyr6UJdEHnF+0HNRahV1PkpiPWn6nBiSSYwUovUU4rVLJrPsH/dOlzZic
	 SMtNc91tnfnTOEIrt3+9xSrr8CbV93o/jdC9YCpy9JOSnnWhrgxwES4f/bi68Bw1iNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=itpXKB5a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B0F606A336;
	Thu, 10 Dec 2026 15:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=itpXKB5a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D61CF1F00A04;
	Thu, 10 Dec 2026 15:25:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916310;
	bh=WY6u6SjPs/o0cDnFEizcZMxyLYxJCtnRrXkW1V4UvT0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=itpXKB5aTqGX63sBeio5y/irllKwfogEne9IulN2E3wGzRuYxb9fECU++LdavIa/s
	 tbCJ30W78caJeGgzVOgaI9L+8sCbp3K8iKhyv4+TYpTwDrQkw7j5pGsoN76um7Hycd
	 NH6dT6qAiZP4vVBfslvxz5xhSeU636UCNCahgzsk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	=?UTF-8?q?Antonio=20V=C3=A1zquez=20Blanco?= <antoniovazquezblanco@gmail.com>,
	Alexander Usyskin <alexander.usyskin@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 332/502] mei: me: add ice lake point LP iTouch DID
Date: Thu, 10 Dec 2026 14:38:00 +0100
Message-ID: <20261210134031.980555122@linuxfoundation.org>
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
[ sashal: Used MEI_DEV_ID_ICP_LP_3 and MEI_PCI_DEVICE to match the older PCI table conventions. ]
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
index e2dadb93743d0..52483536e18df 100644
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



