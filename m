Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387649;
	b=fNlBXIx0lG/VmbGua959fhsUfDp06d2sgjvRJwICz1xSLTW57XxOadxlfAGItjjTMsZp
	 kdKiNLJ8rMFkayT6pBPeqkRamyY4APQvAc0omFZ6ktM6imLvW9WiFz5O8WkXaOCwNaa3X
	 A710zCBROffcZmhfMpcP8zNk51/WqH0d5Tmmal69E336r/dAaSjOYM2vAh1hx1U4UVRRO
	 vPl7CmeMkazX43+NDl8SYZ5hgZH9jrhWyGY7rEz4j7yA6sdvaX3BMXXU79FWiuMhfERKg
	 VZnYVuzg+TNYnKYGAwsuNWudO0bZXx+/lfIMH40WbVpFtUuPgDoDuGGYMarMgAxw83Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387649;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=y8Nxmn6brcujr0tEkfhjAGGT3mNuXreGGbGLyfApWxA=;
	b=MsuME3ilh8gU8mHmbl4GAIEdP04FfHvX3kT0HATC27DJtSWN8N3FGEzbtdaGQajVLCmu
	 X2QJ96QLdNnFYPoNezDW2EPQ5d4Ut/TS8B/pYoM9O35fEnSacjwePCAZtBrF2V7KllcoV
	 0XCZ0RLkFSOH7FeOTmwLMYihSc/nHxY5nxIBk5QQn1ePH53z7EyRb17aW014Wykn+9zRk
	 iSaPReKALr6cJGPdVKRg3TlWtx91ABAB96zzPNXVeEs5zArWqNHSlC81nyuVGfp+0KxaD
	 Sk9blKkYnIJbQiPgv2WDhJFSJrFnXOcYI6zsWsMAwYm7EGfauE4zsK2YBdK4/zyhxGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZhlxF0dR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F083606A32C;
	Fri,  4 Dec 2026 12:34:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ZhlxF0dR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68A7B1F000CE;
	Fri,  4 Dec 2026 12:34:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796387648;
	bh=y8Nxmn6brcujr0tEkfhjAGGT3mNuXreGGbGLyfApWxA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZhlxF0dRYdlpbxvW1j+RgyCNXBV2wPEMCjc8nWzFkPvZzHqD+bDwLDX8w0J71eRTp
	 /hR+BinIoXZAx2d2zRUzvqNcg68bE15tHBKLO6mLhFdC8tYv0x3VFkDPkcrnRbMSPu
	 F9EafwODovKJYZIzc1/OxqUeFSNbtxuKSyNJFHU8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0333/1059] spi: fsl: unmap immr_spi_cs on remove
Date: Fri,  4 Dec 2026 18:57:44 +0900
Message-ID: <20261204100652.893997468@linuxfoundation.org>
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

From: Guangshuo Li <lgs201920130244@gmail.com>

[ Upstream commit af1d882d421de504a1e5fac92eb06947b6cbdd8f ]

of_fsl_spi_remove() does not unmap pinfo->immr_spi_cs after a
successful probe when CONFIG_FSL_SOC is enabled and fsl,spisel_boot
causes of_fsl_spi_probe() to map it with ioremap(). The probe error
path already performs the matching iounmap().

Retrieve pinfo from the platform data and call iounmap() when
pinfo->immr_spi_cs is present, pairing normal removal with the mapping
established by of_fsl_spi_probe().

Fixes: 0f0581b24bd0 ("spi: fsl: Convert to use CS GPIO descriptors")
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Link: https://patch.msgid.link/20260924112329.1566051-2-lgs201920130244@gmail.com
Signed-off-by: Mark Brown <broonie@kernel.org>
[ sashal: Context adjusted because the earlier spi_controller_get/put fix is already present, so the iounmap() is placed between fsl_spi_cpm_free() and spi_controller_put(host). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/spi/spi-fsl-spi.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/drivers/spi/spi-fsl-spi.c b/drivers/spi/spi-fsl-spi.c
index a92671faca2ab..884cecc8e1eb1 100644
--- a/drivers/spi/spi-fsl-spi.c
+++ b/drivers/spi/spi-fsl-spi.c
@@ -721,12 +721,20 @@ static void of_fsl_spi_remove(struct platform_device *ofdev)
 {
 	struct spi_controller *host = platform_get_drvdata(ofdev);
 	struct mpc8xxx_spi *mpc8xxx_spi = spi_controller_get_devdata(host);
+#if IS_ENABLED(CONFIG_FSL_SOC)
+	struct fsl_spi_platform_data *pdata = dev_get_platdata(&ofdev->dev);
+	struct mpc8xxx_spi_probe_info *pinfo = to_of_pinfo(pdata);
+#endif
 
 	spi_controller_get(host);
 
 	spi_unregister_controller(host);
 
 	fsl_spi_cpm_free(mpc8xxx_spi);
+#if IS_ENABLED(CONFIG_FSL_SOC)
+	if (pinfo->immr_spi_cs)
+		iounmap(pinfo->immr_spi_cs);
+#endif
 
 	spi_controller_put(host);
 }
-- 
2.53.0



