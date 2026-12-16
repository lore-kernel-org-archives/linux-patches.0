Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435904;
	b=hED7Sb4f1HUZjatpwg/4yOpluCcmCBeh8BIPG+ZBdTegpYU3EWoJyC3ApGBJ5ah3tuzp
	 VtybkwlYgPUcLVovvnfRkaiok8ZoTIY2+FqF6L0h9QqkcC6ZfW/VwSrTbfLy1g9RR8D9x
	 tBxIX4Tlvk3a3VfXXmZNTryJIBtub6L01Rcl98wKGCRg9JS2zJnAbHn9gBdMcnR57ToId
	 bskmsQsiPlAFhpBrY/BciNLYF+bN9cPYOXr55uIDocZeBTnPSyFujmUHewpS4hQGC18ZH
	 bOYVz48UpwotiAEFXS1srjt/+GFQB9ugGdDkKJguw6v62mDaIK4mCy9z3E0aEOgdovA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435904;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rkZJryUhBMOR/SSJWujg5qLCOKlGxx2OE4IjOFlzg+8=;
	b=RMrVyNeGvWyiLjRh/9+bVlRIG6zXNCaJXdx+03FTeb+gDmBxPqPDmHTdnhsAlmLogUpZ
	 Rs4LSjfLIMKvczvR9elLQ0aoMG2COfIPF36+SAuOvRUj/wgml/RKdFOlj2KhdDD/+frO2
	 ULPEtVW3iKpG499LR2Oti/TKVOLGD+HgUblyqV7P8aypH1Jhel1AaNQGjWOFYvA6834i5
	 sR33CM/Z8uMDgKxYTcXS/G202YU44xKUyn6jf+k2zmmpakB3cVmBGavYn98q/9gSxIF9q
	 JfyYsuP5TPi9wrF4B5Y4n/unZg+tarkgKI2UKKRAZuflDidnDn4k+X7K04Mk+HStVgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AvEON7y8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0D3C606A31D;
	Wed, 16 Dec 2026 15:45:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=AvEON7y8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 518281F00936;
	Wed, 16 Dec 2026 15:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435903;
	bh=rkZJryUhBMOR/SSJWujg5qLCOKlGxx2OE4IjOFlzg+8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=AvEON7y8Hp6dO6DR1Fe4nAzQNHXxC9haFBD1IzB4QeR+xRFYxYoxbMqkubf+42of0
	 M/AjzB6TThCNbbBvVDjstIIgYfRuNmQzWLdwLl92yJgZwbBCUwt0A09oUmKU4k0Da5
	 /ADaaWu8Y+SIMwI77fN0kYOCAQVLVYnhB4mm0xh4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rui Cao <i@udp0.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>
Subject: [PATCH 7.3 0817/1124] power: supply: mt6360_charger: Set the input voltage limit in CHG_CTRL6
Date: Wed, 16 Dec 2026 15:49:18 +0100
Message-ID: <20261216145403.293605052@linuxfoundation.org>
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

From: Rui Cao <i@udp0.com>

commit 0f281bc667fd465440be7fa67a448f62d717b3f4 upstream.

mt6360_charger_set_mivr() updates the MIVR field (bits 7:1) of
CHG_CTRL3, but MIVR lives in CHG_CTRL6, where mt6360_charger_get_mivr()
reads it and MediaTek's own MT6360 charger driver writes it. CHG_CTRL3
holds the input current limit (AICR, bits 7:2) instead.

Writing input_voltage_limit therefore never changed the voltage limit
and replaced the input current limit with the MIVR selector: 4.5 V, for
example, set AICR to 250 mA.

Write the MIVR field of CHG_CTRL6.

Tested on a Redmi Note 13 5G (MT6833 with an MT6360): with this change,
writing 4.6 V to input_voltage_limit only moves CHG_CTRL6 from 0x0d to
0x0f and reads back as 4.6 V, while CHG_CTRL3 stays at 0x72 and
input_current_limit at 1.5 A.

Fixes: 0402e8ebb8b8 ("power: supply: mt6360_charger: add MT6360 charger support")
Cc: stable@vger.kernel.org
Signed-off-by: Rui Cao <i@udp0.com>
Reviewed-by: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Link: https://patch.msgid.link/20261107-mt6360-charger-mivr-v1-1-ae6fcfb21bb9@udp0.com
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/power/supply/mt6360_charger.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/power/supply/mt6360_charger.c b/drivers/power/supply/mt6360_charger.c
index b4d462343151..ccd5c2006299 100644
--- a/drivers/power/supply/mt6360_charger.c
+++ b/drivers/power/supply/mt6360_charger.c
@@ -414,7 +414,7 @@ static int mt6360_charger_set_mivr(struct mt6360_chg_info *mci,
 
 	linear_range_get_selector_within(&mt6360_chg_range[MT6360_RANGE_VMIVR], val->intval, &sel);
 	return regmap_update_bits(mci->regmap,
-				  MT6360_PMU_CHG_CTRL3,
+				  MT6360_PMU_CHG_CTRL6,
 				  MT6360_VMIVR_MASK,
 				  sel << MT6360_VMIVR_SHFT);
 }
-- 
2.56.1



