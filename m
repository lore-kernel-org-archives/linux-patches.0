Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435864;
	b=bTh6k1pVvEp/XralwpXBKAwKFpdfYDjeo8I0Z2yxVHelSGwtbX6aA94CEUwyQzizLU6C
	 zgVuC7V/q/GGVTk1sknap0QFpCbwFw6iNvki2tqRuVEAU4jbwXXo2H1Ff/QJmEWVtSoxv
	 8Tl9VdnTMnP3LgiZuQXRh3yrcYYipwwvjNY6C1VepPSr1/aAfrOyzbdNTLz2QQJ1nR1N0
	 gXHeTJaAZoT4rJRhCMK3NJKFuw9WqLgxGVD4Xu8kewqn7Nc3dWPyEhUt0y0f10z3NnbEP
	 AQMONE3DI/bgf7IMN1eEoeqc8DdzQwljNYeWwcWWSRR0XYyw65pG+xUN0KYeedcgU/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435864;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q7hzMmnnMeY+WVsh1FrN976hknpw12ubfPr7GoAxG2g=;
	b=utBDe4MKR/x1qvBAtZv1nqEM1bfb7EfrjqYtxRfbJ3wE1BUBxYzrvDyY+WhBn+1SzpRt
	 UK59zvFK8E8maVN3OQlSw/ZSwnA8pB4NBUa1kznGNB8yRAsmobneBn7Pwp8DA2NRZrOie
	 pL6TwO0wFciikDa4jqKTYRPl3sBm7HOoz4Gtc/vs5J/bm44eEqfY5UnkkOmb8Ust/5VwG
	 zHr7SgCfwRlc0JoOHe1lkYYXYmNSCW4slj+dB4uSaJN06wBSTTXDRCv0pkq38B3boS69r
	 Bc/DAAw7w3VIbylYqI/75Mb3wdLQDtMWuqFw1ccosaovTT+o5e6TMgp+Z7h+rfXAA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUrc1gMR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D68F6606A31D;
	Wed, 16 Dec 2026 15:44:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VUrc1gMR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AE4D1F01567;
	Wed, 16 Dec 2026 15:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435864;
	bh=Q7hzMmnnMeY+WVsh1FrN976hknpw12ubfPr7GoAxG2g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VUrc1gMRxX6QIfL3lkTiBblwRLZHk2XQxhgqgKH+9/UHZnSAXNLbwtfUKD+S2MkS2
	 H269f2AUDvEHl68XChGI8WNOviVMBKD2SpP572L9ehdYGOItvGvtzWVItjV4up7GVG
	 4rQ9Oyjbs4BE51qqqVY56A6w+2spr0K4I5xdktpQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	stable@kernel.org
Subject: [PATCH 7.3 0850/1124] EDAC/versalnet: Fix use-after-free in remove_one_mc()
Date: Wed, 16 Dec 2026 15:49:51 +0100
Message-ID: <20261216145404.128197453@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>

commit a95cfe28d0d96b68826498aab90e494b9f6bd22c upstream.

device_unregister() drops the last reference on the device and invokes
versal_edac_release() which calls kfree(dev). The subsequent call to
edac_mc_del_mc(mci->pdev) then dereferences the freed pointer.

Save the device pointer, call edac_mc_del_mc() and edac_mc_free() first, then
device_unregister() last so the device is freed only after all users are done
with it.

  [ bp: Massage commit message. ]

Fixes: d5fe2fec6c40 ("EDAC: Add a driver for the AMD Versal NET DDR controller")
Signed-off-by: Shubhrajyoti Datta <shubhrajyoti.datta@amd.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Reviewed-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: <stable@kernel.org>
Link: https://patch.msgid.link/20261118142213.100581-4-shubhrajyoti.datta@amd.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/edac/versalnet_edac.c |    7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

--- a/drivers/edac/versalnet_edac.c
+++ b/drivers/edac/versalnet_edac.c
@@ -765,11 +765,14 @@ static void versal_edac_release(struct d
 static void remove_one_mc(struct mc_priv *priv, int i)
 {
 	struct mem_ctl_info *mci;
+	struct device *dev;
 
 	mci = priv->mci[i];
-	device_unregister(mci->pdev);
-	edac_mc_del_mc(mci->pdev);
+	dev = mci->pdev;
+
+	edac_mc_del_mc(dev);
 	edac_mc_free(mci);
+	device_unregister(dev);
 }
 
 static int init_one_mc(struct mc_priv *priv, struct platform_device *pdev, int i)


