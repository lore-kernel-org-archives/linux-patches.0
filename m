Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380188;
	b=AMOdBvTuwSkjr9r+ZKFI/TiG5zWC2i7n6hOhTOlXIhEAEz+ZZ3vZsP6f0emDVj2ScjCS
	 gXGjeZN8d8F/xb1/xFwhK6vGr7i7OPvY5XTELV6k/1ivmYgJPO8njAHajnPy0e3ClA8bD
	 xG2CH4VyjQYn8DgPwv0uyI4t4gH3ptAsSxIIxspuLnXzWNZM3WteQKCikysdYMd0NlTXV
	 nvckISt9O1lINJbdjD4X9HfNlUf7HyZIFtndfzwpTcW/3BdmSH01OGzHlJCIiCbFt1+nm
	 guNCb32hEgGz56ez9JRuiKnA0g0dj8e1b3IeDQ2I/yF5SlmSXwGbJVUMDgm3Rpvz1+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380188;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ey80FlmI3p8h0TWP8sFE1zmfErNffigfidPHANJM2M0=;
	b=rNMAg2NCoLjZZSpyrb9z/F0gi3YSCuq8nz68JHr199Y6P94gi2skn1+XO6hsYzEcfoFj
	 F96QRQFZE+JfSH/ShD18cVuSwxbAOVPRO28d8In1Qm0fMQ5kpel/sgZfveRO+4D/SZWbg
	 fjPbKrwgHUTAF6a2DWovxkKd5XlOkM1/9D/6XDAantqdK/tQfNB+NUqQg848eJF8YuUp1
	 E12aXyA3Ihs+fdZKvNr9gEDTi/aXKelDNe7528XVEwxvb53z3KG0nghgfmub4MYF0Q5rI
	 swg64WnaBZcLbGaBS0ykVuwMlZaw593BJg4hqIm9mIzXdx2qklhP8EyFacVNLf5ybGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BVTa1yRg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBEA6606A333;
	Fri,  4 Dec 2026 10:29:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=BVTa1yRg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 55E641F00A1C;
	Fri,  4 Dec 2026 10:29:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380188;
	bh=ey80FlmI3p8h0TWP8sFE1zmfErNffigfidPHANJM2M0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BVTa1yRgf2u8wsTsT4maltWfYmtA/xSyN0J75JqULEc/BXzxh6c34KWM+w/+4BaLy
	 29JrYQRlDojSyUA00WsLt9qhfSUuyG73M5EYQ+f/St6gIybtAl76vN1BahdI1r6bCF
	 cC/MKpZH/hhNSU4xdwLIwC6rutZ3aq85+nYwSIU8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiale Yao <yaojiale02@163.com>,
	Peter Chen <peter.chen@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 164/742] usb: cdns3: report endpoint reset timeout
Date: Fri,  4 Dec 2026 19:00:28 +0900
Message-ID: <20261204100639.464664748@linuxfoundation.org>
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
index 0d272e9c556ca..e79340e1d2471 100644
--- a/drivers/usb/cdns3/cdns3-gadget.c
+++ b/drivers/usb/cdns3/cdns3-gadget.c
@@ -2530,9 +2530,9 @@ static int cdns3_gadget_ep_disable(struct usb_ep *ep)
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



