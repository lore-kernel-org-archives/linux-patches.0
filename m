Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438614;
	b=tJnDKOOxHNf53b5IMdN7HdHfovShMx1ZRKtAzJVuMVqXqf0HlgI/InxTpe0QRanfNoxh
	 DGIuhsvBL0+PyfiavaELhe4/8GU9RKGeAb5se1i6j4zpnWDtKEQaCW0jkM/2J3gfcFbJy
	 ZjqZLv49aeyCsG5McCJsQvtDxjdftxxv8/MwJf8NRfOXfnnNLb+yl80LCPxf1IeaWbie3
	 ZN6Ynw1J4Ih7QafJ6hBNpK4grRGL8go8Oeg/LPbNqjTXlVqUtVZg1Ue/3fQpRdY3kSHO2
	 SvDJogE4ml4nBrpYWkJ2IycEObI5pHBFJJKiZFqcy9JQlY5PleMPXmxe8BsT0HxFFJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iXPS6b/Tr1Kmox4VPdlZkZI30W9gr7tlNB6mHWIfI6A=;
	b=bY/Tfs5kPTtoYqx3HOZ4FF6DzoiTSoUXWMgjjVDfCu78Q633A/c34LJ0dGyJF0ncBGfh
	 bsl9twrjCYM9yoCLbxkzHfKr8GgXpkOzJfJfFHjvvyc86qItQMJOSae7otSef2erq+o+f
	 2eY2RsNiVhOV9FyOdpm6tYa1Vn70a2tZKuu5t6Y6N2WFODcNiQ46fMQii5zzd7/JjEYOM
	 b9+op9PzioRUcVCpzOcMxhrfyQNKenX2Tbnv1wbSiQ4o2vqGWJoBrNcGTlVConsiBIhbL
	 /b+2osADoDlKA4YWLT1D189ZH6uLVGpPrZf2gAUHRp9rvq87k6Lx8YggQSV3wP4cSJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Orsl6MPJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F504606A329;
	Wed, 16 Dec 2026 16:30:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Orsl6MPJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30CDA1F01562;
	Wed, 16 Dec 2026 16:30:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438613;
	bh=iXPS6b/Tr1Kmox4VPdlZkZI30W9gr7tlNB6mHWIfI6A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Orsl6MPJXgFdzvuLb4Ww3n472ToNvajrGmRDQgOINtS2XKplahXXzg2qAANOpEB+4
	 gdWEWmFSklrYBJItexRJbwtLq7CV2dwLAUgGhxyDT/IRaqUTmH24cyIeHCBiBQD+bD
	 g8gSR5jsSL8MXoqYAxw0KmuGJieMt2ZaL8XgECyA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Sashiko <sashiko-bot@kernel.org>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk@kernel.org>
Subject: [PATCH 6.18 406/986] memory: atmel-ebi: Disable SMC clock on probe failure
Date: Wed, 16 Dec 2026 15:44:25 +0100
Message-ID: <20261216145338.896340733@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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


