Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438422;
	b=VA251Z+HqgZWldj6zuiaLmM39QYoQyLmHkyEcMZ7Asu8dtVqSpebPwiVNNxW0fBJmlJ1
	 fanCcvtZ+ptoZAsUdlJVyE9OtWzr9LGzJfv9n+TenHf5tVBVKfJ1GOWgE7HSCWmxkO6Er
	 +9ZSuuIbBP0yeyCi1riLcjtbD7K6pddsrWeMh6G7NqgQ1Bgx9BbfoGnWNnthm1V0JIscQ
	 ZieFP/+3ZGybm6PEVSp6Xecw3MpNRazu2Iza7P6EOrks6dlMW2A8P+SbU1gpG0Y/wi+0J
	 lIXJDbH7qWSbFzNXsH6BZXEMBimc0fS7sS1Rrr1hDVulo75s+M3yWcKYfsprXiR6CWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438422;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iZE+gN41Iw9RyAY/PT9rWNYQD0H12A455YUEbNLn4qQ=;
	b=JQVJBL9e0Pr++O0EPU14u5IFe9t9pn+oalhua/D/nHcF7SPypkFSIDA5in7J/BNI1SAv
	 9JYhukPEhZ83BhKOt85gh1k5fZwQRwDHWCs/Mg+a18l7lmQiMGzhjaK+kL4qHGv5BBtTK
	 25+D/x5R628lBPA799r+6A5n1KIXnbvy22EjQL5UIF2mPbbjIE/7EZkHpTmVL1UKHcCmG
	 Rnqxiy0gqckBCInEeWGSu7jcx9M95AthE+LJtIamiXIAnGiZbg4RUzR6XolNJ81wwhlKS
	 PIzSN/SMG3l0zew36Q5xgx/cvNXTrjrzoXc+Q1fwlDiE2p8ibR9EFvu6UFAcV7CWgWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YFO5Ic++;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBA51606A320;
	Wed, 16 Dec 2026 16:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YFO5Ic++
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B6BD1F01569;
	Wed, 16 Dec 2026 16:27:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438421;
	bh=iZE+gN41Iw9RyAY/PT9rWNYQD0H12A455YUEbNLn4qQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YFO5Ic++cxTRBh8NzEouSkS6fiD5axrq6EAaDuClr7ofWb4E2Q8VNH77/C3kxdrMX
	 J5uJZfFBf56RU+0HOwABt7RbMm/uHcFjiPDR18iDBBrBIKMUk5XcVpfMjrZXZnKO2J
	 MPBDbnlGXdmweY8JFaMhNFAviSi0wAPL+4nZQ4gw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cong Nguyen <congnt264@gmail.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 336/986] gpio: omap: do not unprepare the debounce clock twice on probe failure
Date: Wed, 16 Dec 2026 15:43:15 +0100
Message-ID: <20261216145337.356473313@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Cong Nguyen <congnt264@gmail.com>

[ Upstream commit f90e53a046cea6eaec0e50efb50a9f3957ba9f16 ]

The debounce clock is now obtained with devm_clk_get_prepared(), so
devres unprepares it when probe fails or the device is unbound. The error
path added for a failing pm_runtime_resume_and_get() still calls
clk_unprepare() on the same clock by hand.

When pm_runtime_resume_and_get() fails and a debounce clock is present,
the clock is unprepared twice. The second clk_unprepare() warns that the
clock is already unprepared.

Drop the manual clk_unprepare().

Fixes: 9df982f1f283 ("gpio: omap: handle debounce clock preparation failure")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
Reviewed-by: Alexander Sverdlin <alexander.sverdlin@siemens.com>
Reviewed-by: Andreas Kemnade <andreas@kemnade.info>
Link: https://patch.msgid.link/20261124085231.3696739-1-congnt264@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpio/gpio-omap.c | 2 --
 1 file changed, 2 deletions(-)

diff --git a/drivers/gpio/gpio-omap.c b/drivers/gpio/gpio-omap.c
index 07487424f4da8..368523d035038 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1473,8 +1473,6 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0) {
 		pm_runtime_disable(dev);
-		if (bank->dbck_flag)
-			clk_unprepare(bank->dbck);
 		return ret;
 	}
 
-- 
2.53.0



