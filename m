Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388269;
	b=s1Qx+6xAFbuDIzWTzGZf//VphgpfwuGBGGPb11lIX/nydTAmr7jmfU19zMbH3LHPviAs
	 ay7ZmEXlSmVscIH4hs5TqY14uY0bajBkYUPluRsUV2TvkdTnMaJgL80lRXXccMKpvg77q
	 n7yCwlM+/CvpDUBshe3skIjkjWo/vcbxoOrN0e3MXgCgBUouLcLrZLWT6aGhkaVY0FSb9
	 DpXew6drv7O79/qxiTuzgHp1HEM2IdTACAd5iftia5cWA62AcEURzvKmgHAHuDy/887wg
	 3ngk5tT2xzuZOmXFvIeuXkuv0FHfTr2H0dtObpbf2a7m6mTv1G1AoSftBFmnzFIoSWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388269;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vr5tUcgE/NDZG76aXqHNqX9Ie2uyadhlRF2wh9sAoAU=;
	b=PTpr5QGGloobUnlT9rKtiMd6W2Of8NukLbSYrwDJD9Y6BX0tZqAfGiHKO2VriLzfTIU0
	 ysn+DUvIK87wXWjst543R4CU+yTTkd8w+xEhck4dyz6f5PT6rVF5kVU96/yCkgxfs1F0/
	 X6wTKXVWUDNSpHHNEedPXPi02gwxCAt3xHh5cHvG191QPGVRrpWmjmzhz9Y2FgjPR6Odk
	 XkQSuChk5UYAE7pzflOOkrhNbxV72LWfkNUViED2RPZhyau075vqvTws8zF1Yu495uVjA
	 M7uUFSNABZ/rG1rSkhDhDOH9ufvsDlji95AK884O4Ki5ih/kwOoZ8mYPiqL/NGgXBNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tVND41Kb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91615606A337;
	Fri,  4 Dec 2026 12:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=tVND41Kb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7E8621F000CE;
	Fri,  4 Dec 2026 12:44:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388268;
	bh=Vr5tUcgE/NDZG76aXqHNqX9Ie2uyadhlRF2wh9sAoAU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=tVND41Kb7HhlBScWKnYO81YEMOHOTZMdhvQ0qrANPh/aJYWyC6+upwqzeidmMgTCw
	 zhrh9TlfPKbc+PXTnMZyOtGtKKKwjrBO29D7wUKGabuB44Ab1h9grBvZFNziMVR4U8
	 T/UM5mM0hI8aMX5IENBKsWMbtEGOheOlHtydha2I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.1 0551/1059] gpio: brcmstb: fix UAF after IRQ domain setup failure
Date: Fri,  4 Dec 2026 19:01:22 +0900
Message-ID: <20261204100658.464182627@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Guangshuo Li <lgs201920130244@gmail.com>

commit baa14758afb3e2828de1f76511edc1de50216f39 upstream.

When devm_request_irq() fails in brcmstb_gpio_irq_setup(), the error
path removes the IRQ domain but leaves priv->irq_domain non-NULL.

The probe error path subsequently calls brcmstb_gpio_remove(), which
checks priv->irq_domain and attempts to access the already-freed
domain through irq_find_mapping(). It also attempts to remove the
domain again, resulting in a use-after-free and potentially further
memory corruption.

Set priv->irq_domain to NULL after removing it so that the common
cleanup path skips the already-freed IRQ domain.

This issue was found by our static analysis tool under development.

Fixes: 0ba31dc201de ("gpio: brcmstb: consolidate interrupt domains")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Reviewed-by: Florian Fainelli <florian.fainelli@broadcom.com>
Link: https://patch.msgid.link/20261026115227.41779-1-lgs201920130244@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-brcmstb.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/gpio/gpio-brcmstb.c
+++ b/drivers/gpio/gpio-brcmstb.c
@@ -490,6 +490,7 @@ static int brcmstb_gpio_irq_setup(struct
 
 out_free_domain:
 	irq_domain_remove(priv->irq_domain);
+	priv->irq_domain = NULL;
 
 	return err;
 }


