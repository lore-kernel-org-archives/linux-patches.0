Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918028;
	b=LjDW1F1dOoou9/8Zds4LUBoYaA3+OVr+WDEyaBYkKKSIy4KAnIcf8LgnweEmvvDDAB9S
	 4X7Bl+OSqrch0osweV4IFB5lMNAUgaEvhAEEgxPWmaV1VrN/c2rdb878qr/LbWd2FuiyK
	 xcqpXnCulERPhLJJe4tjFgLibkVT8WtQ2uS9eWfCqDCdAFiM6CcRY/1wHFI5RbDaIFuiz
	 Al7pn8WPefLnLrpl7O3++gBKKMxjoKrjJeiRbGOYQlUB3fq56wb9hY/lxDNn3aQmklg+Y
	 aeYLtCl5nmWpgWwz6rJJlNUcVp00GPmB6rbhIehISCZbBYy5shdVmFaxuAaWTqrXk7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918028;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=e8iipgrUWxMarPEW3AQbE4ibrz4VfAZPsZSlCCRRogE=;
	b=MjgQltVIp/GtoIFHxGpxoSiudtm9ycal+UCkGHx4nKBDb1fs/aGsKvZ2eouP4XScDYEz
	 re8rwaGpG7VpBDhAk+FWYuK5+uyBBgfBtwj+alYu5LcIjfAzZfEYXzX4EKzzkeiZLo2Yr
	 a4YCz3h4ISMJPOb5/xihOVx21S8QV7ij2hgxrVnV7mOWQq0PfLiroxoAa5GZXn30cV8xS
	 5ogsAGGjN/91JnaD2+2kUgPY2XjursRprg/5hJ1Jj6/9wSP+EH5h9cYKmsXWDkgDl3Feu
	 h9wGwNSntI0p3fdXR/ZEXLMAQChHK+jEih5Nc0jrt6DOMNu+Ja4xnA6fBCWqf9gtYSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xRV75mVQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64D23606A339;
	Thu, 10 Dec 2026 15:53:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xRV75mVQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ADF671F00A07;
	Thu, 10 Dec 2026 15:53:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918028;
	bh=e8iipgrUWxMarPEW3AQbE4ibrz4VfAZPsZSlCCRRogE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xRV75mVQx1KW6+KAeLa2Rk2V2zj2eMNAUlPQ9oWMLXVxPXcF2MQFoAmJ3V80nng+z
	 TsMRkLVZoLNbCB/eGNXx6ss215QeEoKmwwnEJTa6ZnkQaIrP1L8Bjnyb59s+n+5O/x
	 TwVnTkfTLX9rPHWHfqyfbdfKDgisqfHTJFqqtKw8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	Juergen Gross <jgross@suse.com>,
	Jan Beulich <jbeulich@suse.com>
Subject: [PATCH 6.1 400/443] xen/pciback: fix config space access validation
Date: Thu, 10 Dec 2026 14:40:03 +0100
Message-ID: <20261210134030.703098385@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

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


