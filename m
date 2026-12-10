Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915897;
	b=zVStLVgy23Bwr7sghN7E8tLEspTm/lJNXs00i79l03HKMPruJIyeT6eF7UqxWGMMDk2v
	 0BtPJhanRInf5q4p2CMhAYgaSnXRnO/J1AGc+npzxovglvb+qloPB2Y6UQzNP7m0AXxVl
	 HN9eR/+BB9T8p6fFg3Nl4Pvt7H8MfvkgFQ/7sjq2Xdxbm8YVvyfwB8Q22sXhWOSXUTwsE
	 L17Ldw00E25y7kYnl+Q4Q8utsYYk/tQwQ1aMo2+xEr+8qeKo9zSF/lKCgovo3y+7b8iXU
	 9r0jUhn/KDBqApkgO0CEKddfkxpO4pgbuvZsSoS5e2a9Koc7zkhu60t+sVFMYZ/m7GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ruyry/SHlXvldbHKLSo4NTU5aNz0dubU4phqg5CVXWg=;
	b=IfGADya1aXa5p7LklyoAVbsHfDxKVKGvDR+Q5rbY3qKmnRy/cm06buIT9q3Lj6Vc0i7+
	 /QNd7Wyd2jRs2kedSCSA8PfxyJsCQW+IFZoEvtQM2ffb4bH/vvxdEOgZWM5Jc6f380ky+
	 3xxdEDFRwgC6PGy9RavMoisxTBEi8/mssvFPf5WupcvtiefJVD7wKAlXDwNtcOGk/vJNJ
	 TpmLongfH68yBoQGAy8dDar6RQ+mHk0pByOLsdy3J1xP3A//rTF7fFgEVQT7sXldoLwrs
	 cwAsBi0ZL78a+g5yZ2zQu+d08lY75I6xe71ISPUuNoN78lcCNybrfzebYQqqIsriz1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pAkOLueN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8BA3606A325;
	Thu, 10 Dec 2026 15:18:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pAkOLueN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0D0731F00936;
	Thu, 10 Dec 2026 15:18:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915897;
	bh=Ruyry/SHlXvldbHKLSo4NTU5aNz0dubU4phqg5CVXWg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pAkOLueNd9C/GfhluuNcfNPtXIuNGgK2MBN2pg0VAkqRwT/F70unB86Q2CQF6hQJp
	 W7KWOj3xQzK0e7Sgwa6ZC92DQ/3oaUpE28nsjDoEsaUdals4iwUJ3ebCACUKCaGya+
	 3/ajT9JggVRb4QoI1ghVeHu0wdVC9g4qGOAksTYA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tian Xuechen <202300460064@mail.sdu.edu.cn>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 193/502] gpio: loongson: Fix potential use-after-free on unbind
Date: Thu, 10 Dec 2026 14:35:41 +0100
Message-ID: <20261210134028.326761004@linuxfoundation.org>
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

From: Tian Xuechen <202300460064@mail.sdu.edu.cn>

[ Upstream commit 001879cb06d3a1ace78a2a36f1c8a1024eb39a14 ]

The GPIO chip is allocated with devres but its registration is not
managed. Unbinding the platform driver frees a chip still registered
with the GPIO core.

Use managed registration to remove the chip before freeing it.

Fixes: 70e703e7410c ("gpio: loongson: Create a dynamic platform device")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
Link: https://patch.msgid.link/20261126132802.4091101-1-202300460064@mail.sdu.edu.cn
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-loongson.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-loongson.c b/drivers/gpio/gpio-loongson.c
index a42145873cc92..ca6177a35c6a3 100644
--- a/drivers/gpio/gpio-loongson.c
+++ b/drivers/gpio/gpio-loongson.c
@@ -108,7 +108,7 @@ static int loongson_gpio_probe(struct platform_device *pdev)
 	gc->direction_input = loongson_gpio_direction_input;
 	gc->direction_output = loongson_gpio_direction_output;
 
-	return gpiochip_add_data(gc, NULL);
+	return devm_gpiochip_add_data(dev, gc, NULL);
 }
 
 static struct platform_driver loongson_gpio_driver = {
-- 
2.53.0



