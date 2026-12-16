Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434633;
	b=sL/x6OxvqCm5oZJliJy4SHgd+AI3y3JfIpBhO+jO437EeNStXVIoDuAfyLKyAHybWKDg
	 Rl0pfgMhovM3Ri/2Uybgodm4lAKDYLjtUjIHkRhAINzjdDSI21GLWC6vKJtBHvXdMec3G
	 TYw82RfIu0CuJ7Wq2NzwVHHqzBL1hdMrRN/OW8/MDFglWdT+SEFbtJ5i7EBnyEgyhGHo+
	 uMSj4kXkX3JpISY5wEymOf7fLYpVnp9AaiWI45zUoOKPaolI39gBjfWa99IDD2UrBUIpi
	 4njoVZsInW6Lv6iKU8naL3bsLGMKlenM67a1j0gM69wCzufh1C8emhGB7lVglXsu6fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434633;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lQmognDnZTxWvBd+AaTI4o2bIhRrPu2rD0A8/kFiwKw=;
	b=045+SpGni5VMn1cU9BB254sdnUyuauIpKj0trT6aGWmbZo8G2SiQxNrHSVDobdh1tjft
	 UcPTZIk4ibbv4SZO4+oN0C0t3eSA2T9NLIdcZbWeLFGg/pgc19ibvRsiwS/z7K3HbhaQq
	 tAq2Jh5AGI2ScPxRUq9p4RDlmeP/cuitS4uVWc1Y5nAMP2a3m8+Mkn/MgGNt8PC0/7PRO
	 ojaSBBIaTHOEFdVs8+d1lCWuWqzBbvS5kOOOzDkXes/ElWsL9oiOFijRbxAdX3NKPoCfE
	 xiZfW1aFrHOGgns5qt3mu1V1mcwdrmV8AVxco1np0mVwl1H91I4bKfRECYjw+iRZEqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yFa75pRy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9EFD606A329;
	Wed, 16 Dec 2026 15:23:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yFa75pRy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3931A1F00936;
	Wed, 16 Dec 2026 15:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434633;
	bh=lQmognDnZTxWvBd+AaTI4o2bIhRrPu2rD0A8/kFiwKw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yFa75pRyrBSmXT82HilAmpEjmuRwfXvMV6U99ML/Pp5bsdTCocn7peuH1xbFZSIxY
	 6CExExg95v+jkIfqbZIUrWA2Xl5eZqP4IrHcbDo672Z9f9yN1dqbYKS6ZGrAGUj1re
	 c2YAAsZmMGufKZA3utIlVlnZ9YSh3FfX0aAQCYsc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Velkov <iav@iav.lv>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0366/1124] gpio: shared-proxy: propagate -ENOTSUPP from .set_config()
Date: Wed, 16 Dec 2026 15:41:47 +0100
Message-ID: <20261216145351.586229729@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 31678e68f82636a27fbad58ae40054557da4fd7e ]

The gpio-shared-proxy driver does not propagate -ENOTSUPP returned from
the set_config() callback by real GPIO drivers controlling the shared
GPIOs. This can lead to a situation where for an open-drain, shared GPIO,
we take the emulation path on request - ending up setting the direction
to input for the initial user - and then fail to allow simulated output
direction for the second user if the driver in question does not
support using "real" open-drain.

Propagate all errors from the underlying .set_config() call in
gpio_shared_proxy_set_config().

Reported-by: Igor Velkov <iav@iav.lv>
Closes: https://lore.kernel.org/all/20261115-hc4-gpio-shared-od-1@iav.lv/
Fixes: e992d54c6f97 ("gpio: shared-proxy: implement the shared GPIO proxy driver")
Tested-by: Igor Velkov <iav@iav.lv>
Link: https://patch.msgid.link/20261118-gpio-shared-proxy-enotsupp-v1-1-39d3fe4d3aa7@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-shared-proxy.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpio/gpio-shared-proxy.c b/drivers/gpio/gpio-shared-proxy.c
index b2f2301e9e64c..ae5a6ea550927 100644
--- a/drivers/gpio/gpio-shared-proxy.c
+++ b/drivers/gpio/gpio-shared-proxy.c
@@ -186,7 +186,7 @@ static int gpio_shared_proxy_set_config(struct gpio_chip *gc,
 	}
 
 	ret = gpiod_set_config(desc, cfg);
-	if (ret && ret != -ENOTSUPP)
+	if (ret)
 		return ret;
 
 	shared_desc->cfg = cfg;
-- 
2.53.0



