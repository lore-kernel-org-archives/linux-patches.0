Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868544;
	b=G3o2cmaUycltrSr4JWPg7PQhp46m4Tx+J63W2Bm8aliaANuAkkslJlzERkEcbaK8v1zy
	 H+lx1gi22WFxV5b4eMHdrHlz9Aq9WAT3+LDQwOuU15bAShJ5Q+LykfSx3mmF70/h1x50F
	 xUpfeWGSqSKQdlIc3j3TsgMJ7nxpizrr11phjkDyw4ZasKI+HQO/14fCr5Y401kh+E8Ax
	 Mg88QOA10HKAoLHqM9fgjSX1iVwYdnK3MfSAfI1/zTInZozlggEqqJUOtbDcvzKvGB/QP
	 FyXQbG4D0uRjePF5P9wVPQcgHBvibsYpV7HvyccHTOVNWG8JPetuqXgWGSuovM2GCcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868544;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O5lTiehRugRc72tytuSex8qBR0YtWKL3voWSHJ7zlJ8=;
	b=n6r+/BuMhFcWxO3N9XEMGSLWAblS08jXBnpdcMHD+eLDWJb8cZNp1/5ISm8NrP+r94t/
	 qqldErazwJoBUF2WkftxDVw1xMTynZJLudxjMWjTnAbRifqGMLmpNN5Pjf4ATCH/DxRRX
	 4LJwqPQchZKDLchaoFEJZqmfg8fIBREZ8IEhO9Dn5mpIvOp3b3eKvBTiBA3K7T4tFiSP+
	 aEYklkthKKRbh9Hsa/XuCuOKV2i1d0CQdzQosnOL+UvUGTW+pdj/RrXFldDyWjm73CgGm
	 dAiUP2+VjJzK6Wy4223tDklqGinV7HAQ3zRLnuIJxQki3diSs3+FGb3E5CaTRa1X1CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WDHEZLbD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073D9606A31A;
	Mon, 21 Dec 2026 15:55:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WDHEZLbD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F2AB1F000D9;
	Mon, 21 Dec 2026 15:55:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868543;
	bh=O5lTiehRugRc72tytuSex8qBR0YtWKL3voWSHJ7zlJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WDHEZLbDhVJQlL1jcMIr4LwTbjLwxN6v8Izh6ch4+Qgejd9GH42gyZD79FMGLW2Nt
	 9f2+Sftq8OQUcEiaQvOhlIuycAJYQQy+Y6GR5ax7bdlAo/PgADa0n1xs4maeTS1zE0
	 kBTU0z1o+c+drcY6DxZKorSotUCLG337D/EKZqh0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ziheng Wei <zihengw03@163.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 040/359] gpio: nomadik: fix line label leak in nmk_gpio_dbg_show_one()
Date: Mon, 21 Dec 2026 16:49:00 +0100
Message-ID: <20261221155106.945114453@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Ziheng Wei <zihengw03@163.com>

commit 567d998a3ecad398fdc3c2d9bdc9d2afdbd01379 upstream.

nmk_gpio_dbg_show_one() duplicates the GPIO line label using
gpiochip_dup_line_label(), which allocates a string with kstrdup(), but
never frees it on any return path. Repeatedly reading the debugfs GPIO
file leaks memory on every requested line.

Use __free(kfree) on label so the duplicated string is released on both
the early IS_ERR(desc) return and normal exit. <linux/cleanup.h> is
already included and the kfree cleanup handler safely handles
IS_ERR_OR_NULL().

Compile-tested only on x86_64.

Fixes: caf7e135c297 ("pinctrl: nomadik: use gpiochip_dup_line_label()")
Cc: stable@vger.kernel.org
Signed-off-by: Ziheng Wei <zihengw03@163.com>
Link: https://patch.msgid.link/20261214132554.227855-1-zihengw03@163.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-nomadik.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpio/gpio-nomadik.c
+++ b/drivers/gpio/gpio-nomadik.c
@@ -417,7 +417,7 @@ void nmk_gpio_dbg_show_one(struct seq_fi
 		[NMK_GPIO_ALT_C + 4]	= "altC4",
 	};
 
-	char *label = gpiochip_dup_line_label(chip, offset);
+	char *label __free(kfree) = gpiochip_dup_line_label(chip, offset);
 	if (IS_ERR(label))
 		return;
 


