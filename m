Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388075;
	b=0Sx50bg50EYpsr98zHRZCrCor+An0OBY/nk7FsFqOcr7nzmk6eAA8i1OztoaB59I6d+Z
	 KwlNOhfnn83k44zc668UaPlRa3GQdz6BqeFisOznlGs79DTdsnrluimuLo2eeflgeqo4t
	 qgJnReKY4vZbY56TXSdMQValcGy7ZAnarFvlnF8z4fnF2ALEoSHm2GyqQ1LGTWP5Pd+1u
	 lcDJRkva8b0IMuhCpBLHTovG/GT+op7XrHNntaPXt9n4wfP3scu5ugL6ZfHiImWEoikd/
	 vKNuxhSP3Xn1wEY1MQnUMqSpLJ9pcFKsuaGMiyyTWixg7s3x4VaHSddjff4JxZDz8/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388075;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4wbgikBAjqniAL0E6Gf8t2MYuarLBO43SBao2UqpIF0=;
	b=pB9BTYJiEdJKBLuh3dV8j31Xoi9BZ/y/RYZDoOQL+l+7xlE14ZSz29OxIBaBnV4XgPXu
	 udCWH3qVgk7zCbza8eNl2kvBq+R8S/K2u6r1qeoSe7FlvAVucBaSFQahGIsisVD32ht81
	 hKAxDB80Qp7r0qhpe+moi43TVcyGNeGq9Cvl3Ix5DZDeGUQftarZkPqvdWnpRxu0PS9mw
	 HPtPbDbsnrTZUXPRyfcFFilruoiUxScCA54uqF3NpytlLfKRTcdQrC9IR5OlFvPEDslxz
	 YkxZP7OEvJiL1LIqhTDwsOPEcj4ydqlgZgkqGme+cNBLemF/8F+MPOptvC8dJ2koKnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jl7loYqP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01E01606A32C;
	Fri,  4 Dec 2026 12:41:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Jl7loYqP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 259041F000C2;
	Fri,  4 Dec 2026 12:41:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388074;
	bh=4wbgikBAjqniAL0E6Gf8t2MYuarLBO43SBao2UqpIF0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Jl7loYqPpFlmvrpTWudWPF+oJdpEthvI6xzjlELiN5eEUb5ELjlRAwe65uZbGbYJE
	 22KbGhDgfaiarBbfGnmQELsf3T7P5urPQVMLEjvKu0U5X8m20uYEdmtH3wKySCz6Sj
	 PcmcOeElMyR418e/v3FPL2DoDXsCUE67+HuimK9Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Igor Velkov <iav@iav.lv>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.1 0474/1059] mmc: meson-gx: report busy from DAT0 alone
Date: Fri,  4 Dec 2026 19:00:05 +0900
Message-ID: <20261204100656.532214518@linuxfoundation.org>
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

From: Igor Velkov <iav@iav.lv>

commit 318fdb75f4dc9d18ae621b9fb25eb11160c95649 upstream.

meson_mmc_card_busy() reports busy only while DAT0..3 are all low. A
busy card drives DAT0 low and leaves DAT1..3 to the pull-ups, and the
callback is defined as "Check if the card is pulling dat[0] low". So a
busy card is reported free, and the core, which prefers card_busy over
CMD13 in mmc_busy_cb(), stops polling after CMD6 and erase at once. The
controller hides this on R1b commands, where it waits for busy itself.
Once max_busy_timeout is reported, the core sends the longer waits, the
120 s BKOPS and 240 s sanitize switches among them, as R1 and has only
the polling left.

Look at DAT0 only, as sdhci_card_busy() does. The checks around the
voltage switch in mmc_set_uhs_voltage() still hold: the card drives
DAT0..3 low together after CMD11 and keeps them low together on
failure.

Fixes: 186cd8b7f586 ("mmc: meson-gx: implement card_busy callback")
Cc: stable@vger.kernel.org
Signed-off-by: Igor Velkov <iav@iav.lv>
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/mmc/host/meson-gx-mmc.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/mmc/host/meson-gx-mmc.c
+++ b/drivers/mmc/host/meson-gx-mmc.c
@@ -1112,8 +1112,8 @@ static int meson_mmc_card_busy(struct mm
 
 	regval = readl(host->regs + SD_EMMC_STATUS);
 
-	/* We are only interrested in lines 0 to 3, so mask the other ones */
-	return !(FIELD_GET(STATUS_DATI, regval) & 0xf);
+	/* The card signals busy on DAT0 alone. */
+	return !(FIELD_GET(STATUS_DATI, regval) & BIT(0));
 }
 
 static int meson_mmc_voltage_switch(struct mmc_host *mmc, struct mmc_ios *ios)


