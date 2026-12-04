Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380184;
	b=moUf4B+e66iGJOi77HdpmvjhwWHH3uq9H+aByXecceqa0Zo7Rx6MdoG3WNCISBKfxsWw
	 mNpYP2RqjHkIBiCYv2vs1LtNMA9m2v8JF6lI3LBwI3/4nH793nZqdvoMyxvsCHx/16ZqM
	 iY5/5mliiOf+sAhokuUys2yzLN2Wqrjwyrv6NIbi3pkmxinjBaGkOpRXtD5GrEVPa8O+E
	 PQXQj1dIFfQcFLjzq/AbKaln6EKcktSAUAAzuZGaHQG3JdAD/2DI0iLtErikfnf1ulKQ5
	 /DuZhxwtp8wtZn1ORM+ezNC7BxV3JO46Dw4gjrfFjK6nYaI59nuM8uQjtPY6PpmmPxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380184;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZID9yERiNigL3f13WrWjGF4BXR8w3URvgKhrpaxYzJU=;
	b=tFlwj/ealYwyiKqkZFQ9qPc86+RvfvXL1QI98bZeQGLM4jc33qZqXHE9lLQygO2rTzyB
	 JWTXJzpiwOHIT4uoh+N6gAMcCXlLOWlAmge77KZ0tNRcR3qwY5zhuEHMncqwOjJwSPiIe
	 exq+acSuGzxVRv+xJsr+McrtU1vjBZ6ikkNZud1Fm+Vr/Hsx1jpJlUet6GlbFJqytYLTd
	 3FNFWOIewtjhEJwoGwLT64DftzbLBFIS3wCbYpgVhTqwzDL1B7KP1bZbGmuordxKyv01q
	 w74H3XTRWO/SC2Dxc+b9WMYYSYB/86iRVogSVxBrhHNm/766yHne687PC7Es9rxZ1tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="PX/LqOp4";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2E0606A339;
	Fri,  4 Dec 2026 10:29:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PX/LqOp4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA47B1F00897;
	Fri,  4 Dec 2026 10:29:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380184;
	bh=ZID9yERiNigL3f13WrWjGF4BXR8w3URvgKhrpaxYzJU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PX/LqOp4hkCr71VoGfXWya36OyqPTgwMqf8fFIL8J0gluP00FsYxOOUhIODzdaQc3
	 P6dW/7GiahXK5qcUq2Jm8hEYGYpLwPu4DTDr8HFEzbFZHf1NFX7epxs2Ei+i9ujASC
	 EOszP7HGguRyVuBmva24myLk7qbXJZEDaNJaW6es=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mathias Krause <minipli@grsecurity.net>,
	Even Xu <even.xu@intel.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 162/742] HID: Intel-thc-hid: Fix REGMAP dependency
Date: Fri,  4 Dec 2026 19:00:26 +0900
Message-ID: <20261204100639.415290157@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Mathias Krause <minipli@grsecurity.net>

[ Upstream commit 914d46521de1bdd999fb4c6263172c13b2164218 ]

intel-thc-{dev,dma}.c make use of the regmap API and related data
structures, breaking the build if CONFIG_REGMAP isn't set.

Fix that by forcibly enabling REGMAP when this driver gets build.

Fixes: 1b2d05384c29 ("HID: intel-thc-hid: Add basic THC driver skeleton")
Signed-off-by: Mathias Krause <minipli@grsecurity.net>
Reviewed-by: Even Xu <even.xu@intel.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/intel-thc-hid/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/intel-thc-hid/Kconfig b/drivers/hid/intel-thc-hid/Kconfig
index 9d74e53b8c62b..57a1e51cb512e 100644
--- a/drivers/hid/intel-thc-hid/Kconfig
+++ b/drivers/hid/intel-thc-hid/Kconfig
@@ -8,6 +8,7 @@ config INTEL_THC_HID
 	tristate "Intel Touch Host Controller"
 	depends on ACPI
 	select SGL_ALLOC
+	select REGMAP
 	help
 	  THC (Touch Host Controller) is the name of the IP block in PCH that
 	  interfaces with Touch Devices (ex: touchscreen, touchpad etc.). It
-- 
2.53.0



