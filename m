Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387509;
	b=FGiPN/fyhdFad7FHxqYqkJKA+Vsxv9dM14YjulwjTZS9RYQuB8jkicECEO3F0taTYF1F
	 UtuqYEyWcDTI2E2r6S5q/YB5r81QRF23j9aR87tVPLdhKai747V3sufbAcWMT0umhAzRi
	 R9EiUKNbBmH1E4jb7BS95epWy7g/F/8cDo5feIcTttl2OALWtqB643GYz1CJWDxaEu4k1
	 /R793MV5aIVAapcS2GmJMXmxpmesCK8xO/+MUspju3c+bK7cjxs6a3P55caK4gQZ9P5VA
	 6VlYgntGg5FWTPgHOTxS5dAnUAhWnv/1ldyTeSRByCAh018KX5MwenF3AEsseNwA8xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387509;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8SoK5nFw97QBUXpDShozPUUrD0ceGXEiAiLJpzesV5g=;
	b=kpWZVIygfL87So/Btnkysm8VZhliL8HAPmmXpPsFGB+WIAAmOG9KwVUBBHNT5facqMOK
	 KdxdAbcy5QUZf2DSImAFKUCH54+9eOdT5s+SZv2p1NMLOc7TYNy0xwH6AGa9Z5O1kYToA
	 4BkuUXNxW6MGbUeyuI+iEuyFb2MjgZ6jVzi3WN/CLkh4vEDSAfJfemtj0K4UT+6ICLyU1
	 05uF+p69O4nRJZTsoYUXQe7f/wUJU6kfZCnqzUfpG+K7j8kgE9FJX55seJRY3MCRBk6Ss
	 wT0R5Nq9p/QQifbRI50F+Zl0alHVH56q9wNs3cImo8QzBQSxlJMh9wpchVsIgfXWWtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="Xc/lrJMq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A00D606A322;
	Fri,  4 Dec 2026 12:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xc/lrJMq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C0C61F000CE;
	Fri,  4 Dec 2026 12:31:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387508;
	bh=8SoK5nFw97QBUXpDShozPUUrD0ceGXEiAiLJpzesV5g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xc/lrJMqp7slW0oTlxMFoYkbcIuN0rHcUrbZf5W1q1W4UvqlBQAVFQvEUlsyihctb
	 PfE6WQyxs+fwG4sdHZirvQks6KuHwCOTiGBNPmCempWR4CnNeqhx/iSBSXdh4K8M29
	 zcYKKpJLY+gM3Ud8tmnZfCb+FCTmA6yZc3RaWAvc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Chen-Yu Tsai <wenst@chromium.org>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Brian Masney <bmasney@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0272/1059] clk: mediatek: reset: Fix device registration kernel-doc
Date: Fri,  4 Dec 2026 18:56:43 +0900
Message-ID: <20261204100651.318887981@linuxfoundation.org>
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

From: Karl Mehltretter <kmehltretter@gmail.com>

[ Upstream commit 8d5fa37307ac1f0612cf17ac0ccabcc258cc1526 ]

The comment for mtk_register_reset_controller_with_dev() names the
older helper and documents np rather than dev. The new helper takes
a struct device and obtains its device node internally.

Use the actual function and parameter names and clarify that failures
return negative error codes.

Fixes: 761bc64003e3 ("clk: mediatek: reset: Add new register reset function with device")
Assisted-by: LLM
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
Reviewed-by: Chen-Yu Tsai <wenst@chromium.org>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Signed-off-by: Brian Masney <bmasney@redhat.com>
[ sashal: Fixed the kernel-doc block above mtk_register_reset_controller_with_dev() in reset.h, with hunk context adjusted because the preceding mtk_register_reset_controller() doc block has a different title line here. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/clk/mediatek/reset.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/clk/mediatek/reset.h b/drivers/clk/mediatek/reset.h
index 6a58a3d591654..aa4edba2db7b5 100644
--- a/drivers/clk/mediatek/reset.h
+++ b/drivers/clk/mediatek/reset.h
@@ -70,11 +70,11 @@ int mtk_register_reset_controller(struct device_node *np,
 				  const struct mtk_clk_rst_desc *desc);
 
 /**
- * mtk_register_reset_controller - Register mediatek clock reset controller with device
- * @np: Pointer to device.
+ * mtk_register_reset_controller_with_dev - Register a MediaTek reset controller
+ * @dev: Device used to manage the reset controller resources.
  * @desc: Constant pointer to description of clock reset.
  *
- * Return: 0 on success and errorno otherwise.
+ * Return: 0 on success, negative errno otherwise.
  */
 int mtk_register_reset_controller_with_dev(struct device *dev,
 					   const struct mtk_clk_rst_desc *desc);
-- 
2.53.0



