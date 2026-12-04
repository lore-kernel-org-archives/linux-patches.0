Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386314;
	b=IfDWg4jSxtoqnIQG6xbzvsA8I576ZqjwqEoCMiO4d2uC7GwPp3Ud9uUeMbZug9tU+2Wv
	 Sxel7jP/uZzk8gP6YuraWEClmKQ4TwoyHQscJynRaILwE8Ob4RrzpxY9UCn+i0L/wqeFy
	 IMgGY76jUeHCPnu604v6HfRN5LEUCn361YiWA+yU2hjmo8DkEm0LkRtCh7baRbyx2bf0+
	 cFfhtVH70h2Dy/kSXU0rSU8xF/xSW2g5bqav0MkmSGgT5qFQKHsime6FL12A+d7ejDSLg
	 taDjsxSDeO5WCDKV0ABaMiD1uwbDss5qMHInOlWnerDiFWfuqctekVoqxob93bqYpaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386314;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EWDWk8gIz8CYxLBOOD2G5DWsWgxAjSHA8+FnLu+wNe4=;
	b=LXWSTJBOZCGBqtK07dLeOU9ZuW06UhAUIjauGsyJY8DJccsm3sc6p56ql6IaqXigzeMh
	 IL9s2zGh+8+TcQgMGFMxg54gh+6hZwu93w4Yb5/EYRXDugrdmC30dnEe3AfSkauG406IV
	 YReMydW+squyJ5zzaz48erP1FmXWK3Y1qOt3A02uXIvR2Eod2nmJEqGxkjNevpr9/0G0H
	 ItgKR32gtGiu71yDZYewXPkaWcb/nZr4CjGB8mcAaml7ch2D1SiljZ5sGwQaX0qSGt1fP
	 oEZB6cfBOWQnwvleLTN1e4kPNfV+coFIoPTREVkGi0S/iySxN+ubpmF3nTuqsD67zlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vh4USlfj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8AD5606A322;
	Fri,  4 Dec 2026 12:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vh4USlfj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3262B1F000CE;
	Fri,  4 Dec 2026 12:11:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386314;
	bh=EWDWk8gIz8CYxLBOOD2G5DWsWgxAjSHA8+FnLu+wNe4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vh4USlfjB6AjQ+g7qM799Ubs8RCO6Caj0iqEbKvCDHqAAv+xhvGVQ+DqtI6qb50Se
	 xwzUik7AxhCLevoswXHicNkEKHjwErHeOjb1/a5duqD4/NY9WxSa1Tul9amcqgXu4y
	 x/S6hdS+/UgU2qeugQr8lZk7+lRT0YeVpHhyTpAA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiale Yao <yaojiale02@163.com>,
	Peter Chen <peter.chen@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0912/1167] usb: cdns3: report endpoint reset timeout
Date: Fri,  4 Dec 2026 19:05:39 +0900
Message-ID: <20261204100725.954198849@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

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
index ba5713dc551bc..c057d16667a31 100644
--- a/drivers/usb/cdns3/cdns3-gadget.c
+++ b/drivers/usb/cdns3/cdns3-gadget.c
@@ -2529,9 +2529,9 @@ static int cdns3_gadget_ep_disable(struct usb_ep *ep)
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



