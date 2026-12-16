Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441135;
	b=FGTyTZU7+qThE62RheYdJ6L3jPVp8HFT5bk8wwFLMyvn1Ob1n7ageX2LvzjuFe4W4FaX
	 vBvFWrfXvf4HiPrQT8B35BS5COQHboPtTzrzSERbLJj2iwjj9goC0+qQTNUND6+Ca6HM4
	 A9Bv1P6RwYFQdvjBxsDolXVEqzl9ToQ1thpLzDuhV+JDS1c742YKvZBgwodHU+EQwujB2
	 84BHUaJEKupOvCJkuXVZcKte80zqzTKtDbWkwwwRZUoK3kQAW11LXPsNrNt1JYvpyqVXs
	 YW8KrnSnSUQJK816PL6HZ0RpmzX2WgxcioQ680754auXm3tyTFv59hC2YsovxKdGVxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Xh53zammQIzn99asx8xkn6jlaZ6hG6/NgMp/DBntB2w=;
	b=07WvNvFCt8gSqEihSysk8r8jtVZw7dwHGsltYyJiM9eex8VZviE0yuh1tdqmiHX/kOYb
	 jOFDNAxtu3jcc83IRWiL1chKKx73dYOZM4ltSpi2wfpibN8+Ea6EecgkchdFYx9ExwcMq
	 aSht7ecsFJAVDmi/KyOtybaCIvzSOD26M7uoOU/7hu+4Wd2jLO87ziO8RwKbuoYJUkQec
	 ZB6hDNmVCDO5X8VpDflq/5FtVRG63pXZJ6zLO/usj2ja3Gwf9drzjYPHdo8Q3F8lyKjSd
	 T0nITvmw77gricyo4JPWUKmEsu7XpFEo2qke+EGovlcseqYJmO57FmHjLk/ShXqmNJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hpw4xQil;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63568606A31D;
	Wed, 16 Dec 2026 17:12:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hpw4xQil
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B0B9F1F01565;
	Wed, 16 Dec 2026 17:12:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441135;
	bh=Xh53zammQIzn99asx8xkn6jlaZ6hG6/NgMp/DBntB2w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hpw4xQil/FmGKprolhH5/Yy1WteywDZjfpOYf7aFDQiNtUcCg0uvppelPD6hTVdbB
	 eMtOjD9KdN94pfvIZNM9j9YjsQdAwIj5fWiEeRIJ983u9V1wqCuy/TA4roaNKrXzZG
	 tH/vb/yuCXmJSDr/N0luSrcrTrTBNLWv2eK5BKCM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cong Nguyen <congnt264@gmail.com>,
	Alexander Sverdlin <alexander.sverdlin@siemens.com>,
	Andreas Kemnade <andreas@kemnade.info>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 317/747] gpio: omap: do not unprepare the debounce clock twice on probe failure
Date: Wed, 16 Dec 2026 15:46:27 +0100
Message-ID: <20261216145314.504738094@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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
index b9d7b45434b6b..9acaa8aaa567d 100644
--- a/drivers/gpio/gpio-omap.c
+++ b/drivers/gpio/gpio-omap.c
@@ -1469,8 +1469,6 @@ static int omap_gpio_probe(struct platform_device *pdev)
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret < 0) {
 		pm_runtime_disable(dev);
-		if (bank->dbck_flag)
-			clk_unprepare(bank->dbck);
 		return ret;
 	}
 
-- 
2.53.0



