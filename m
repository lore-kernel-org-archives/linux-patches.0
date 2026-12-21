Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797870172;
	b=OQgEKW9O3Jn4MBPJUTVD2vTXUpVZ62hkwPgL7TLS4t+f/gr0x8T9RqNGkxY/eWjL0oEt
	 nJYhBLsqxRYB7ysQPkIhKnX0jiOIFhGX1+G5N/hdl4Vo4HQuyJacVB0s8xO0jbI7+j+v0
	 0C2p+UtyQpb0APKjjx1gL/S2LYXZ87SG6vaAuD99T+HHfmqZvsuyXG5Zzwq+Jfyc0fTuY
	 jT0Dd7o3K6s3WIGr8q0u8+6mxHVeaAf7v+s3rwjemewGiBpHAiZy6yzAr0RBp+0+d3FDt
	 EQSMlBNnWz8sbGUe/Q+JIzvmsJ0hHEmed7pKoHPHIgO/JrIaN+xc7GiwPpQ7ZJZswwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797870172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+6vENHnPib6HCtgOQ0dd9VC8iAWkBCM2im33Ly4KOWA=;
	b=GoZx3N6N4IuuoQYVHUZBvMpj8wG3TgYErWEC2RDnRlSlvE25hJmtggCVt9GqblJs2wEh
	 9sAnbIgwD2I+Z1+8uuTrZUrJNEGBKnjL5H9PMtBP/SUM6Nbrz/q0twzd00psfcNRUFXgt
	 4JT4aj8uImGLb2cEui4p6bM0V4ICx2XkyX2rfKb+e4X25dB61cL6BnqDpvMtgax7u6b5n
	 83niQ1p+jZIHu1jcMD//FhANjqN0p49+1Ri8Qkm5MC9yPdeyUoRT6zTXjHatXKxVOkEnu
	 WxQqgr22WdhreRtIgggtLkvq37FnANrLrR+ug8HLRUhBKCytulwXYNRF4qgHOPl5y9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0t3UEjfS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0330606A31A;
	Mon, 21 Dec 2026 16:22:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0t3UEjfS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C8791F000D9;
	Mon, 21 Dec 2026 16:22:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797870172;
	bh=+6vENHnPib6HCtgOQ0dd9VC8iAWkBCM2im33Ly4KOWA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0t3UEjfSbxFv3RGpZpD15rPD+KAym14oJWw+0YzsjvHQzk434Z9Dj4DccYlkC7xSu
	 Ul3/Q1QueC6HoCpm1xnfzqd/EXc6loB+8vGqyNpQdEmWghWLNE+SSUK3oK+U3qTnK/
	 GoCSu1aKiNdb9ErK5knwSPqYidlM5yFthcv9523o=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Abel Vesa <abel.vesa@linaro.org>,
	Frank Li <Frank.Li@nxp.com>,
	Peng Fan <peng.fan@nxp.com>,
	Shengjiu Wang <shengjiu.wang@gmail.com>,
	Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Subject: [PATCH 6.18 331/336] clk: imx: imx8mp-audiomix: use devm_auxiliary_device_create() to simple code
Date: Mon, 21 Dec 2026 16:54:32 +0100
Message-ID: <20261221155111.083421589@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Peng Fan <peng.fan@nxp.com>

commit 9d97a2fe48ae77976baff441edd5b30ea4e179c0 upstream.

Use helper function devm_auxiliary_device_create() to remove some
boilerplate code.

Reviewed-by: Abel Vesa <abel.vesa@linaro.org>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
Signed-off-by: Peng Fan <peng.fan@nxp.com>
Reviewed-by: Shengjiu Wang <shengjiu.wang@gmail.com>
Link: https://lore.kernel.org/r/20251024-auxiliary-v2-1-a353dc9e6b1a@nxp.com
Signed-off-by: Abel Vesa <abel.vesa@linaro.org>
Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/clk/imx/clk-imx8mp-audiomix.c |   39 +++-------------------------------
 1 file changed, 4 insertions(+), 35 deletions(-)

--- a/drivers/clk/imx/clk-imx8mp-audiomix.c
+++ b/drivers/clk/imx/clk-imx8mp-audiomix.c
@@ -230,50 +230,19 @@ struct clk_imx8mp_audiomix_priv {
 
 #if IS_ENABLED(CONFIG_RESET_CONTROLLER)
 
-static void clk_imx8mp_audiomix_reset_unregister_adev(void *_adev)
-{
-	struct auxiliary_device *adev = _adev;
-
-	auxiliary_device_delete(adev);
-	auxiliary_device_uninit(adev);
-}
-
-static void clk_imx8mp_audiomix_reset_adev_release(struct device *dev)
-{
-	struct auxiliary_device *adev = to_auxiliary_dev(dev);
-
-	kfree(adev);
-}
-
 static int clk_imx8mp_audiomix_reset_controller_register(struct device *dev,
 							 struct clk_imx8mp_audiomix_priv *priv)
 {
-	struct auxiliary_device *adev __free(kfree) = NULL;
-	int ret;
+	struct auxiliary_device *adev;
 
 	if (!of_property_present(dev->of_node, "#reset-cells"))
 		return 0;
 
-	adev = kzalloc(sizeof(*adev), GFP_KERNEL);
+	adev = devm_auxiliary_device_create(dev, "reset", NULL);
 	if (!adev)
-		return -ENOMEM;
-
-	adev->name = "reset";
-	adev->dev.parent = dev;
-	adev->dev.release = clk_imx8mp_audiomix_reset_adev_release;
-
-	ret = auxiliary_device_init(adev);
-	if (ret)
-		return ret;
-
-	ret = auxiliary_device_add(adev);
-	if (ret) {
-		auxiliary_device_uninit(adev);
-		return ret;
-	}
+		return -ENODEV;
 
-	return devm_add_action_or_reset(dev, clk_imx8mp_audiomix_reset_unregister_adev,
-					no_free_ptr(adev));
+	return 0;
 }
 
 #else /* !CONFIG_RESET_CONTROLLER */


