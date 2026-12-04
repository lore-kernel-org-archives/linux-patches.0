Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389107;
	b=arcvP+9LbF30DG7tGOBP1rue+JAgmVhkKcplcZFwROOZMb9hkzBp+M9IXEnuoMh1qdsT
	 A1K58kViwAyMCUz5nLNSd1Zh31jvgBhw55hJ1m8WOgsz/r/w+cdWJfGOHEIihNE2AywOK
	 pID6JKPwmnCKVstFhVxuZ6STHf7dZYqUmsktban7IDrjFnqlN6Aw92C+bm9aHzuTBG/IO
	 A2gdwJTo07fqXAk+jnfhK3Wq145whn801gm64NrlXQFUwUkfZ2+vh4hfeW8dQkuEFBqaN
	 p1tawfa3sZ/MgdX4AIP/IwQ79ZEmTFKE7TgO8rhcZWWt1NU2BVkU2O8ydOmCkhBKLAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389107;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GtGfMF+HIPzT03TUXmEjGSe548FaqLOHU5xFSPSXwuw=;
	b=uQ+fq7EqRntz/BOorGbNe8qEg4/lV8oxvFCFbkuwCpGILUO3MXMJdawjg+4eehKGj0hu
	 4fMZXvItOd8INztzfdJ5TfZI6sdrNsoWxN6X0FFHyRAaKXdAzUkZht4dQhh5R46AjO+me
	 XBnXX0dWSKhQAEWudEmZ3lKjvd5R4qFdxHHoJQ+yYRi9Wj6o5iRli/rzmr6N9RmxYY54i
	 xdnlC+ojBoIrLSMMiLXfDGJW0/2rdP8g4vatpjECHaIHeeWmVvdlMMmikPhXJ5lcOkcpC
	 Wf7B8Wau0sGpwfGD/FL4zs1UVV2L30n1ZN+puvihJYxQEFzdi4yhdN8Ntxn6s2DU0jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gBf62srV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9208F606A333;
	Fri,  4 Dec 2026 12:58:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gBf62srV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB54B1F00931;
	Fri,  4 Dec 2026 12:58:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389107;
	bh=GtGfMF+HIPzT03TUXmEjGSe548FaqLOHU5xFSPSXwuw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gBf62srV3gIqXQtSobrGSoRkIfD7rZ/5psLzWClrHM24wEp9ri1FxUiHQWQGR8O2V
	 Dj7NCyozQ8tc8KLOgPERxErhqI0OIC3Qwx4kgkkReuFKyKIUYpnvIxgfJEAVP3Z19A
	 fHxV3syXhatQsWORS/rKP2NhfxFb8gN11w625P+U=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0868/1059] net: dsa: b53: initialize the jumbo frame size register offset
Date: Fri,  4 Dec 2026 19:06:39 +0900
Message-ID: <20261204100706.505581826@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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
index 5c7c75eb5a815..06d01f1de4164 100644
--- a/drivers/net/dsa/b53/b53_common.c
+++ b/drivers/net/dsa/b53/b53_common.c
@@ -2717,6 +2717,7 @@ static int b53_switch_init(struct b53_device *dev)
 			dev->vta_regs[1] = chip->vta_regs[1];
 			dev->vta_regs[2] = chip->vta_regs[2];
 			dev->jumbo_pm_reg = chip->jumbo_pm_reg;
+			dev->jumbo_size_reg = chip->jumbo_size_reg;
 			dev->imp_port = chip->imp_port;
 			dev->num_vlans = chip->vlans;
 			dev->num_arl_bins = chip->arl_bins;
-- 
2.53.0



