Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386951;
	b=gR1+oweaguCHpIaPcfJEY7g/hXDdw7EnclbwLQ0aV39z39K9GbNkrlhnHNA8xDP/VSq5
	 XypgCtRpSDww0SxSBnXzvYniM2jHwRY8CzejJ0ooX8Mhe6sq7flVidtb/Dew4pCWBX4LJ
	 rGYZVCtIfCLQH/T03KXnEBhZGlzMeZsxV2VIdGhZor02HOnrhpkhsiiE2P0R6cm/IvglI
	 887fkol7CqoqlbLoz1Wdn08aG/iZugpanSf5qHkZ+VAnHMV4OuUmqV/qbXHPI5Fsptk/0
	 Nby3SSiEZBTR2Wyybdr7/UfmcKs4wXHc04t7VQsGnBKVKCGRUzobjtXDMZC6jaVQWRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6wo00Lbfbf+bRFcUXlpQiA9sjjYKd71P9987a0YrH8M=;
	b=GYQcDgodmIUW0oNP1NNXTgre0SVlS7DI+wN0m8ks2xLKgOWPHDE+99C7TUoVfn/bPfMY
	 m30zCTVZrmqac7cCIqKWQYUhuybB5Os/BFhzv/TlsUuC6h4mtc07GcIdoHaH5cVYHs3HM
	 3EV8S4QKea8YJt2M08qpYJc4OlxxJDTPt2XEG5MgVh0QhviMaY9LEQnm/giW7Nbcs/gjs
	 jDo3LAZRv6VK8Q0W2ana9rDkR4L9PKyib2bLf67cM24YpO+kNpUBMFaA/b1Aq5vo35Zv3
	 DrpK++NO3FhbqfjXPnhQ5jYTsO+bWSP4MJJYbEKdw3CpNO8IyrxLKwBYgL3/OzIv7pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TY+ZTmA8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C884606A32C;
	Fri,  4 Dec 2026 12:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TY+ZTmA8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4EA5C1F00A0E;
	Fri,  4 Dec 2026 12:22:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386950;
	bh=6wo00Lbfbf+bRFcUXlpQiA9sjjYKd71P9987a0YrH8M=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TY+ZTmA88rRT+37VYc7Ce45i6j57xVYafZJH50675v62sNPNlP60JQ8mNagtQ1tpW
	 sjF6GQh2r1IIWrGKJvGmjM5EJKBZpPEJFxezHPSkusS+PP+d7Xze+d2jPkoYwsM8On
	 0xIugQ3zl7RRToAbTq/jgjcnZlqCE7LVY/s00noU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Rob Herring (Arm)" <robh@kernel.org>,
	Mark Brown <broonie@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0072/1059] regulator: qcom_spmi: Drop unnecessary of_find_property() call
Date: Fri,  4 Dec 2026 18:53:23 +0900
Message-ID: <20261204100645.962541659@linuxfoundation.org>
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
index 3e312729741e7..873f5c1b829fa 100644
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



