Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915461;
	b=qz3c3S8RB/vfHI8+s6xrWKrpFpdyZzNb01mQmEjcg/pvhdks9rZztVUrBo2fstzYa3x8
	 PxkQwmzKiQtlrKB+BxExHdb3xTrPTpl8+X6ZlMTsfhdgdoJ5QmkW9infI5JnBwq3zj7GU
	 U/OIwIf9Abc9PrZAk4IPrzLGb4dOSFKA6MSsIzOYeQSZjwWReyS/fH86gnsBtxGMBtbNC
	 no4Ng4Jo+kzSkMd8qDV8jJDmCb3y7gL0djVTguL/TaC7t+kwJdo5gQ6Rfdy7i5ysA33/Z
	 tHOrGv9Pu2M3MhGUlIjESPtgWwJ26rNSGH+IfP7DdRauh/eychDiV2hUd/+kXA29edw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=J0GM59HY8+v4o4PibZExRX1G3bT/aFcgujqc1frbYCA=;
	b=Jm+Iw2PP0fHtA+1doL4EwFqPc32l3BYCTYlGb9EQJ7lV2FDWOR1UbXB/wBUygdQb8uNy
	 0+WMxQfk3vIPcYTjhhaTTsqwybqZYTTEqqhogZ9cy1jtpO7Jv3sXKlNWtseKvGkXf5RkQ
	 U700LDWR/i5XqRFeoYvxezdOkEYRUc6siSbu5uDBG9P2EMZIVapS9OJ6CrXCKFtIZ0xZp
	 sompZmZS0A/n5tb+ove9ENliaNKWhnmsV94HUkQubqHOd6HrEqDT4sTXlcl1ZKFDfqiUO
	 CuoZVMTzGuXjBWT+Fs+FlFKTTx/f0rkzgIePjl2lD1x262baVegQ7ubVbIR4NBfuUqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UurEP4zE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E35DE606A31A;
	Thu, 10 Dec 2026 15:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=UurEP4zE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 423001F0092B;
	Thu, 10 Dec 2026 15:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915460;
	bh=J0GM59HY8+v4o4PibZExRX1G3bT/aFcgujqc1frbYCA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UurEP4zEPbVY59s2c+vnNR4RupAoRKlkq1hgBiVDGQMuVk9ylBPqlISyL0vObqDXJ
	 a2qrsnAaKFS4ySNBU0DQcM6INqvsX5X85qURWhcZhRht3109UgSlebV+0UMfEblAXz
	 QUFUYxSUqnT7rgvWWqpuhurJJ8Ney7AseFSG7FoE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Wentao Liang <vulab@iscas.ac.cn>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 041/502] drm/vc4: Fix firmware reference leak in vc4_hvs_bind()
Date: Thu, 10 Dec 2026 14:33:09 +0100
Message-ID: <20261210134024.236190746@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Wentao Liang <vulab@iscas.ac.cn>

[ Upstream commit af200e91c7b996177aa90981b2f0e794b085d43a ]

The firmware reference taken via rpi_firmware_get() is leaked when
either of the devm_clk_get() calls for the core or display clocks
fails, as both error paths return without releasing it.

Fix it by moving the firmware lookup below the clock lookups, so that
the reference is taken right before the firmware property is read and
released immediately afterwards.  The rpi_firmware_find_node() call
moves with it: the device node reference it returns would otherwise be
leaked by those same error paths.

The candidate was found by our static analysis tooling, and this change
was prepared with assistance from DeepSeek-V4.1-Flash and GPT-6.1-Sol.

Fixes: 2a001ca00ad5 ("drm/vc4: hdmi: Rework hdmi_enable_4kp60 detection code")
Cc: stable@vger.kernel.org
Suggested-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/20261106092016.2282805-1-vulab@iscas.ac.cn
Signed-off-by: Maíra Canal <mcanal@igalia.com>
[ sashal: Moved the rpi_firmware_find_node()/get() block back after the core clock lookup, and the core clk_get uses a plain NULL name because the context differs from upstream. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_hvs.c | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/drivers/gpu/drm/vc4/vc4_hvs.c b/drivers/gpu/drm/vc4/vc4_hvs.c
index 4e74617e493e0..45a4733e69c8f 100644
--- a/drivers/gpu/drm/vc4/vc4_hvs.c
+++ b/drivers/gpu/drm/vc4/vc4_hvs.c
@@ -853,6 +853,12 @@ static int vc4_hvs_bind(struct device *dev, struct device *master, void *data)
 		struct device_node *node;
 		unsigned int max_rate;
 
+		hvs->core_clk = devm_clk_get(&pdev->dev, NULL);
+		if (IS_ERR(hvs->core_clk)) {
+			dev_err(&pdev->dev, "Couldn't get core clock\n");
+			return PTR_ERR(hvs->core_clk);
+		}
+
 		node = rpi_firmware_find_node();
 		if (!node)
 			return -EINVAL;
@@ -862,12 +868,6 @@ static int vc4_hvs_bind(struct device *dev, struct device *master, void *data)
 		if (!firmware)
 			return -EPROBE_DEFER;
 
-		hvs->core_clk = devm_clk_get(&pdev->dev, NULL);
-		if (IS_ERR(hvs->core_clk)) {
-			dev_err(&pdev->dev, "Couldn't get core clock\n");
-			return PTR_ERR(hvs->core_clk);
-		}
-
 		max_rate = rpi_firmware_clk_get_max_rate(firmware,
 							 RPI_FIRMWARE_CORE_CLK_ID);
 		rpi_firmware_put(firmware);
-- 
2.53.0



