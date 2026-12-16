Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435635;
	b=5JxuPjFQ0xMbH5ScRlk/pE6RF/LJ6eP6SJjBxoo22SCNUg8t+MGzqt5VKF8aYVuf1VHX
	 FvGorbv/8pKc9+k6PpMex7Hwe5KEsbM25uRnXvCl7FmXXArQ1tCKCocinEjCqr7MJJj6y
	 TPTCEQG3r8T9LfNQrTHV1ADQQcOavV7/PFK9RwmYIYko21JEMdzFixFwZJMqYgsuAzk2X
	 y68J9C0voWnk1dk1J5yiaz/QewKlkRYWoY0T/5EDxtZey/OUQ1ZMcGRCyLDNCIZkeJhDL
	 Uy/Ao4P2oW9l9NKpwpNk/JVzludXC3dVfzOs4wanDxjdWKUE4oMkP2ga7+sCNut6z+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435635;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bl6TkN44WwUjJ8sxpxmI5okKCqdAPyJTqurywIGEYHQ=;
	b=SdMtRYNyLsynPv3bey5qjNe/94XkF/70IKqy6MD+Ld7GiAWiFdD78YR5cxUbTd92Yy0M
	 CJoEtOzg33FFmrgZkvzpcnWoU66dbnjPqJdHacSj9VP6T6AK+zrzuNvEFJXSnkEp9BjS4
	 o97KxCQTJsQSkTqY56jm5/saa+zeZxSad6d5y14rB/59HJobELsxx8xyXiqEUUkPl/8xq
	 VkfBy0CU1TRUKmi+zs+riFu6NWBAUQ4zsrdhUiv1IFWUzy726gDGuFX2m49lApjh7fneU
	 nrlAwq1XBe6PtEU7RJxEoku6Ss8co9GusSLX1QFyTBJCNnt5WmeF3Uvooz9U2PAeIEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cxvpjgjy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9FA9606A31D;
	Wed, 16 Dec 2026 15:40:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cxvpjgjy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 125911F00936;
	Wed, 16 Dec 2026 15:40:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435635;
	bh=bl6TkN44WwUjJ8sxpxmI5okKCqdAPyJTqurywIGEYHQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cxvpjgjywZgxHc8E24pB1qML6ab6LZPVvvzRs17onqKPtjh9y+k6PKE+QApfffdC9
	 ThH4kdD9xY0qKhF0JdlPR2v8OU4CJwEUTjBldfv5UyW+uLxgCir7y7NDhEeKt+Ogui
	 2gL2vtNHhq+SLoKMECEBCE6E6uCzz8I1//seUdK0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>,
	Heiko Stuebner <heiko@sntech.de>,
	Vinod Koul <vkoul@kernel.org>
Subject: [PATCH 7.3 0769/1124] phy: rockchip: inno-hdmi: Fix potential stale clock provider
Date: Wed, 16 Dec 2026 15:48:30 +0100
Message-ID: <20261216145402.070301265@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

commit e7d2f93a4426ea6b33dbca1ce585a9876e3a7344 upstream.

The clock provider remains registered if PHY provider registration fails.
Device-managed cleanup then frees the clock hardware and PHY private
data still referenced by the provider.

Use a device-managed clock provider so both probe failure and removal
unregister it before the clock hardware is released.

This issue was found by our static analysis tool under development.

Fixes: 53706a116863 ("phy: add Rockchip Innosilicon hdmi phy")
Cc: stable@vger.kernel.org
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Link: https://patch.msgid.link/20261110-9f141e6bc8-phy-rockchip@mail.sdu.edu.cn
Signed-off-by: Vinod Koul <vkoul@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/phy/rockchip/phy-rockchip-inno-hdmi.c |    8 +-------
 1 file changed, 1 insertion(+), 7 deletions(-)

--- a/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
+++ b/drivers/phy/rockchip/phy-rockchip-inno-hdmi.c
@@ -1068,7 +1068,7 @@ static int inno_hdmi_phy_clk_register(st
 		return ret;
 	}
 
-	ret = of_clk_add_provider(np, of_clk_src_simple_get, inno->phyclk);
+	ret = devm_of_clk_add_hw_provider(dev, of_clk_hw_simple_get, &inno->hw);
 	if (ret) {
 		dev_err(dev, "failed to register clock provider: %d\n", ret);
 		return ret;
@@ -1454,11 +1454,6 @@ static int inno_hdmi_phy_probe(struct pl
 	return PTR_ERR_OR_ZERO(phy_provider);
 }
 
-static void inno_hdmi_phy_remove(struct platform_device *pdev)
-{
-	of_clk_del_provider(pdev->dev.of_node);
-}
-
 static const struct of_device_id inno_hdmi_phy_of_match[] = {
 	{
 		.compatible = "rockchip,rk3228-hdmi-phy",
@@ -1472,7 +1467,6 @@ MODULE_DEVICE_TABLE(of, inno_hdmi_phy_of
 
 static struct platform_driver inno_hdmi_phy_driver = {
 	.probe = inno_hdmi_phy_probe,
-	.remove = inno_hdmi_phy_remove,
 	.driver = {
 		.name = "inno-hdmi-phy",
 		.of_match_table = inno_hdmi_phy_of_match,


