Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916642;
	b=KKUHRh+S798oarB7KHU/IL/1lq7OGzLfiy4qpdjipzautVS76nYqLxoQr09zU6fc/iaO
	 MDMMUkL6NO+sr03xcAeBi84MGSskuwaEWz65Du31nLJhjlCmCfFvBzXiHLs5N7ko+B8xR
	 pPLkk9FnDWQr/bfRVtzt6pQ+1YwCG/19Fj4oJ3G6d86szGesJzv6UmycVkUgJ2mir3a5e
	 stT8vYQrm/QLzTc2tlwwuEcPNFDw0wfECmZ/AV1oOZ7UYbPQkmXM8Y4r0Pa7Pukrw5tP8
	 70j4nLG8T59+cI1UJpyJPH3Up4d2cRrBfa9F97FbsN6PAGVSkPwWzd+gGyKYUehsmBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916642;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XMRSuS5U9jlJmlMCbGuwWhn+2pTye4BGY1HXNfoQNEY=;
	b=AMBF607vMDrA7IoYVD9A6nXp4yOM9fZ8vMRbRiHwHxyZGRlUChAhbfeWUiLG0Pr+hb4c
	 dpNu3P1lR/OmMWMWeEj7UbiOgL5cG/wGaQGpRFGM0fwE56IbnqNf34oFmkoFlNzpV39by
	 qwyUgOgiTmc4UG2XCo6ff/6lKIbYdEwZF7rHDMat+cwzGz77uKHAZuvkeTt04xwXcpnyC
	 ovUwiLpFt6q0KhvaHxss8yQlYM+c6RK/B+DfBdKx3q6q2xpPgmktiEBA7Ju5XXVc1CtEu
	 lE1h0bzu8LYjOsxzJ6FEzqrhu2aelU8X0+15rYeKR9uyAQTMTgv5okJZEa8duj6cicA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qV+Heqqz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 260FF606A31D;
	Thu, 10 Dec 2026 15:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qV+Heqqz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3330A1F00936;
	Thu, 10 Dec 2026 15:30:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916641;
	bh=XMRSuS5U9jlJmlMCbGuwWhn+2pTye4BGY1HXNfoQNEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qV+Heqqzl+6JiBKO69yC7/AGdbiF+4elQdsO7GaWcUWS7xs4L3qf1gDQjfirQYj52
	 fm9Ga3+4Zj4EfIc+z2AQCVSGAPyHSk+xVcYNg5hndUp3R5MqNTUlqoU+AeblC0+7GE
	 pA/masRrRk2iF/1w/FmS8uiDHtLHUDLotUIwYTI4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	Juergen Gross <jgross@suse.com>,
	Jan Beulich <jbeulich@suse.com>
Subject: [PATCH 6.6 448/502] xen/pciback: fix config space access validation
Date: Thu, 10 Dec 2026 14:39:56 +0100
Message-ID: <20261210134034.995158459@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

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


