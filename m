Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915257;
	b=h3ePBF6l+VSIepREYOP7Z6Hua+MJ9+j//QcB42JJdELYbM9+TpsBtXJps5YPXlHs9Aaf
	 Fw4bC/qmHAPZPgR6pDy2wxB2OvEt5oamRBHFl5e8oqfzty8r/an2/ASNVWM4ISh1X31IY
	 SFSiEjBBa3Izne//HogneEZAWl2XokuEMsW4dY0/L9dz64V/D2fFM2lnX+IpwSLm1+iyN
	 RmMqIO5y0Jwimbvw+R874FH7/clZ302DWPT6oNT3KwDmMNBsG3t72/bf8EEvrydXBa+td
	 ElCaNuCV+7rVAEIDOwl+qdU9sXGvLl3KcBvrvOscth01ZWv6c+2YqU+lZLWIHugt8MA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915257;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p75i/egh/NYWzDOuyOJsxuXcX6ZSYmb0FKVN5+RLqHY=;
	b=wzGyv/iGM77T21yCPvJNGZgJIX3RIt8kEjOXCFYhnVum2IUYiamIsjD4zZJUILnGQMdg
	 YzlIwzAu19QUpF0xWdll1nDy9IUtSG9eJ4pZrGSTQGNss7EBUsIQJvuglsJgEe42rKXQE
	 KGEIGu5o/Q8SU+iRCg9wFE4Q2jf4vISZOnZ9mDO80D0bcyHSVGjo2ftL2qTh9QUnbvRre
	 hGDi7JWf8onUMdISsFdx8yBhIdBnCNdHY/hgWTDUWZA9r/GtRd+QFJo6yX4GQdH2SiSSv
	 mPYqS0qCXMsdkeTNajKFU2Wc5Hapw9IGjFI7zG/ZU4KFIHfvGMXcdIK+lX0wntc+Bjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XpHJSfAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEEE0606A31A;
	Thu, 10 Dec 2026 15:07:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=XpHJSfAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B9911F0092B;
	Thu, 10 Dec 2026 15:07:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915257;
	bh=p75i/egh/NYWzDOuyOJsxuXcX6ZSYmb0FKVN5+RLqHY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=XpHJSfAvgMgSn9Hp0jS+YCmrGaccH17/h0xR1QV1w2ASDIjNFXykjmhxFHrjdTGVq
	 zUcCO+cKmu6YC0tbV7C0rqyoE707qD0iYjR0To+QaC84hSxRN8+se2Qd3DwNFT5M2g
	 pNxj7sVXQO5SChqNzeODHGNm5IPjxP7OGT8i3qPs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	Juergen Gross <jgross@suse.com>,
	Jan Beulich <jbeulich@suse.com>
Subject: [PATCH 6.12 521/592] xen/pciback: fix config space access validation
Date: Thu, 10 Dec 2026 14:39:52 +0100
Message-ID: <20261210134045.427487554@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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

From: Juergen Gross <jgross@suse.com>

commit dfcc1c2997bae07570f819a21d1a6cf4c904e955 upstream.

The validation of config space accesses regarding especially the offset
of the access is broken, as the offset should be within the config
space page, but it is checked to only be properly aligned.

This is XSA-545.

Fixes: 30edc14bf39a ("xen/pciback: xen pci backend driver.")
Reported-by: Yehyeong Lee <yhlee@isslab.korea.ac.kr>
Signed-off-by: Juergen Gross <jgross@suse.com>
Reviewed-by: Jan Beulich <jbeulich@suse.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/xen/xen-pciback/conf_space.c |   15 ++++++++-------
 1 file changed, 8 insertions(+), 7 deletions(-)

--- a/drivers/xen/xen-pciback/conf_space.c
+++ b/drivers/xen/xen-pciback/conf_space.c
@@ -104,12 +104,13 @@ static inline u32 get_mask(int size)
 		return 0xffffffff;
 }
 
-static inline int valid_request(int offset, int size)
+static inline bool valid_request(const struct pci_dev *dev, unsigned int offset,
+				 unsigned int size)
 {
-	/* Validate request (no un-aligned requests) */
-	if ((size == 1 || size == 2 || size == 4) && (offset % size) == 0)
-		return 1;
-	return 0;
+	/* Validate request (no un-aligned requests, no out-of-bounds) */
+	return (size == 1 || size == 2 || size == 4) &&
+	       (offset % size) == 0 &&
+	       offset < dev->cfg_size;
 }
 
 static inline u32 merge_value(u32 val, u32 new_val, u32 new_val_mask,
@@ -158,7 +159,7 @@ int xen_pcibk_config_read(struct pci_dev
 
 	dev_dbg(&dev->dev, "read %d bytes at 0x%x\n", size, offset);
 
-	if (!valid_request(offset, size)) {
+	if (!valid_request(dev, offset, size)) {
 		err = XEN_PCI_ERR_invalid_offset;
 		goto out;
 	}
@@ -213,7 +214,7 @@ int xen_pcibk_config_write(struct pci_de
 	dev_dbg(&dev->dev, "write request %d bytes at 0x%x = %x\n",
 		size, offset, value);
 
-	if (!valid_request(offset, size))
+	if (!valid_request(dev, offset, size))
 		return XEN_PCI_ERR_invalid_offset;
 
 	list_for_each_entry(cfg_entry, &dev_data->config_fields, list) {


