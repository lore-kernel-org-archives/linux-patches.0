Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383109;
	b=nHLMh7blHpJUXXCeDN4y10gMpH0sYnQf9lo98XobXok9005R4m0FB3t3JAFM087E/tNb
	 gb2VTLVa9UMoyhWxmplr1HZp9c3lY0dJ99CCf7Wz5bTbTuocWLpraeiTKsphHGaEsh8B7
	 SBAG72vhY6++pLLNAFw71HTKcXHMexNEEWC9MC0wUXGJd7yTbLe1XfA2SOyLWncPbqSNW
	 H10ue1OqprtzM4MHwShnVDrRDCap7ZUd4FmOzJtc2RrKsA/4lZpKnJP/dXdK+79xwBMgH
	 g6PWZjb0Uakrck77j14zVqnntrabL5T0h6NUBuuOdB1k8jwD3z0YIJoC60TYGr7y4Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383109;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Rbr6VgOZAXoo/XuHDEPDkDX8iBGsiFTcDBJUQMiHlng=;
	b=30BAwL5fj9mw1D4CujaRSkDhPsriP/dh1HUI5oq8iRx9PQ+i/1V019japQr6FzralZKF
	 VNWTIV69sZfNEOfqUq9eBA7bzLtax84R5B1hERtDquwbOYFC5E6r+3+33a0Ii/DCrQjSS
	 3A0Pui3p3M1Ughw/XnfqZIFa34ROblwNpHgO8QBN3huiMXoyF3VF6LpkiZ8iXjvK++Dk5
	 KHqCwstmcct3mjjoIhuVNgoIkiYwAwi0+H7d7XMM4q6nmegFkxXDslh6bgLLhHeg3xvRx
	 pCcdlUDtpQyAs5nXaj872zLXU0C/5EMtKTpjNbikc0aSgNgebABHr3xXRjLhVRrxVeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cgkVhCQs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4042606A32D;
	Fri,  4 Dec 2026 11:18:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cgkVhCQs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC94A1F000CE;
	Fri,  4 Dec 2026 11:18:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383109;
	bh=Rbr6VgOZAXoo/XuHDEPDkDX8iBGsiFTcDBJUQMiHlng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cgkVhCQs8qInT3hgskiFqVyQKaRgoRB5v6EjmT1foJDC4HDxQBxvALvkA3SKLzdH0
	 anCV+A9cf9Gq5kz7DFPQnOWDepHPG0fk8zioqXRSPVuMRly+HN6KtEoG+tfm0pJBNU
	 oBFcrfhCgvXT5lM2LVg/xKOYEK8bWEvapbOWnatY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 074/555] gpio: mvebu: fix sleeping-while-atomic in mvebu_gpio_level_irq_mask()
Date: Fri,  4 Dec 2026 19:01:57 +0900
Message-ID: <20261204100610.085113245@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 42269cdb3d3b46ba6e80f31d0e00d0bdcff1d8d4 ]

mvebu_gpio_write_level_mask() is called with a raw spinlock taken but
the underlying regmap uses a standard spinlock which can sleep on
RT_PREEMPT kernels. Add the .use_raw_spinlock attribute to the
appropriate regmap config.

Cc: stable@vger.kernel.org
Fixes: 2233bf7a92e7 ("gpio: mvebu: switch to regmap for register access")
Fixes: 4d305c227312 ("gpio: mvebu: name regmaps to fix debugfs collisions")
Closes: https://sashiko.dev/#/bug/linux-6bee0c4f-384c-494c-868e-07c420195d13
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261109-gpio-mvebu-sleeping-while-atomic-v2-1-41f070421e70@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-mvebu.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpio/gpio-mvebu.c b/drivers/gpio/gpio-mvebu.c
index 14023051eebe1..4b482d116d04c 100644
--- a/drivers/gpio/gpio-mvebu.c
+++ b/drivers/gpio/gpio-mvebu.c
@@ -607,6 +607,7 @@ static const struct regmap_config mvebu_gpio_regmap_config = {
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
+	.use_raw_spinlock = true,
 };
 
 static const struct regmap_config mvebu_gpio_percpu_regmap_config = {
@@ -614,6 +615,7 @@ static const struct regmap_config mvebu_gpio_percpu_regmap_config = {
 	.reg_bits = 32,
 	.reg_stride = 4,
 	.val_bits = 32,
+	.use_raw_spinlock = true,
 };
 
 static const struct regmap_config mvebu_pwm_regmap_config = {
-- 
2.53.0



