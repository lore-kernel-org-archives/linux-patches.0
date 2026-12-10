Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911191;
	b=y22l4JKL/gVh9LY3+qgrsrIICmnwJghqtnsdeQDv33onIli13duo4X+Zmc/Sg6JqvZBC
	 f8+Azq/vUDoOEyDRAUZGqfZLGvQNrbH9VIGgeFfOjCf8EdQOPfR0i70DM7fG/i4qJ2gb4
	 B+6HymxCjxjJRsf21ELV4qAXBOiMftdoAPDG5evQADJEE70WDV3kJSCLljLJxgg5NUqoh
	 lp8H8sK174ySCp737TzoAV3XG4Fl/MUqqJeCSzwt3LxdquLjFvmp2AyJiOcPGG01CmsbD
	 neBpPx1t5RlELaW0tDPC0hF31D4KDbhTPf9yRlaHqF40/+g4p44p+R+BipTqrqVe2yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911191;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=uBkHyBrMXd06No+mF9lrTtzvKQZhf+fTaKhOd1b2OSA=;
	b=zJG4d7Kwd9ZeNrG3EA55Yms3U/wVs8uRjGfFI6jLV4cfV+uAImzqOssPw391jw5gikwM
	 dyXM6miJr+yC8srt27SXTJBMtP3pIRA6DcNjIuR3PTtj83C/EcsOjkmMP6WEG4Pkr4nr0
	 J9A7x3UxreHIeo4V9mxdH4EZaMTnVbvCUogokJmwn1JZ9yi8fX02SeK/4OiMwYc1sO7LS
	 +aahfGTvBdMUP4szNDYBiH9kmzX5ZY+iSpMh5h/7cqm6jxif9YJ3lZvG+KWTSiiPmO63h
	 ngdSoC1HQ26iLFPhH5FMBaaWj/5J+rFN727a1mOjhEguh+zswYzl8+MNyY0ptnduPxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YBVyI3ZX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D9E0606A327;
	Thu, 10 Dec 2026 13:59:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YBVyI3ZX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F6B81F0092B;
	Thu, 10 Dec 2026 13:59:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911191;
	bh=uBkHyBrMXd06No+mF9lrTtzvKQZhf+fTaKhOd1b2OSA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YBVyI3ZXEZDlWgU2HCyDYHJCPVIWDDNaFVVdUZHyYmJ/IQOESLW8880NvrQHnOxs7
	 zfVbSIwwkF4HopvK6arjaP3qN//VaqA2WBJeGG7/ECvWgOSlsnbxB4SVUd9zIJFNWC
	 DtxmdxNQrmHxnd/YC4jNcZIZCYmdkYzi2eL48rfM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yehyeong Lee <yhlee@isslab.korea.ac.kr>,
	Juergen Gross <jgross@suse.com>,
	Jan Beulich <jbeulich@suse.com>
Subject: [PATCH 7.3 380/509] xen/pciback: fix config space access validation
Date: Thu, 10 Dec 2026 14:38:47 +0100
Message-ID: <20261210134033.434286439@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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


