Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441283;
	b=kvw0xDf/V8DhjY+pXB5plqqjiyMyZPvNp1UfrIcMAGwtuA87bqs4jJHWwhIQOqwKpKF0
	 dZCWg+XE5wqPyFhu7z1Ur5/Qpd5RCOyXT5Df+idthXlAcg3DYIMCzOkXzu0XL3GS+LghE
	 pQE4ezGJXMgR8DP5LtKdWZIQWX1V0bVkpEGaeIueG+TBtcVV2nLhcpUGBPgetwKWozv0G
	 UX3bgIRuW1P/1SGcoqHwQAlPHjF9zb+F5wNE7XmVq3mX0IyY4tDquTlJs+u//e/zQbK64
	 kn6mypJeoZ52cAeAwfWjF5d8TVHuK1dfapFugQq6Bzlb8iA4DqF7FLOLphHibO5medg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441283;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7CGDl4/HoXlFAQOpnCf8JCVaE0enKasm+TqOUxX1xtc=;
	b=MlMJK5g6Nw3i2uJjI1Hss3UBuolWNzsiktjOixoWE+921Z+Ek+PGxxwvrh0qn2rxYB2I
	 v2zixd3Ly0xXIyZ6SaX0NaYUf2xhlnlwrRD0j0FLneND/KU976jxvM/zJb8s75e7pgWQq
	 Fs5Vi4M/C5t4NycWHQg/SpBNigzhcf0BhgBFsNnBLP8YBJW39TweRU2rXSnaCqcn2lTpA
	 cD6euqbcU4dJTaZrqBKvWK5VjZkQMtFZ8UbuPX3we0em6EZco9KD4R1yz1m5Ee8Bql/ls
	 TlosA1CdU8M1N5+cwLpeLaT9qeUF75S2HzFs1nE3i2QtvW+D2ITydCqQlM/y/IHMhCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kBM7mfZX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42547606A322;
	Wed, 16 Dec 2026 17:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kBM7mfZX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F7711F00936;
	Wed, 16 Dec 2026 17:14:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441282;
	bh=7CGDl4/HoXlFAQOpnCf8JCVaE0enKasm+TqOUxX1xtc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kBM7mfZXEtJ+nxq0uGdFRzmAZvQ1oEXFnxKehLliVI4VOTt9v+svKcf8xZjaMQ+//
	 gNrtqao2E+4cXmA6lm/stqFW92fI4br1sDswa3nXT5TA1txN6QtfB2lkQiT9r/1XRg
	 YZVr8Z/fr0YBWaql4w/isc7Gy/4olavph58+eL1M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.12 369/747] memory: atmel-ebi: Disable SMC clock on probe failure
Date: Wed, 16 Dec 2026 15:47:19 +0100
Message-ID: <20261216145315.968223284@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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


