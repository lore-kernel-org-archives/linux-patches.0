Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434790;
	b=vnjBgxqCG1L62g+KExR2nUada+yhOrmBOlVfoh8WKgEsS8dVqW4X/NcQFm8EItHKA12d
	 61hqcC3Q4WpoNGZCptExIdKFsE+KIFC2w97jaOZK8Dcu670uam66yXvC2CQtTir8mZmVO
	 jHqt9+viuYPxvwrYsx5C6a3ungYNxd22W52B2fu64ouD2ccR/Ov61uCQUWDsscg3z5w6B
	 lTbj2oOC0j84d6a0OyO4khYoWX2z/K+UezXRakEACnpuwK+sRPQCzWgRLCS5MpjiGc3H+
	 TTrTFxZ+dprNsy/8SuA98Me+1slTdf//5wsE+JCyL+bC2rz6rWBjmYesTcRW2YKzNHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434790;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/oIa1QLKf1nBBUXkNb1IBRQ6R4I/f+QFF8+eZk6RXH4=;
	b=uGSs+1J0tNb90uyDuueVpprHVKb1gz/n02RdqcGuODhcdTOlmGdQVvELBwZ55rKlOINY
	 f47C8Diqxx0lW5oYwvmMqX2YoUhHIkADHj+A8iyRTTgiD5NYO2AIlXeWxb3oJyHej7Vgm
	 nzNDXAR+yg41bH2xt8QCh8pQsHVpN1/ahyGQe9QmypcGK+UvJr0KXCZcPE5u6PvXYZs0u
	 Ydw91tBinEQqvuSW3i32lCSJeG2jcSLWCTjkjePJ+XiY3mh9KWy2/XeFeqR3M1g8J4DhQ
	 3SOb/ITU+r7aMncvdvmmMHxb4LTlx8P5tJ08lsVzdF3gVhI33z/sByYH8nvo48fO5Bw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WaO0ZyPL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA67606A31D;
	Wed, 16 Dec 2026 15:26:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WaO0ZyPL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E5FB1F00936;
	Wed, 16 Dec 2026 15:26:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434790;
	bh=/oIa1QLKf1nBBUXkNb1IBRQ6R4I/f+QFF8+eZk6RXH4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WaO0ZyPLrfbeVwVm5fjrP5gO6JO+Ffisf7F2OEogrkrGyyXbgfmNSw6eVAMVzsSVl
	 dxGtDSgx4zb6HsfelZ6ESTN7JTzhxLs6NBGlVbGWClAsLnpgV0rN2A2kBTUijA2+H+
	 /5t6PPvt4TC1ic0UQGo4/qi5BGURrrvOcCb1OndQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 7.3 0470/1124] memory: atmel-ebi: Disable SMC clock on probe failure
Date: Wed, 16 Dec 2026 15:43:31 +0100
Message-ID: <20261216145354.239861805@linuxfoundation.org>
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

From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

commit c3cc990de568e949bf6a3cc93c8950bc1bd58dc1 upstream.

Unprepare and drop the SMC clock reference, if probe fails to avoid
resource leakage e.g. during probe deferral.

There is no remove() callback, presumably on purpose so only error paths
are handled.

Cc: stable@vger.kernel.org
Fixes: 87108dc78eb8 ("memory: atmel-ebi: Enable the SMC clock if specified")
Reported-by: Wentao Liang <vulab@iscas.ac.cn>
Closes: https://lore.kernel.org/all/20260917101623.2146392-1-vulab@iscas.ac.cn/
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-8e236c81-01b2-4274-a213-11c3f31acfc2
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Link: https://patch.msgid.link/20261030152405.281376-2-krzysztof.kozlowski@oss.qualcomm.com
Signed-off-by: Krzysztof Kozlowski <krzk@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memory/atmel-ebi.c |   27 ++++++++++++++++++++-------
 1 file changed, 20 insertions(+), 7 deletions(-)

--- a/drivers/memory/atmel-ebi.c
+++ b/drivers/memory/atmel-ebi.c
@@ -562,7 +562,7 @@ static int atmel_ebi_probe(struct platfo
 	}
 	ret = clk_prepare_enable(ebi->smc.clk);
 	if (ret)
-		return ret;
+		goto err_put_clk;
 
 	/*
 	 * The sama5d3 does not provide an EBICSA register and thus does need
@@ -572,14 +572,16 @@ static int atmel_ebi_probe(struct platfo
 		ebi->regmap =
 			syscon_regmap_lookup_by_phandle(np,
 							ebi->caps->regmap_name);
-		if (IS_ERR(ebi->regmap))
-			return PTR_ERR(ebi->regmap);
+		if (IS_ERR(ebi->regmap)) {
+			ret = PTR_ERR(ebi->regmap);
+			goto err_disable_clk;
+		}
 	}
 
 	ret = of_property_read_u32(np, "#address-cells", &val);
 	if (ret) {
 		dev_err(dev, "missing #address-cells property\n");
-		return ret;
+		goto err_disable_clk;
 	}
 
 	reg_cells = val;
@@ -587,7 +589,7 @@ static int atmel_ebi_probe(struct platfo
 	ret = of_property_read_u32(np, "#size-cells", &val);
 	if (ret) {
 		dev_err(dev, "missing #address-cells property\n");
-		return ret;
+		goto err_disable_clk;
 	}
 
 	reg_cells += val;
@@ -603,11 +605,22 @@ static int atmel_ebi_probe(struct platfo
 
 			ret = atmel_ebi_dev_disable(ebi, child);
 			if (ret)
-				return ret;
+				goto err_disable_clk;
 		}
 	}
 
-	return of_platform_populate(np, NULL, NULL, dev);
+	ret = of_platform_populate(np, NULL, NULL, dev);
+	if (ret)
+		goto err_disable_clk;
+
+	return 0;
+
+err_disable_clk:
+	clk_disable_unprepare(ebi->smc.clk);
+err_put_clk:
+	clk_put(ebi->smc.clk);
+
+	return ret;
 }
 
 static __maybe_unused int atmel_ebi_resume(struct device *dev)


