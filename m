Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910768;
	b=grq6+VQAaUsknv/cSmKcqKI700tLeh4Q/qBDmRyyreMYzPr/udUIL/lqBWtnYdS7V4LL
	 uP9SlA2o5JEQ3nnijFe3/CTQz0FuEI79qo5ALXrkA3QzvXe+gcEyC4FsMRWIvrsUu2uiD
	 QgnRujEAjee6CFWOaE8in7kq3AV2ho5oXOD2Ta4zpWXQQyAHEEcDxvi7gw14qNdOk0MW8
	 lk+rYcJmBXmwvgJ4cTSHHC/BegbjBAph98qq4NQV5n131KKpQiaDBTjbce2co8fkMKBdS
	 H3zgUyb+YTya13/t7QpaCMdt3El05dKHR08kFSFyx595BCE1W2wWgaUwolsvSoxcRNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910768;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PJevkG7YwH+Ie/T6VzdKHoW7G1n9enqpua8wVHG6rn4=;
	b=m4a4ERxgVtcxNdY3u4/Pfmix3eA4bHWOzSnbx+LJCKsfR+ZACsMWRgkSVoh4BiQhUl7N
	 TlDvaBGFdqyQL4rwi21ORtvYpB9q+LT2/hbyvZIpvs0ZFGeBNewDynt9V94GqGWAG1dDQ
	 FqUgr+zemRTew67Swd4Rxsz/E46GKSCXO4KJr2TwDhvbIZQnq9L2Z4mowB+HDTk0+TsAD
	 3WBrpayIsMmU72aZkTPE+oDoDqYq8yN95CoM9BoQN91jWgOyGMOhiZXju75a1emJO5k0W
	 fpWCWJkxtiDKhOdJt5F/gMS0oJTbK5Gnt1tAwVSnH0I2xLbfi7uwQnRRUHHTr+ejOPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TyCiW93C;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA136606A325;
	Thu, 10 Dec 2026 13:52:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TyCiW93C
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 43E901F0092B;
	Thu, 10 Dec 2026 13:52:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910767;
	bh=PJevkG7YwH+Ie/T6VzdKHoW7G1n9enqpua8wVHG6rn4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TyCiW93C8lhdY3pH3VOVlfZKIj5sNaE5SAB4kfkCuj4i3cMok694R/zpgSPRL5UI1
	 ADXMo+iDtE3Ks6RRLvCC0/7YR5wUhnSOsqIqktU/lbEUlZi+62Oml1ww5Z2rcD13N5
	 yQibln5SqtNEbJHVOFYDGOBDz6bmf4PbmBxh1ASQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 229/509] pinctrl: qcom: maili: mark egpio as a GPIO pin function
Date: Thu, 10 Dec 2026 14:36:16 +0100
Message-ID: <20261210134029.441493352@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

[ Upstream commit 38d3f870a1cb4eeb4c51a690d51590519de46de2 ]

The egpio function in the maili driver is registered as a strict pin
function. With strict pinmux, a pin muxed to egpio cannot then be
requested as a GPIO.

Use MSM_GPIO_PIN_FUNCTION() to tell the pinctrl core that this pin can
be used as a GPIO.

Fixes: 251b53103a2e ("pinctrl: qcom: Add the tlmm driver for Maili platform")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261126-qcom-pinctrl-egpio-v2-7-521fb057d3bd@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-maili.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-maili.c b/drivers/pinctrl/qcom/pinctrl-maili.c
index b9ff0f4479410..5b75994134238 100644
--- a/drivers/pinctrl/qcom/pinctrl-maili.c
+++ b/drivers/pinctrl/qcom/pinctrl-maili.c
@@ -1226,7 +1226,7 @@ static const struct pinfunction maili_functions[] = {
 	MSM_PIN_FUNCTION(ddr_bist),
 	MSM_PIN_FUNCTION(ddr_pxi),
 	MSM_PIN_FUNCTION(dp_hot),
-	MSM_PIN_FUNCTION(egpio),
+	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp),
 	MSM_PIN_FUNCTION(gnss_adc),
 	MSM_PIN_FUNCTION(host2wlan_sol),
-- 
2.53.0



