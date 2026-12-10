Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910765;
	b=4mjAcVifBwm9UeQ52fzUZQ6Hi57UzsdZSEhGw/Jnc7gROytS1xxkx3F6fQZzLQHEBUW2
	 BHKcC1CacxGzOYmn8VcKdglB9ua3UkHiQQshAeJ9x9ye9l8jwWyF6NkEmM24Qg4a8yjRj
	 Pm6G4m5ACK9Rk7wJkLgv26prEbLkfLwEOCclo6FWwkpzQSx+IqQWum6xss3MlX5UyU50/
	 CIPHf7GcIW9DColYZuXRoCowhY+kk2b+bFpYU6d1l4XSq0cqHDmookwfJjKKHJzGZssIC
	 roToAgbFBr+KNL7wtu5iXDtusQMN/TLxh/kM8yIBKMaR7JaZQWfbL5UDuGfDxLTPXkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CLDwYiG0bYrZ3sb8l2X2mmcaSOSFuXma+LjdmeWSMsE=;
	b=dxiIw4lHb/YXjX6Ot9L9phoTeDYq6faMS7FqmTuosVgAZQPUbhA4fTpB4BzCub5lC560
	 nzxEGSiT7hR9Vnr6QEs5bB7cr0Fm5gpGXN/SIKQu2uj4t5MkvIalBx5nl1wY/IJf1kbBR
	 MCfdCp/tKuVswr/aTZKTS4azkkpeHH0Hs33GERh7YjNvTIosbORn3yvjXmPp7J6Fy+r/p
	 LhJNh9viIDJdEed0BtB9m4yKkHdsnp7+0Sf56J4IHgt4hwaL8jn3IYzE8WkaBVxZmdKiD
	 bLKuVyufaR9CfYsH19gOSKH8aZK1u5Vrh/PXAvw2zTmwKzNWICYim+uGU7JCkkniyQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MLM4BkT7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 036B8606A31A;
	Thu, 10 Dec 2026 13:52:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MLM4BkT7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4D57A1F00A04;
	Thu, 10 Dec 2026 13:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910764;
	bh=CLDwYiG0bYrZ3sb8l2X2mmcaSOSFuXma+LjdmeWSMsE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MLM4BkT746uI3651i65jQ+XlH+CCopsC2tuVS2INWlDC32ywyjRk8z1kKcih5a3be
	 vj0KctTWWGbJ3VoGlyUCx8bAPLOWj3FZytLnX/NFKxmEwwpHYME9hiLrvCDFLpg/I4
	 /or1Nyj1RGu7sCJqAOI21i+YQUvH1OUYGTBhqGRs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 228/509] pinctrl: qcom: kaanapali: mark egpio as a GPIO pin function
Date: Thu, 10 Dec 2026 14:36:15 +0100
Message-ID: <20261210134029.417048675@linuxfoundation.org>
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

[ Upstream commit f0426d6bf6271db4434de160913ca910e2a23f8a ]

The egpio function in the kaanapali driver is registered as a strict pin
function. With strict pinmux, a pin muxed to egpio cannot then be
requested as a GPIO.

Use MSM_GPIO_PIN_FUNCTION() to tell the pinctrl core that this pin can
be used as a GPIO.

Fixes: 35ff9c6b318a ("pinctrl: qcom: add the tlmm driver for Kaanapali platforms")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261126-qcom-pinctrl-egpio-v2-6-521fb057d3bd@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-kaanapali.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-kaanapali.c b/drivers/pinctrl/qcom/pinctrl-kaanapali.c
index e95ac064b84ce..b1644aca1197a 100644
--- a/drivers/pinctrl/qcom/pinctrl-kaanapali.c
+++ b/drivers/pinctrl/qcom/pinctrl-kaanapali.c
@@ -1373,7 +1373,7 @@ static const struct pinfunction kaanapali_functions[] = {
 	MSM_PIN_FUNCTION(ddr_pxi2),
 	MSM_PIN_FUNCTION(ddr_pxi3),
 	MSM_PIN_FUNCTION(dp_hot),
-	MSM_PIN_FUNCTION(egpio),
+	MSM_GPIO_PIN_FUNCTION(egpio),
 	MSM_PIN_FUNCTION(gcc_gp1),
 	MSM_PIN_FUNCTION(gcc_gp2),
 	MSM_PIN_FUNCTION(gcc_gp3),
-- 
2.53.0



