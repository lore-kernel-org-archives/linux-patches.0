Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384450;
	b=16qgbvpepLlQXlhsPCxbVhkhvBtmdNQlMW5Ax9LIUDOy6mbQCV++HuyhLP2r3qDMbZve
	 MpTmHyjmKqoAj7jK9MmhntvEdJ4y8sSgGpNGBlKXJzeQkXDLPohukxi2c7iyrUqs5aq74
	 nAQbajCeuHc1tQZYOZ+d3UsQYHV4XRAXXYf63bdhJ7UxiY/IZ/PaU14BDQ+bZbzLxrUAg
	 jIcDYCKAZM2NQAWogP2qZNxW2yPooY9nnnQlkvnV7I0HkqDEEbJgh6cIAikG6rmblPhIE
	 A+Ut3ypVoDTM3XAJP4nNFAmCoBWoEkC1PK2Ol6iZ57+6wi0MDqKfWtQuIS9o/FrEx0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384450;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SVYsznx4pPbvlDTl4J1o/zU+vhBAkKnaSWnN7lEEmT4=;
	b=W5YL4xpuepH2yFhAuXZdLYhJ4H6OaL8WlIxFV+OChFJBXNTqmXAZMaeBHl9XlpWoXp+F
	 F1iEF7H7CTj+v1bpaqxWFfw+JoO4mOsFChs85P/xQOSjjV3Uh3IN4R78C2IHsTV1TxMpN
	 cbLcBjqTw1N00H2HNpxw2Kw946i4jidgngdrferlm8Elpfgyp1ts3oAaVsS6ks1OO5hbe
	 fxBabLNegd3ILMHS1+kjrMZ/bBAyIXzFWR4mP/FfM6B7eq1zuwN+FLTwKvSMqm9EKON3F
	 fNIDDceKk5m8KoUxLyj1y08BOt0C0pcmSO5eNOd2FRGMILlfEHyscubpIQQa5r3QXug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pGprZolg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB64D606A322;
	Fri,  4 Dec 2026 11:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pGprZolg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F6FB1F000CE;
	Fri,  4 Dec 2026 11:40:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384449;
	bh=SVYsznx4pPbvlDTl4J1o/zU+vhBAkKnaSWnN7lEEmT4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pGprZolgy4QIoPlZDNlVyAQIEnL3pOdCL1e/2w8ak87G9IvfJwr+oRf7B+N277Aui
	 KPUYKi/cmuXy22oT3xq/oUq0aJEdeEQn+3YjD55TmZpKm3sTwBVNnI+9aYO5mjBMMK
	 ram5AkY1NWnbWm3cKpM5EA3EW+LN7BT5qhMKk8GM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0103/1167] regulator: qcom_spmi: Drop unnecessary of_find_property() call
Date: Fri,  4 Dec 2026 18:52:10 +0900
Message-ID: <20261204100704.777043700@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Rob Herring (Arm) <robh@kernel.org>

[ Upstream commit 7540bd3398675e54cbd7324c47be8cd3c7a6d9c5 ]

There's no need to check for presence of "qcom,saw-reg" before parsing
it. If the property doesn't exist, parsing it will return NULL.

Signed-off-by: Rob Herring (Arm) <robh@kernel.org>
Link: https://patch.msgid.link/20240828130056.3481050-1-robh@kernel.org
Signed-off-by: Mark Brown <broonie@kernel.org>
Stable-dep-of: 053c50a70525 ("regulator: qcom_spmi: don't take a sleeping lock in the SAW IPI")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/regulator/qcom_spmi-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/qcom_spmi-regulator.c b/drivers/regulator/qcom_spmi-regulator.c
index c95f6e9c7ab57..6cd000d727824 100644
--- a/drivers/regulator/qcom_spmi-regulator.c
+++ b/drivers/regulator/qcom_spmi-regulator.c
@@ -2399,8 +2399,8 @@ static int qcom_spmi_regulator_probe(struct platform_device *pdev)
 	if (!match)
 		return -ENODEV;
 
-	if (of_find_property(node, "qcom,saw-reg", &lenp)) {
-		syscon = of_parse_phandle(node, "qcom,saw-reg", 0);
+	syscon = of_parse_phandle(node, "qcom,saw-reg", 0);
+	if (syscon) {
 		saw_regmap = syscon_node_to_regmap(syscon);
 		of_node_put(syscon);
 		if (IS_ERR(saw_regmap))
-- 
2.53.0



