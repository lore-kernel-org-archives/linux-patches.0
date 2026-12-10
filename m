Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913672;
	b=UvZeWwG1YDJ5gdfkgc8kgSOdt4EM43g+FxrJGLAHZqtCt8AEJqnllwnC86XHv0Ar4h+t
	 1/fzY7oT0wDBrREO6zbxnQ5g6qHbeK6Nhi89sqikXxK98Bc/6zJhc5KpdIxeHhm/7TPpF
	 cvZH7vVaP9VTB4s/pKnpNWXSpM8dekIQuAfFsFJ1RVLbHwo0vDBrerWPoK5yzu6QljROj
	 mQT6E5NyAMhp+SVG8F2XBvtWIWHYgFvt2CLoFTkuMNOKdE/P2MuIdwID2UA+//rPXcHrA
	 82/B3QJ2V6eVlN8nP6XgLOSs+MDRQQQ2gRLqyecVkXVSG3v2OPtV4l+HkyoqpxKw4SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913672;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1Iwd2JcYiEGpP8MyINnpAHZKXafJ1gH4Qw+SgjupH6w=;
	b=O9CMQ+vUc5SEGFxBaDMyXgf5gGaQMl51MBDOAcvUoW5JQo3BJzXVYUy3ySh/oyYvqFql
	 qHEecImIPqpOiT5nJuAIDMKv9ps7soYRNX8FlV7QAS3J/54WZkbywX9WT3BG1SV+p1am4
	 4ms0bsB/Ixu1Zib0MxkOOvwRD88TOs7oGnnrDeaCz5y2EEv1Ng7f5zdJYDuX2Y9krUu87
	 4DsF7cHcNil33MqY0TgmwKLkhK6H3ZQQcnIHz2MSj8rnJgMpdodcJc1k1zXxSskmX1nYf
	 sepPerRg+D1l4yTjI2Mgg/XrnmvgOVcjMXRpg9IIcnlukQHMgzhrr7ywLhgRbFP+JwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HaIcoH3z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35D4B606A334;
	Thu, 10 Dec 2026 14:41:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HaIcoH3z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3F3B81F0092B;
	Thu, 10 Dec 2026 14:41:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913671;
	bh=1Iwd2JcYiEGpP8MyINnpAHZKXafJ1gH4Qw+SgjupH6w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HaIcoH3z64M6hZn//OmeYWls0Y26qNJwBZnHgZifcW0/UY8k2R8tnBCEGQzLnDNB6
	 cFEb999tuXOjy+q5KK06a/nTCJpY1NIYthg0+Xk/9mrTfI3PIsKe9gxcYEo5oIKjQS
	 X7p7Io/rfpllWClziwWHQbMCfnyn0Hwow/udJHTQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elad Nachman <enachman@marvell.com>,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.18 580/588] usb: host: ehci-orion: fix the probe without DT
Date: Thu, 10 Dec 2026 14:40:52 +0100
Message-ID: <20261210134046.567957873@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 9ec58903a6edd763948653d1b04d3515804fccbe upstream.

The Orion5x, MV78xx0 and Dove board files register the controllers as
platform devices called "orion-ehci" (arch/arm/plat-orion/common.c),
which are bound by name. of_device_get_match_data() returns NULL for
them, and ehci_orion_drv_probe() dereferences it to get the DMA mask.

Use the 32 bit mask, as before, if there is no match data.

Fixes: c63fe1cc7093 ("usb: host: Add ac5 to EHCI Orion")
Cc: Elad Nachman <enachman@marvell.com>
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Acked-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20261027-llm-usb-v1-10-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/ehci-orion.c |    6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

--- a/drivers/usb/host/ehci-orion.c
+++ b/drivers/usb/host/ehci-orion.c
@@ -220,7 +220,7 @@ static int ehci_orion_drv_probe(struct p
 	int irq, err;
 	enum orion_ehci_phy_ver phy_version;
 	struct orion_ehci_hcd *priv;
-	u64 *dma_mask_ptr;
+	const u64 *dma_mask_ptr;
 
 	if (usb_disabled())
 		return -ENODEV;
@@ -238,7 +238,9 @@ static int ehci_orion_drv_probe(struct p
 	 * set. Since shared usb code relies on it, set it here for
 	 * now. Once we have dma capability bindings this can go away.
 	 */
-	dma_mask_ptr = (u64 *)of_device_get_match_data(&pdev->dev);
+	dma_mask_ptr = of_device_get_match_data(&pdev->dev);
+	if (!dma_mask_ptr)
+		dma_mask_ptr = &dma_mask_orion;
 	err = dma_coerce_mask_and_coherent(&pdev->dev, *dma_mask_ptr);
 	if (err)
 		goto err;


