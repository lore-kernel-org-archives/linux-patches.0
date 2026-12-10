Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912134;
	b=rOAArVXYv4kAjMM4huwms5fNmiDBeVyRRTRjFuZHm1nKRiJoBeVJ15P/67R5A0ylTak2
	 m6IWGkIG6kKJgvBHfMlHHyzF0WMlem1Rqmi49e/3BIxe3IRzZt4ODVGs04yQNofPopLiD
	 TrRjRROD+/Pg7muqNcNGKRAyXmeVhmunIouVlm4MffnTm5mCxXI047Pj2awxq9xFHr2+l
	 sp1WJxaudPT4ugEbt7wfi4xOjOKr0/s6ZkPOb+/e5bcgElHKimA3uPKy1PO2ZoXHhoxn4
	 kOCkDOdNOFRhkyP7KmLJiPYAHx9M2xQY78SqFGkkTF1HcXuYjBoavAs/uWdCVQNJcWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=G/2iQPnn+ZbTCUABCknw4h0op/fWHHusTga8d8W/kLw=;
	b=UHpPTNB4l9dElI0IWEm2Zrt4TZLbNPZbc8N+/2BCBggIRqL6Rxz/h+duHRq+GS7wxm6b
	 W0XsVfF0WbL8e9IND2QU+QgO1Hfl9rIQ41IVR4BwfjU5Lu3ufEkiNB+wXjAqLEMIfJyWH
	 O5j2Q+6jWhJgP+ctDHTOSQ6Hxml8u55B1i61qDZ8ETpcOYyNkbAHy1LtykvmbzLngFAN+
	 GfYmeP2i/gpDcMaEW+AKkJQGKIMp19taOcPRkvUxQTAksuGNxDCzFrtyQEE78oNb/U6iT
	 GbYHB8qWCzzi6xnpncEY41VyhBlmIpdcgOLUpRygzagH1NX6G4nsw/E8/iQxs76qT9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mmjRbuFM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5478E606A336;
	Thu, 10 Dec 2026 14:15:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mmjRbuFM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 652D71F0092B;
	Thu, 10 Dec 2026 14:15:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912133;
	bh=G/2iQPnn+ZbTCUABCknw4h0op/fWHHusTga8d8W/kLw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mmjRbuFM1mmvRg80eRn7QjLhecVZlIHkh3UMeU2K9nLoDCMU1yL74XCgGaRV7ONE0
	 BEYlRxvuq+FjIXJ7AaRvRmjt7IbrLR/IypLXemr/rFE+h9ppE0eBU2+cvdBDlw3DIo
	 SnyGB/4DN+WlNTmSzMOWzacA7Ae1dddlqM85wkio=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 206/588] pinctrl: qcom: sm8250: mark egpio as a GPIO pin function
Date: Thu, 10 Dec 2026 14:34:38 +0100
Message-ID: <20261210134037.427179426@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 0c77a239ed4f8853901d6627aa479ab52633b760 ]

The egpio function in the sm8250 driver is registered as a strict pin
function. With strict pinmux, a pin muxed to egpio cannot then be
requested as a GPIO.

Use MSM_GPIO_PIN_FUNCTION() to tell the pinctrl core that this pin can
be used as a GPIO.

Fixes: b39e9199fbe1 ("pinctrl: qcom: sm8250: Add egpio support")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261126-qcom-pinctrl-egpio-v2-1-521fb057d3bd@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-sm8250.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-sm8250.c b/drivers/pinctrl/qcom/pinctrl-sm8250.c
index f05361f3100db..388503bc5783e 100644
--- a/drivers/pinctrl/qcom/pinctrl-sm8250.c
+++ b/drivers/pinctrl/qcom/pinctrl-sm8250.c
@@ -1029,7 +1029,7 @@ static const struct pinfunction sm8250_functions[] = {
 	MSM_PIN_FUNCTION(ddr_pxi3),
 	MSM_PIN_FUNCTION(dp_hot),
 	MSM_PIN_FUNCTION(dp_lcd),
-	MSM_PIN_FUNCTION(egpio),
+	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp1),
 	MSM_PIN_FUNCTION(gcc_gp2),
 	MSM_PIN_FUNCTION(gcc_gp3),
-- 
2.53.0



