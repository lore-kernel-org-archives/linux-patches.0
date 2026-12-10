Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915330;
	b=1f6LHEhsTumWwoMhBSEfSjKRdItE3fI4jaZnRL/pCxkxB1Q0OCTfs3mwHMQfV4nVMYB+
	 SP+tFNITOhjRRsh2GqpqJWQ82kekVNuf+A0Ja2SR/14huR5fMD2l8kBwsPd4I7oItzM73
	 iOltIJ/iCcMi/cGTcwl85qap8xLV4sm996AJfyn12s0AatL7UycertY/Mvp0zEyXKSKJe
	 v1oRvyeyaou6XpBNhQ8ZBIllDowpFhv/tWwqB03U4gzKsyYAQzqDpVoYXtdfZX0+5wIIT
	 v7FMQ3ZKSyMiUMI9pdWSQNNOy/XgHIykzYr97iLB0j0oXxL8ifo0qTewrEmnKFTxMZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915330;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oiybSnEfjLohoTxM9Nat4cNsvu9oCGJeGR2LRguKEv8=;
	b=q3KKFcAglmscX+yPVtEIE1FYt5zSQyo9gkPhBfIFjM/zabc7qICP/NRO0wuhU7vq3As3
	 +7AQLGUqSgJEK4KJImF/wMcWxKPspIGPMP9vhPdAc/qdMdtmumpcrb7qvHA3pCPxAkbFn
	 cbm+vuvle+aJq4+qfcvdzDqrBH2hApSNwhnD81xRo6ELzAu9H+gVseitMnYxLS6BQFHt8
	 cxos8v6BSdVI4uj9k5KWN00hOq7FGIlYADSOF82+viG45BjMymKIpf6wQZQiBL56ihXI7
	 fIK5IGWQgT2JonmD6WH2Lwowm8Id/yletEuVziNUSFS8Hwj0qYzo/Lxv+JNqEfDLu3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P3y3l6V2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1AAB606A325;
	Thu, 10 Dec 2026 15:08:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P3y3l6V2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0231F0092B;
	Thu, 10 Dec 2026 15:08:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915330;
	bh=oiybSnEfjLohoTxM9Nat4cNsvu9oCGJeGR2LRguKEv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P3y3l6V2zOEG34ZFwceCURd5SOC+xOrFGNBOSGHvZqAVUr/Se61M2j8Otbgealcbq
	 qs2RpvTuGU6d1wQUkeW6xpPoFmaavSqXp1/+V3+ueSgY4VzbtrXg6ocSumIelya8k3
	 W/ZSmfd8XFgGTGIemjq+w+BK9hxTMnJIYwxgWIUo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Elad Nachman <enachman@marvell.com>,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.12 584/592] usb: host: ehci-orion: fix the probe without DT
Date: Thu, 10 Dec 2026 14:40:55 +0100
Message-ID: <20261210134046.942308719@linuxfoundation.org>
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


