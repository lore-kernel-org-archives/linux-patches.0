Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910955;
	b=dsRIRFgoC1/h+cVtsL19sR5ELdIOUTuS1sWR+Iu1CXJk27QCwIGxZK0VjrY586ZnsK/R
	 8wUDLwVum8gjRlvLxk8HWgXi1lDzOcHEKLWfi0QLLXliLTpUzWX2520RDhz5O5ydguknA
	 qA/5eqo7Y58UMeaVbXwW9ymfO7+HxIZkE9QLwF+m0KKrDp1JgFl8S2RBAD6dA7PpVod17
	 h192Ewd5tN7iXZUsaFvNcvY4E/2wiKSlCWI8q2NB9w+yzG+fJfMIVFli1Kr2YCNbmcDsE
	 hG7zLuNTed1QzNNlqK50qoa+14OAlwCLJ9OmaGI2X0qus67tojsjDEHGJLd/hMeVLjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910955;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Gi6m9T1+G8u6BEB99972oqVqDs849lIwVJHfcvK2N3c=;
	b=B8MTzP48YuaFzekCZbx55KYSocHlOiCP0YuDA6HfLvNtQFxGcCs1pXSEX7bXwgqQc1Wi
	 mH3IixhIn0VYUG8+1jfqpQmJM4qGM3MfI960z7XVvHeZ8gmHA+UqhouD585uIa51zq9uF
	 O/zfR4Fzi/XcrenZf8A4HIrSoMphGzkt1aCMF0i6DwNlUSVAaPfk7X0Spo54ipALlblx8
	 jGlS6cjdc9CHM0fN58ZXWXk7W/kjfFeCtTUujgv6DXH2wDVZstM1+L+7RBniUexlIj5Xw
	 OkK12L6Xhn7OVuLWZuuPOUxMHdriSybmp2EQ1rKFALK3HtpYFYnVbeS3XakMwD7k9IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rwkwH8ew;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E633606A32D;
	Thu, 10 Dec 2026 13:55:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rwkwH8ew
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8237E1F0092B;
	Thu, 10 Dec 2026 13:55:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910955;
	bh=Gi6m9T1+G8u6BEB99972oqVqDs849lIwVJHfcvK2N3c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rwkwH8ewzJvmnpx6hy03DvFI9+rZWO3KEMCQfOSYr0U1q7tltdw+3bI2QPSyGUqeK
	 k2IAdpQ06hubrX2DfZ+OIFJRqHscFGahSxgayZDGGBN363g6pw2paDLA+pZ/IpAa/2
	 oP36tbnrtparv8n64kJaNGIrjfEUZgJmyTf8JNXE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Karlman <jonas@kwiboo.se>,
	Heiko Stuebner <heiko@sntech.de>,
	Linus Walleij <linusw@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 297/509] pinctrl: rockchip: Fix pull configuration readback on RK3506
Date: Thu, 10 Dec 2026 14:37:24 +0100
Message-ID: <20261210134031.226592582@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Jonas Karlman <jonas@kwiboo.se>

[ Upstream commit b4f8eeaa7133a64d8a217dbb33b1716d92e76ffb ]

rockchip_get_pull() is missing a RK3506 case and instead returns -EINVAL
for all pins. As a result, the pinconf-pins debugfs file omits the pull
configuration for all pins on RK3506:

  pin 0 (gpio0-0): ..., pin output (1 level)
  pin 1 (gpio0-1): ..., pin output (1 level)
  pin 2 (gpio0-2): ..., pin output (1 level)
  pin 3 (gpio0-3): ..., pin output (0 level)

Add RK3506 to the case that decodes the pull configuration from the
register value to fix pull configuration readback on RK3506.

After this the pinconf-pins debugfs file includes pull configuration:

  pin 0 (gpio0-0): input bias pull up (1 ohms), ..., pin output (1 level)
  pin 1 (gpio0-1): input bias pull down (1 ohms), ..., pin output (1 level)
  pin 2 (gpio0-2): input bias pull up (1 ohms), ..., pin output (1 level)
  pin 3 (gpio0-3): input bias pull down (1 ohms), ..., pin output (0 level)

Fixes: dbd2317d7b9f ("pinctrl: rockchip: Add rk3506 pinctrl support")
Signed-off-by: Jonas Karlman <jonas@kwiboo.se>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/pinctrl-rockchip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pinctrl/pinctrl-rockchip.c b/drivers/pinctrl/pinctrl-rockchip.c
index de2b34fd22ba6..61e459f718467 100644
--- a/drivers/pinctrl/pinctrl-rockchip.c
+++ b/drivers/pinctrl/pinctrl-rockchip.c
@@ -3706,6 +3706,7 @@ static int rockchip_get_pull(struct rockchip_pin_bank *bank, int pin_num)
 	case RK3328:
 	case RK3368:
 	case RK3399:
+	case RK3506:
 	case RK3528:
 	case RK3562:
 	case RK3568:
-- 
2.53.0



