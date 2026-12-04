Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385542;
	b=b3zDGkLTAGJhUQgrWBXBZK8/tpneK8+jLH/GR0L3rcBiQcLS2ngZLFUHHdWxYA9rjNuN
	 kV9yXOQWoe/GvDk1pqf36TAxY/YIlqKK+grtQLd8bDM2Q2OyQNCQlS2b0yBmAVaWFoU4j
	 VvfSq5UC6kAQmcbBr2QKGo5jXMVrjkWuqvNRVUmCRz3orkD+iPia/gG8HjrkbTNTp4d6y
	 Cr3w9UKYithMlF4goWPrWw8TKZUk53BlR0kBOi1TDnIMn19MDQXLv1+BEOCd9Lmx6vbKZ
	 29w20/uQVbkYAnSgtD65V4QSoNqE7K2QT8CSVIUR2QPuoHCGTxw3iTgQIQyEdjZ+bqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385542;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Bm5vtGPG+LcKWKj2ifwJCXPf1uIgrdEDtIyalmr/UZY=;
	b=aXgCcHpiQUbZWtRqV+5hJ5G+HFUDtUlHBjI/lmP7ZrRbP9FjGawah3rYxhjg8jn/fj4y
	 Ym50TpedDqayqUBMX2+JIU8AQplRHc5btcY3XYjDyMZxze/ceoPoBomvGjAsgwSX2ep5M
	 TmoAXl+JtMfE1i+KKY6QQ1NZcFCb46l2p5Tf3lZ5bLhJupiHef2ZqOmrFKoo0VrMdzbv2
	 FOZZUypMRC7+phjNBpVUmN7NZ9rPe59SDqPZ6tIcunhs+8vaH36QEZf3t7MfNkf0RpoL1
	 nLmcqsZKY/aL89owAig1o8qPmEvWxkjijQhQAxK7YSM6L4LvuM1S//4tPop03hKcH0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NLSAQwD2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0DD2606A322;
	Fri,  4 Dec 2026 11:59:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NLSAQwD2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DB5341F000C2;
	Fri,  4 Dec 2026 11:59:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385541;
	bh=Bm5vtGPG+LcKWKj2ifwJCXPf1uIgrdEDtIyalmr/UZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NLSAQwD22/mRRkxJqwh3EzUH7FTWbuZDkx4o2O2w6aWEnS8Xn9YyiABzdc33g6Xm2
	 OhmPNFWuLUmmEeKYT1CAOnzQdc+QoVFgXvD0oJhXAPgfdkSf7g1fQ5OVy2nZVEwSUC
	 ALckq4VvOtn3N2hIwRvAsCRE3mBSUxH80mx66+HU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.6 0586/1167] gpio: brcmstb: fix UAF after IRQ domain setup failure
Date: Fri,  4 Dec 2026 19:00:13 +0900
Message-ID: <20261204100717.314791614@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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


