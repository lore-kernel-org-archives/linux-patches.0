Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382329;
	b=1YfYp/MZgzH2xsYldTtqOpYZktVuX9qxXrKXLBrZysSVa3gY5IBvPyVp8JsX/6rJTZC4
	 gJB4j/PsV2+MgyaASkUpLZJJ25mG2B2c8gVqx2aXKLFE4qV1k0DpbZ7HIiXuvFlEVBUgy
	 g2nVqg5j6BCYKlFf+HtWagdD1P+rXY70bSz9NC5RT5nL1vZubj/apyjSmbHkCPSThHIM5
	 ZLsXjKLKAKaPfVAADXEL1cdkEQz+wklZHMUkETWEG782Ac2sRCWxdsFSvz1814V8mL3uI
	 /sRDF6ohTGRFRT4jtNPdvvfmhenDO2kwY4eAKoq4D6/S22dGTUt1viaEfT+37PEl4rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382329;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=Ajpox0GKKBH6/E4UL0Bei4HiOevOTqobKv97z8OS4/U=;
	b=SghzkTz4Xg2tvDe252rlsmPD60+UVHYlkZAhWK4IgUEKEx4Xh3yyjy3a9QxbIn4EYUWC
	 TRl4YMqCE6CBpjXnrLt6Zr/7wPVWcvJJDXFDEcFqaKJdoyBlsfFz2UmOm3quqmj8uSbbW
	 FaIfyikUaLARc+xUuF64JL2DWnvgOYUBEywZ3UQ54e1SJE6d6r2fu4E2p53MgxTEQuUUR
	 Qr+TorX0Vc3fQ//1pG5kg4kXBcMi+81WdNaNq7oj7KXQr4N53+GEJs69qc4+jcVS+LxZF
	 K3C0qEMIT8Mj2+Q4xUVWBcC9T7OMydrbNuxvXh9NxDsIBgOjqHaxOzOJ7eMvP9V0woA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zu2LLQBn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87B6F606A330;
	Fri,  4 Dec 2026 11:05:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Zu2LLQBn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 021531F00934;
	Fri,  4 Dec 2026 11:05:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382329;
	bh=Ajpox0GKKBH6/E4UL0Bei4HiOevOTqobKv97z8OS4/U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Zu2LLQBn/fsqdQo0U5pwUcd8CVpq1WdPILAKECyPqQA+RUcIRo7IfnAigEhqcgfzO
	 PbD4VYFDwmkIqGdf4iRCffwPGkuwnSJahP9qVT4IHAHeUf+05hM/wnlISEcF1ihqmT
	 yg1YNmAgDJpZe+jSsMs/IivjiTnpADNO/IxwhVF0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Wentao Liang <vulab@iscas.ac.cn>
Subject: [PATCH 6.18 366/703] drm/vc4: Fix firmware reference leak in vc4_hvs_bind()
Date: Fri,  4 Dec 2026 19:04:25 +0900
Message-ID: <20261204100637.548552778@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Wentao Liang <vulab@iscas.ac.cn>

commit af200e91c7b996177aa90981b2f0e794b085d43a upstream.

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
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vc4/vc4_hvs.c |   18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

--- a/drivers/gpu/drm/vc4/vc4_hvs.c
+++ b/drivers/gpu/drm/vc4/vc4_hvs.c
@@ -1676,15 +1676,6 @@ static int vc4_hvs_bind(struct device *d
 		struct device_node *node;
 		unsigned int max_rate;
 
-		node = rpi_firmware_find_node();
-		if (!node)
-			return -EINVAL;
-
-		firmware = rpi_firmware_get(node);
-		of_node_put(node);
-		if (!firmware)
-			return -EPROBE_DEFER;
-
 		hvs->core_clk = devm_clk_get(&pdev->dev,
 					     (vc4->gen >= VC4_GEN_6_C) ? "core" : NULL);
 		if (IS_ERR(hvs->core_clk)) {
@@ -1699,6 +1690,15 @@ static int vc4_hvs_bind(struct device *d
 			return PTR_ERR(hvs->disp_clk);
 		}
 
+		node = rpi_firmware_find_node();
+		if (!node)
+			return -EINVAL;
+
+		firmware = rpi_firmware_get(node);
+		of_node_put(node);
+		if (!firmware)
+			return -EPROBE_DEFER;
+
 		max_rate = rpi_firmware_clk_get_max_rate(firmware,
 							 RPI_FIRMWARE_CORE_CLK_ID);
 		rpi_firmware_put(firmware);


