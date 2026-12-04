Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382129;
	b=y5aIlC+5BV+XPd42YMu9utQhHk+Vi17SaF4l9loq1Vp9eO6cVDvz876YqqWtk+8/EbEt
	 DdAgPjiTQE9yz7vIWfoocdYAUYtQjBE/h662rsAmB2g2F8YPN5B27xlKwswA4ANTgaa+6
	 raA003pAP/Jmei+nSroPstweei5vV4zm++ATtDdjxs3NkFceCC2XTlvXs8E4yYn1XxHRH
	 qrRkwSS7hEg1x4DkVcgJFjxUt94/3oWg48VKevzg8F/2PPqYhN88L9A8FTw1M0yvQbwte
	 x9qUI39p9/4v03VI9kZFKE5N2jlWgtavxluocXxsKEfgkG5qgknHkvsb0lSYYDaE02g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382129;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pDwYY+uIvnbvyl51mY6sgSiXXZuh8RCKFslQ9pYKUoI=;
	b=xLBHZpD18lJIIYYu6aFTcMJuagT3Kd+m0mqMKAy/tdKGzI8qahztNfJwvaXKkPEZnz3F
	 d2t2IhRGh7pQfDKYLB/ATAjc7LgrOf2peQkEp3hHPd25r8SU9yB1PvrWQKCRBa1oRsN0d
	 w6zFVtzWKHXF4O88t91rr/6T3r0mvZrlFDn5gLGvUc1LdecwRkQIbPDS/l3JDq6EZWcpw
	 DHSdeyVP3/bUaUaMwh4bBbHYfp1Gltv2GqexHPOd0WnX0TbcZWCMRpdirtmj1lJfuqJX5
	 3vSQlBFxXIKrAvj878EZDd3li7cTKxtTNAaMbbdHngqqsIf2aAJdMNBTyySzSeKQJBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0dZW86B8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB961606A32D;
	Fri,  4 Dec 2026 11:02:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0dZW86B8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00CFB1F000C2;
	Fri,  4 Dec 2026 11:02:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382129;
	bh=pDwYY+uIvnbvyl51mY6sgSiXXZuh8RCKFslQ9pYKUoI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0dZW86B89jimKECvtC0SuDc3/4eH+Vu1CnIhoeVtxJOV5Tl26pRaGeOFbPZ3XzXxI
	 mo6kWglGMBhJYv0YvHWILPav6J0WQF0NIttya84FrsTwD9Rbg7EJolT7jDafgbq7ap
	 H8sNZVMMWZJEEkOiJ5eSWKuDbXXQIqy0YfD+t5FY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 280/703] net: dsa: b53: initialize the jumbo frame size register offset
Date: Fri,  4 Dec 2026 19:02:59 +0900
Message-ID: <20261204100635.238658601@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Florian Fainelli <florian.fainelli@broadcom.com>

[ Upstream commit 5d30a02245c375a9c5e557b1b7476710c4a94a2d ]

The chip data specifies both the jumbo port mask and frame size register
offsets, but b53_switch_init() only copies the former into the device.
Since the device is zero-initialized, b53_set_jumbo() writes the frame
size to offset zero instead of the chip-specific size register at 0x05
or 0x08.

Copy jumbo_size_reg from the chip data along with jumbo_pm_reg so frame
size updates reach the intended register.

Fixes: 967dd82ffc52 ("net: dsa: b53: Add support for Broadcom RoboSwitch")
Reviewed-by: Jonas Gorski <jonas.gorski@gmail.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_common.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/net/dsa/b53/b53_common.c b/drivers/net/dsa/b53/b53_common.c
index 137bc55b86d6b..cfb01839c5710 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -3155,6 +3155,7 @@ static int b53_switch_init(struct b53_device *dev)
 			dev->vta_regs[1] = chip->vta_regs[1];
 			dev->vta_regs[2] = chip->vta_regs[2];
 			dev->jumbo_pm_reg = chip->jumbo_pm_reg;
+			dev->jumbo_size_reg = chip->jumbo_size_reg;
 			dev->imp_port = chip->imp_port;
 			dev->num_vlans = chip->vlans;
 			dev->num_arl_bins = chip->arl_bins;
-- 
2.53.0



