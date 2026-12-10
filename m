Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912136;
	b=EdpXB5TCUkOUyFLpZksC8ebcZh3iUfw3DXdeNGS7PG0WQxWzh9QzRNcFMqAtLTIkLH95
	 E3PR4uj5y+0Ohu4ufCvf3HRHFZfLxQ15SxbtQg6/74qOcAl1hWFwdo+LZ1CuszmZJGbwD
	 U6fxfo8RN/r+i1LK09CTi7u7s3kzTg5puOAGidwW+lL4mPgkgn8VM1MokYogMTu1RXkxo
	 MghvCDmW8YMojk3glMPk5KWhij2BaNv0cAL7V5pm0Q1ptravh3OXCxiXSExvokZqmC7jx
	 gbJQTIqS5TZ4oK0kwiQzjUBF8h2CHcWRtEJzzwaCecozXqCDEcwRaI5izA1j9DgYwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912136;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ns6ZzYgdl1c5BmTh8x7NhaIaOi94Iq7NqOFSKCPZRQ0=;
	b=xm3vV689/oYZ+VCYLTevz4+bfZAIMxNUEIp/JxfaJHyzEOp2qj9aOHl5vTNbTgc/aqsb
	 JwIvbwPlLDfzYKy1jkjOurA2RtNKGt1lmoyLlwwYLcejHKMfkpcpn7ZyrWInvvkXh8U7R
	 FcBkCyqQtzXxkNz6kiKyDGe8rOSHR1ygauvvl4YPccdUwR0703PivWkyTg1HejsiyivGu
	 5o+mHaYzHMw5T1bbEBjn2SYoGVouojfqc8GznB9bjv+GGWS0VRrM2uQW4cb4nbBTd/pj0
	 G3W6x9N96+Xv11BfOBPnNVExy2ddtO1MlCWWMlDGxJJOfrWj+VqAsWsOfqPjaWjx91g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GnDgSlWl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD05B606A327;
	Thu, 10 Dec 2026 14:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=GnDgSlWl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B8231F0092B;
	Thu, 10 Dec 2026 14:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796912136;
	bh=Ns6ZzYgdl1c5BmTh8x7NhaIaOi94Iq7NqOFSKCPZRQ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GnDgSlWlNZhjdE5PdbN/coQwgoZFoTzk9OiCWNZxc9LZxcuSEnioKSODH3DNhdH0P
	 Rt3BxIQkFkqT14J5aPiSr3bs9flyPJFPBrbCZMTaByYl2nIkduLEEbXpPmeAxIQO/Y
	 FBS3UEHAFR5mOlaoaaNjJ5gVWXYTk7XgQDX4hQjA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 207/588] pinctrl: qcom: milos: mark egpio as a GPIO pin function
Date: Thu, 10 Dec 2026 14:34:39 +0100
Message-ID: <20261210134037.451297629@linuxfoundation.org>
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

[ Upstream commit 44788a3a359a0948405641dd7051a77457f99ef8 ]

Commit 480dc1952404 ("pinctrl: qcom: mark the `gpio` and `egpio` pins
function as non-strict functions") converted the gpio function in the
milos driver but missed egpio. With strict pinmux, a pin muxed to egpio
cannot then be requested as a GPIO.

Use MSM_GPIO_PIN_FUNCTION() for egpio as well.

Fixes: 480dc1952404 ("pinctrl: qcom: mark the `gpio` and `egpio` pins function as non-strict functions")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Link: https://patch.msgid.link/20261126-qcom-pinctrl-egpio-v2-3-521fb057d3bd@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/pinctrl/qcom/pinctrl-milos.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/pinctrl/qcom/pinctrl-milos.c b/drivers/pinctrl/qcom/pinctrl-milos.c
index 19abd5233a2c5..2638666667ab5 100644
--- a/drivers/pinctrl/qcom/pinctrl-milos.c
+++ b/drivers/pinctrl/qcom/pinctrl-milos.c
@@ -996,7 +996,7 @@ static const struct pinfunction milos_functions[] = {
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



