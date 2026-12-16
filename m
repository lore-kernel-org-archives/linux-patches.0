Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444799;
	b=G0poqPbOGa+jL56/KuyOktc3h5pzu2cGoOvmPomrZBymWD9xKzXNRh0AkOhXCrKwFNYC
	 5UssRz2jUyyKifjINhOTBvMmldFdTTJHBP0NrnJ5NLzIqN15WiWQ30X+ZPL7UuxQxhTYD
	 GGrF+2ckNnD+Z24i7EVBQfaZxzSmR0FgpaiTsfbdeFv+gjaRiZxWin9pcY5SIn4+0+kMn
	 vCL1DLIXQxnqxCgzZ5yTOg3vsH68psB0nyuOZ3WB/g4OyoSjbn0fUbGQy4Ao08U+x/XC5
	 hCWhWlzJOtD4OpxWM79ibE7NzggYcqGvnvrC6h/fL+CHJkTk9kMgTgcEGLfrdZ3DgxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=C2zBFWosaGCB0hT5Ne0HlGDj1T0aJISHHrA95Vj/38o=;
	b=sMprvUIctSL2/KBZzjiCbaOfiALGn24GwG9zOuH12rtEwrb/9Kr8DzLY3OYL+wdnwJBt
	 CUu+d0/SVYhSkKhkkG0Q9lLJG+35T5B6sy/hjebtcuCzNReIUoO+5pANCL7+w6QlQkOgM
	 OpryfZZzQi8EQHLKGBn00iy3dGPHcXGqxwQibOnHYdjAmt8lXxIMSzQ0CFzf4TVjGVLNG
	 RK4+iaKAuj9XFHcKG7VEPuynYM7d2RLRDU8yc5l1YTtjKh5yh7+ayieYjM/8ubV88kNuM
	 /IcHXBUqxnBxXn/kGhR39yAmiEIeFAwU0PmxNqG8z2mske6blp318CGJfWQXRlYsNQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p+mynOs2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2D2D606A31D;
	Wed, 16 Dec 2026 18:13:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=p+mynOs2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324CA1F00936;
	Wed, 16 Dec 2026 18:13:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797444799;
	bh=C2zBFWosaGCB0hT5Ne0HlGDj1T0aJISHHrA95Vj/38o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=p+mynOs2jyFO/Fl2+MtB4FhhT8g8tCCCO3XnYDjDjQ2m7d3l0sMRmTRzxTZkdkF7q
	 kCy1A8lhNrEIgxNFXSWpdtuLsjRsxHd1tOKqMPdTgWGV2pe27QGjbgVYbaIrFQY9N8
	 bJuHlcpAL2HFoUYdxZy8Y+QICv5aN/EffTAGj4T8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cong Nguyen <congnt264@gmail.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 234/540] gpio: omap: do not unprepare the debounce clock twice on probe failure
Date: Wed, 16 Dec 2026 15:48:11 +0100
Message-ID: <20261216145252.733081137@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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
index c355b3bb308f1..2e12f3ac75803 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1467,8 +1467,6 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0) {
 		pm_runtime_disable(dev);
-		if (bank->dbck_flag)
-			clk_unprepare(bank->dbck);
 		return ret;
 	}
 
-- 
2.53.0



