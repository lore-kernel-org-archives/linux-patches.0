Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381869;
	b=cpxFROq7oKL7nHxUwQR1rZXOvU4NRVBEP0yJwgjDMZxBPtW8gOcGT7h2Ns5e7Mk6oSRi
	 BPTeaV9Tx9smpRE+eUG1F9LSW7vUaGfg6ykiUNvQAj+T7GfllVtHE+zMQf6ESN2ABYmfo
	 gTMBtQU+jljrpPv8QuZVm1P9BX3c39ZPAApLvX8xC/UziX/WNz2coPcItKt1BlStz2hDB
	 EgRGyg6nri4T+DtDj2x0NaBLvycQocrKfq6Px5pUT11eCuHEf7IqS7ntfTULy+OWRDr1m
	 6FViSCuwoLgkr4ruH9ViGDQBuyOOvu0JZvygr6tPUwIk/uJFdLJrQT8/QVvjLwU8gcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hMRdhDV0JU/O7rUByUvr0GiqTqsudQPS8MUUahQK7W0=;
	b=tjRLWjOmf9NoxcTjVVRyAuBEK2HfUV53iSudm19ccVwfCkwlOjXlC2Wwma4JOI5mLw8/
	 u4D/IlVf986+NPugS7NBvSk3xQhrp/q1/FRrovRlN1nqUw01VFZYMn7JnUL/H/Pd42Z4p
	 AGpUtA2rznYPTyDapRncCDyAWhBlvmcTJ40CQJtqIfIp6cpprdmgNsSSmYAUTtmlSxonO
	 3WKzUTc0H04v9xhucoSgiWQN0hyO3v9RiAOmRrPFxM4VAIv3pPw4/5/P8+pmad6MnpqYl
	 EtbIG3+XMNyhMyf0UM1vZxYC7KAis7Mgcv2N1cHRSGYwoV3oBkYN0bQE5zfwk12j1Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Y+V1oSn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEE4606A322;
	Fri,  4 Dec 2026 10:57:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0Y+V1oSn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 022011F00897;
	Fri,  4 Dec 2026 10:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381869;
	bh=hMRdhDV0JU/O7rUByUvr0GiqTqsudQPS8MUUahQK7W0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0Y+V1oSnBp3LlbbLpyBXouwGDLkSsT27R+1E+MwwwI4nxPntL/3LlWQMLkDPRyUfg
	 Uqs9xC/IJnteTYU+vs58MAWw3RAGn0dAlN2Kr1ifQJMcWkhBkjtTY8iIuCCzm5vKBz
	 w05tHhIxCuMz2IFpQ6NM0rGGB339do9oWdqzg6Z0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jiale Yao <yaojiale02@163.com>,
	Peter Chen <peter.chen@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 209/703] usb: cdns3: report endpoint reset timeout
Date: Fri,  4 Dec 2026 19:01:48 +0900
Message-ID: <20261204100633.406529607@linuxfoundation.org>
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
index 331f10cc3fca8..29a69d6d09668 100644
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



