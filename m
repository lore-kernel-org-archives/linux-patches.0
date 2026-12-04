Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385570;
	b=EwcoByTBfbc1nFFpKchGbZi0Pofn23Em3gYJWkyamA1bb25OXDJlHwolpwnGPyQhjBTJ
	 mlscNauR2Fx25h/vT33uWDnLU1GlXkTf4tzum2oEwCErDh744TP6SXIu3Lz139luFKUGK
	 H8Xfbv7tzIlwvae858P7CG9jkfsTD093XrMYu7ElzcaP7neK0bqBw6fDkKdm05HuTnkH5
	 1aqR/3Yf4fuldaDFv7cejtUsJwUwbft1cFrdt5b+Zo3lfgentwVJGsIAzYkT7a0cgJcFO
	 3zhp3++ZViFCEsY39Ip9L46s9z6ly+gUKx1V2vMVSBBoXWJYB1jJUI/d9pVceaasA8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qAHRA928YFjA/dhIzrMGpBgFZk4umPA00rxyXwViUsQ=;
	b=MQGD46a1dvBQWqOLA9dnD8KumdKcTeYdk4i8uanV1cwTAzCOJyEhdu2Hqb27sglMYlNs
	 xOuyLxhw5HzayGks+7Qq705j+vAQXsUzUVWZiYNkgf3kBoip9vJhNi+VPKc251k5g+8Gc
	 oeRARVdjjr1zsQWfLUPX79Dldhp4eut5LZr2umldp9u9O1V6Uc0AW2XzgbUGSXswWNwyR
	 rriGo2RZlEmVboFXlbyPpb6CMoG+jbdLmCcKZUe4zQ05Fx7c7FQgKp+UHvN2Y/G+4IRPq
	 tKmLiZQHFMSVE6o61jwYuN+e8NJejbW36dYmASiSIE7+dy5MSrqHYRRojCJAYLLZNzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TxZFpjcT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBB8B606A32C;
	Fri,  4 Dec 2026 11:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=TxZFpjcT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E50A01F00936;
	Fri,  4 Dec 2026 11:59:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385570;
	bh=qAHRA928YFjA/dhIzrMGpBgFZk4umPA00rxyXwViUsQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TxZFpjcTIex7206Lx6bnudGf+lOURXwuadPGbhE5SSwOe3xKBKw3jXGOOh3ZxyDz1
	 6txtdpeu5lbpvD1UpiBY6vJbieWayZMMPJOauFa01CWlUbgcTOCZ1mwEkQoQUr5HYi
	 pnPSPY6y06kaOU9CK2QURyde0b/Ono6/Rq+s3vps=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Cunhao Lu <1579567540@qq.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.6 0587/1167] gpio: rockchip: Fix debounce arithmetic for GPIO v2
Date: Fri,  4 Dec 2026 19:00:14 +0900
Message-ID: <20261204100717.340767193@linuxfoundation.org>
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

From: Cunhao Lu <1579567540@qq.com>

commit 13467fd6998f5da4f5b4f172f1af3d9c48d5de8f upstream.

The debounce interval calculations use unsigned long operands. On 32-bit
systems, the numerator used to calculate the maximum interval overflows
before division, while multiplying the requested interval by the clock
rate overflows before it is assigned to a u64. A zero debounce clock rate
also causes division by zero.

Use 64-bit arithmetic for both calculations and reject a zero clock rate
before division.

At 32768 Hz, a 1 us request rounds to zero divider periods. Subtracting
one then wraps the divider value to ULONG_MAX. Decrement only a nonzero
rounded period count so that such requests use the smallest divider
value.

Fixes: 3bcbd1a85b68 ("gpio/rockchip: support next version gpio controller")
Cc: stable@vger.kernel.org
Signed-off-by: Cunhao Lu <1579567540@qq.com>
Link: https://patch.msgid.link/20261023-fix-rockchip-gpio-v2-debounce-v1-1-f1141bd5b58f@qq.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-rockchip.c |   15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

--- a/drivers/gpio/gpio-rockchip.c
+++ b/drivers/gpio/gpio-rockchip.c
@@ -192,20 +192,25 @@ static int rockchip_gpio_set_debounce(st
 {
 	struct rockchip_pin_bank *bank = gpiochip_get_data(gc);
 	const struct rockchip_gpio_regs	*reg = bank->gpio_regs;
-	unsigned long flags, div_reg, freq, max_debounce;
+	unsigned long flags, div_reg, freq;
 	bool div_debounce_support;
 	unsigned int cur_div_reg;
-	u64 div;
+	u64 div, max_debounce;
 
 	if (bank->gpio_type == GPIO_TYPE_V2 && !IS_ERR(bank->db_clk)) {
 		div_debounce_support = true;
 		freq = clk_get_rate(bank->db_clk);
-		max_debounce = (GENMASK(23, 0) + 1) * 2 * 1000000 / freq;
+		if (!freq)
+			return -EINVAL;
+
+		div = (u64)(GENMASK(23, 0) + 1) * 2 * USEC_PER_SEC;
+		max_debounce = div64_u64(div, freq);
 		if (debounce > max_debounce)
 			return -EINVAL;
 
-		div = debounce * freq;
-		div_reg = DIV_ROUND_CLOSEST_ULL(div, 2 * USEC_PER_SEC) - 1;
+		div = (u64)debounce * freq;
+		div_reg = DIV_ROUND_CLOSEST_ULL(div, 2 * USEC_PER_SEC);
+		div_reg = div_reg ? div_reg - 1 : 0;
 	} else {
 		div_debounce_support = false;
 	}


