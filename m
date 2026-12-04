Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388997;
	b=0Hqbp0TXf95GUrkwUS186jZd1OFOd08iGYrY/sKLNoDzfOA5+AQk8Hhad5ODaZIUk95b
	 i+Rbr88hvofgfJ7D2Nb6hel/pGy88dRgH5ANH95th4g4AoZ98PPb92c6w1MvQuOTBYRW1
	 d1mLP1zF9bcT/iGU19buBmb/baMY2ct2sAN6NIYpyiJhOchdrKaGNZ88bPE8vytqVn6d8
	 yZbyCgt8K6AUywzXhlL5AdvHL4VN1s0fcw7yvOea8gzdbxyN+1AWPOclXtwAbXzeTVNYU
	 j/jikdYfVR4BKpc2pUQwKt1GyvGK6mU5s2v9Eyn33p64IlBl9EyTux8CkAjgCvvZJbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388997;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aoSOnjndZtUp28qYuZwrC0SEPJ7K+A4ZV/OLIVbh6Dc=;
	b=YlMnSqO37/cb9hQ9oqz3i0uitScL/DCOZ3tYD7cT/4LmJuIhWCkHN4Phvzop9I3AhRs7
	 fMANxVRa2gwzCnnfOZYZTfms/+smpOmNX49/HQLyI+gxw2qSettuuMEByLAw3rxWtSfWw
	 2J/DzUZRLF7UbOCJq+OZ5otgWDIVYE0zFRUqjq5c/qfxr11cvawltOSDcO1i4hFRSio7h
	 yAdtGA6z/vREO1rwEpzEcvsidtcf63OMqyvKKFdKmFio9jQRBCnvXFnANjD0d3W+9XDBs
	 WVPMvFmu5rse7fpS3yV7jGrOFFYV4YPvXSkDo7zAfhLAxu+fzGvPNlciwbhGMzwLhug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Emkb9Nbr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 558FA606A32F;
	Fri,  4 Dec 2026 12:56:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Emkb9Nbr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 889E61F000CE;
	Fri,  4 Dec 2026 12:56:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388996;
	bh=aoSOnjndZtUp28qYuZwrC0SEPJ7K+A4ZV/OLIVbh6Dc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Emkb9Nbr916Oif4EXgl8abdRYwgGvf3K5C9nCqrLtXxmv2CdYQuYOQYa1ijyBdGLP
	 cioJQf7dDVqpRFmkAXJUozJNlJ8k7JXbkZJ80KVn3cTT60MFFyXN0Y7GjQV3SIZ1wR
	 Cvo2AMi+qvvQLH/4LoBLRUVu88wvJWfcpW0n8L+c=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiale Yao <yaojiale02@163.com>,
	Peter Chen <peter.chen@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0828/1059] usb: cdns3: report endpoint reset timeout
Date: Fri,  4 Dec 2026 19:05:59 +0900
Message-ID: <20261204100705.473433348@linuxfoundation.org>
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

From: Jiale Yao <yaojiale02@163.com>

[ Upstream commit 8f51823de3c9184fd8b7a4430a030eb071f39dae ]

cdns3_gadget_ep_disable() discards the endpoint reset poll result and
then tests ret, which is still zero. A reset timeout is therefore
neither reported nor returned to the caller.

Store the poll result in ret so the existing diagnostic and return path
expose the timeout.

Fixes: 7733f6c32e36 ("usb: cdns3: Add Cadence USB3 DRD Driver")
Signed-off-by: Jiale Yao <yaojiale02@163.com>
Add: stable@kernel.org
Acked-by: Peter Chen <peter.chen@kernel.org>
Link: https://patch.msgid.link/20261003081152.433499-1-yaojiale02@163.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/usb/cdns3/cdns3-gadget.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/usb/cdns3/cdns3-gadget.c b/drivers/usb/cdns3/cdns3-gadget.c
index c8872be1edf21..1e812bbe56e8a 100644
--- a/drivers/usb/cdns3/cdns3-gadget.c
+++ b/drivers/usb/cdns3/cdns3-gadget.c
@@ -2527,9 +2527,9 @@ static int cdns3_gadget_ep_disable(struct usb_ep *ep)
 				  !(val & EP_STS_DBUSY), 1, 10);
 	writel(EP_CMD_EPRST, &priv_dev->regs->ep_cmd);
 
-	readl_poll_timeout_atomic(&priv_dev->regs->ep_cmd, val,
-				  !(val & (EP_CMD_CSTALL | EP_CMD_EPRST)),
-				  1, 1000);
+	ret = readl_poll_timeout_atomic(&priv_dev->regs->ep_cmd, val,
+					!(val & (EP_CMD_CSTALL | EP_CMD_EPRST)),
+					1, 1000);
 	if (unlikely(ret))
 		dev_err(priv_dev->dev, "Timeout: %s resetting failed.\n",
 			priv_ep->name);
-- 
2.53.0



