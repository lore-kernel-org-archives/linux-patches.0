Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436567;
	b=AGwV9PMCY3Xg9xOKZdi7CpQVTaeazYOU2S0udF3CCMduobUpFLmJ76tBlldXaflDsF+1
	 m0NYqqSJ+rF5+1rO2if7VOhZHLyS6xk9pENgWEqCuYqTro89kppWY4ssSUUMQAyFN+QFB
	 /aEceVoT0UXibSRnSFhK2/bP8/elwUo5Jfx1GqsalU6/3o74xpS3PwSbzTUFzMn0XdNWo
	 6Tp3oKYrUBVo0xkDcOsUJ7+L3oDlrAQun6EHTCj8R6Y2cnkXhXE6kUiT+glpJV5zvZiqj
	 KhiEc10zApggRZouwBPHbDrpWkSCaGIPxi90pymD8Vj4gbCcgFqHTbY8bpsrQJXeTlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436567;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=P8A/8FrQb6M/f3+B8H9VdVKEGGA4Z0dRTqgqnD09apY=;
	b=xFpOXTcAhud/+GmdlLklvbq2SM2rHxZEfrMfzOBQxs4cTWM6R66VnePtMseaiszMYKPc
	 0qQKJzYLnpR25G1Lpez+2sFpUBCMtBxNo0yiP0tjZbOn2GQHFoy0YLyQXRNikxYxtORLW
	 6YtOuKO8eklC0KvIWKiKjka7j88tdjElyNLirs6MeTYiGZ7kpWckasxkIsmPxJyLHKZGH
	 Qzj+hZHIzfa84awazZ3L3uB/+KSHUgaJgEh0Xk2JUD/OHQ+aSMGT0STD06OQQdxNZ4azd
	 U/kDXNt1ZTqqEVdFe88fy09zNWvgIRHI1XLTJmv5iE4dJJBn/P4LbVEiNTHayKwkVGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="1fu/SCR8";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D77DA606A338;
	Wed, 16 Dec 2026 15:56:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1fu/SCR8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 352871F0156A;
	Wed, 16 Dec 2026 15:56:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436567;
	bh=P8A/8FrQb6M/f3+B8H9VdVKEGGA4Z0dRTqgqnD09apY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1fu/SCR83zktoM4L6YvQBKUenRsmgdNxQ+NriGNkg2Dv08bQxQDqNfb0PJVMjaoZQ
	 Veg3iQXs6Pm3XzmpYQZnoEQUmuYz4MVfiZnaEJCJpYREJFSGEkuMaZ0NnFvafTMMR+
	 3fczdv/lck3HUAem4qmVwahS7BMZG2SWqZAIflPs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Praveen Talari <praveen.talari@oss.qualcomm.com>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 1101/1124] spi: qcom-geni: Add shutdown callback to quiesce hardware on reboot
Date: Wed, 16 Dec 2026 15:54:02 +0100
Message-ID: <20261216145410.428702104@linuxfoundation.org>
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

From: Praveen Talari <praveen.talari@oss.qualcomm.com>

[ Upstream commit 3958b39fa5b76d692ed548ce6c7c563f465ff8fb ]

During system reboot, an active SPI transfer can leave the GENI Serial
Engine in an indeterminate state. On VM-based platforms, if a DMA
transfer is in progress when the VM is shut down, the SMMU can raise
context faults as the DMA engine continues to access IOVAs that have
already been invalidated during VM teardown.

Add a shutdown callback to suspend the SPI controller and abort any
in-progress transfer, ensuring the DMA engine is idle and all IOVA
mappings are retired before the system resets.

Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
Link: https://patch.msgid.link/20260818-add-shutdown-and-panic-notifier-for-spi-v3-1-8b62c4bc2d21@oss.qualcomm.com
Signed-off-by: Mark Brown <broonie@kernel.org>
Stable-dep-of: 5bb070e3f968 ("spi: geni-qcom: Fix sub-byte transfer packing and length calculation")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/spi/spi-geni-qcom.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/drivers/spi/spi-geni-qcom.c
+++ b/drivers/spi/spi-geni-qcom.c
@@ -1066,6 +1066,13 @@ static int spi_geni_target_abort(struct
 	return 0;
 }
 
+static void spi_geni_shutdown(struct platform_device *pdev)
+{
+	struct spi_controller *spi = platform_get_drvdata(pdev);
+
+	spi_controller_suspend(spi);
+}
+
 static int spi_geni_probe(struct platform_device *pdev)
 {
 	int ret, irq;
@@ -1241,7 +1248,8 @@ static const struct of_device_id spi_gen
 MODULE_DEVICE_TABLE(of, spi_geni_dt_match);
 
 static struct platform_driver spi_geni_driver = {
-	.probe  = spi_geni_probe,
+	.probe    = spi_geni_probe,
+	.shutdown = spi_geni_shutdown,
 	.driver = {
 		.name = "geni_spi",
 		.pm = pm_ptr(&spi_geni_pm_ops),


