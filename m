Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913361;
	b=HpJOu08a7mGTlcHCUmujgVS85D4EpisPFSYRKTYDlhnBkUqSBIJLMCLG0x0VWXrAITty
	 +mENCJoEyTI0ca8k5dRrOyUfFi/mtXDVoyh50lX231nW2neJdJvZI0tuN46UVfOIm6+IB
	 VyurUP/QmyOEPKfH3E16Cf85jlTZ+l2A35b/vnhtPWUYQlmyfypyiyykIlnRgkvIIo4Wr
	 Ksc7hUfnAPmSIudqKGVktG1EiA+Us/9Iv8Ft/6QnYFoKosu4yap8pNfhhIR9nwcMt3kD7
	 Mc6Rr8wpEJX65SuNiRy2KUk800KCVtJIEVGEfokZJsKFXk97rGPElbn7OGr+dGgBGrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913361;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fTHFgq0civEUdNmy3ojDjzsVevSYrrrGFzm5ZN2JM9A=;
	b=Uv1QnIYI5kfXVBFYBGKLWtRuKxLnNOd5YlA/mSmKy9Qa3g8rYTkUdYsOw+QWn+ZaX8f/
	 FpfF5rjL5qx3ibIF+HMwoqFVaIRnMwIjss58kxbSHgdOBACTgRPmgVZ2+2QCvsxfu90lw
	 BgzUVtg1mAIjH5JCHAEcpQ3u1BDYJBvPHszKWXt55TNwVdHRh2yoQlPsHeLKbpidirtRk
	 Eyvp4VVcrD5zqASUnV8Cx2xaLfqXBDUEuVTtpA0J9sca8tYYw7v5RKXD3my73oyl+9Qei
	 Cdkg3fMWrhMkjhcq9gzj+bpZuDf0hnhPFYEsjvSz8jQ4m3N44+e4s5Di9Idf8HzqbZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2eVV3be1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F388A606A6A6;
	Thu, 10 Dec 2026 14:36:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2eVV3be1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5335F1F00A10;
	Thu, 10 Dec 2026 14:36:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913360;
	bh=fTHFgq0civEUdNmy3ojDjzsVevSYrrrGFzm5ZN2JM9A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2eVV3be1rIwJP6/Bxtu822hhcuVq10TMM1qr14M6HFZelo8aAkBHjbpqXhsK6phot
	 dUNQtSB+RtsiCJa5230jh4EKXGGqqZyWdyhOoOc3psKMj9kzzl1F9MVIrQfmccLtIr
	 q0Z5urxvezK5jxHzgdvi/Uujbi7XSlIg9p0lCtjw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	Juergen Gross <jgross@suse.com>,
	Jan Beulich <jbeulich@suse.com>
Subject: [PATCH 6.18 468/588] xen/pciback: fix config space access validation
Date: Thu, 10 Dec 2026 14:39:00 +0100
Message-ID: <20261210134043.821141086@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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


