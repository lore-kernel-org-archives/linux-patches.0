Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910756;
	b=pVc0WukmPiLArwSY1xYzdQZ+FPHL8B8WDu/hM7DYjmBs+NJhkdcu2Q1Z0evRGMgj7MTJ
	 DqxjtO7AlkRtiJQdLuBbYT6rxk7xD1J9y+S9TGfSmv7X2d+4Qy0n6teT238NIYY3qfhFH
	 8y6aFPwvwgtuzJcwwrHWvcH6cj9thUbCyDCWJUAYifi2iT4vrRzQVPwKRyBwNeCt5Ewbp
	 eE8GxxXSYic7PlDzD4FNUkiRZKOgYWwifqsFl86BgmVgdhpsuoQU1WczzVFEgqbC0kzk0
	 ak2Hllb/WZ4dxBZMForsXcc8bqWtdyBIgUJkr4QX0R07/33NvfBZQFaABcF5+Na6UNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910756;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mJ5o3wyJD38SU86/uqjXBcc7m2e5ZQdbXIcQw99GGK0=;
	b=aQMtL/jPNXWG59d9Xs1bwFHrdjasnCrjwzTLpr+DgF40h9bO4vWtB6ynV593Ytd0dD1i
	 hQV6nR9wPIwOZw6J4CJBStWpD5GP1lyVCNSmhZfLrHyprp5e1CzA3b+BsZllfSz2D/2Uh
	 JF2aTYOujO4uPvdLu6kt/PtWh244wQLtPuDWMcMPOJM5vqyOqYque89GHlNIT06WO6+Gk
	 peej0NiblUp/ypyzGq934lP+no+T4XRveaPbvsTOsJyJb8x1oWxgsMxIg5M/75V+scp1R
	 aTx63zhdToCZHQscP5eGe2GVybczHqVh1L5q/ENEmVjJ71+jvFB/btRubWjTmjH9bhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2gtB+vf8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 727CA606A31A;
	Thu, 10 Dec 2026 13:52:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2gtB+vf8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C50981F0092B;
	Thu, 10 Dec 2026 13:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910756;
	bh=mJ5o3wyJD38SU86/uqjXBcc7m2e5ZQdbXIcQw99GGK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2gtB+vf8vE75QkUQiKTSxnyRujzYskas6p9zchXAicV4qAimRfwSVsN3yThYqp9uI
	 z25iChvVOADne0fhUaNaKqad7E0qd+6Ho+4O9uxk5cMtr2VCED+xAUfdMu92A23ZhU
	 H6UMY7IWGWqLfomjYGf0CLqs4OqsD55WKSaqou08=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 226/509] pinctrl: qcom: eliza: mark egpio as a GPIO pin function
Date: Thu, 10 Dec 2026 14:36:13 +0100
Message-ID: <20261210134029.363513630@linuxfoundation.org>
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

[ Upstream commit 7950d02193d557be6f088a214e6a4a44a7e3a134 ]

The egpio function in the eliza driver is registered as a strict pin
function. With strict pinmux, a pin muxed to egpio cannot then be
requested as a GPIO.

Use MSM_GPIO_PIN_FUNCTION() to tell the pinctrl core that this pin can
be used as a GPIO.

Fixes: 6f26989e15fb ("pinctrl: qcom: Add Eliza pinctrl driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261126-qcom-pinctrl-egpio-v2-4-521fb057d3bd@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-eliza.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-eliza.c b/drivers/pinctrl/qcom/pinctrl-eliza.c
index 58545e14710e2..8e1f678648729 100644
--- a/drivers/pinctrl/qcom/pinctrl-eliza.c
+++ b/drivers/pinctrl/qcom/pinctrl-eliza.c
@@ -1239,7 +1239,7 @@ static const struct pinfunction eliza_functions[] = {
 	MSM_PIN_FUNCTION(ddr_pxi0),
 	MSM_PIN_FUNCTION(ddr_pxi1),
 	MSM_PIN_FUNCTION(dp0_hot),
-	MSM_PIN_FUNCTION(egpio),
+	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp1),
 	MSM_PIN_FUNCTION(gcc_gp2),
 	MSM_PIN_FUNCTION(gcc_gp3),
-- 
2.53.0



