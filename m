Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868549;
	b=2O2QP037AYPm22PDA9E6E45ywYWW9cFON1w8eHbcw3I0XknRGETo9yMOAffpHXSpwUzq
	 Z4HerbSPI24PW8TAxG5RDSva4Dwvila2kmvxUHoeWXWltUWMiajHP7pi7LMYGsoejKZW8
	 uR66H15P7tZ6DVgKx5RbYqO6AjTxgEs6dE6g8DhZCSsXniH6wARalZia5h0PAbl9jWE4B
	 IVpE8WTLRqLNIhY6N6rV3TEhiHRnfCz2rKR6KC8CDhNpbXxHEyxRRgdSYQ9b+B7tAAicc
	 TvJyHw4ocflcZwCIAe/CxecayVXw/GFhq1icvA5S98OPNbFHRdNLhAokXgYDl6Ls+TA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868549;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Tow24kcUdGc6MeaJeM1aZJeiMqFqDwpHtaxYlOLDcbU=;
	b=lAsZJAryjrAUFyq1gAv6+0RgMcXuGt9eRD+mWvQwC5s4EodA9xZW1L63ND1noZN1YNYU
	 TXu9ALBw+Pe3TF/U70Nb/XHbZ6+0na7gw9U8q0d3AOSv4TY6Yc02BUSU2WkGzKaQ6k1Lg
	 0bU+I/UfrCaF+p03BO1M0ZNV62YW8B5Qidr2hdAFAoSOp4QeWYs5FntrOadf0iB5/PSnD
	 FXzFD6U6aJC3rlYm6gWdRTG0y89zJKrJ4TNbMbvF23t0PpxWDBk86JU6ntHdAcX0jzxDj
	 12TuAoTVbyVNhhCRDb4vtKqe/tfmUnPB0wEZ3Pp/0zhKtx19e1twCSNldqG4ZJwlNxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dwViu1gt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF73F606A31A;
	Mon, 21 Dec 2026 15:55:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dwViu1gt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5EE2A1F000D9;
	Mon, 21 Dec 2026 15:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868548;
	bh=Tow24kcUdGc6MeaJeM1aZJeiMqFqDwpHtaxYlOLDcbU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dwViu1gtMI5rcDn1Z1OQhp6uGMdrP04Nzw/EwusE5rqWyrrZU/0m1i7TLJ9KZVxao
	 xp8QC3bB3oZcRBe+A18Ak2vO6FGRuFfaA2U60yAeqFMOcyEi6gyUVGciY3tvLcrRtL
	 zFKhTIoNFYnzLB6kHSkMf8001rfgyIVnH9oMPcGQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Linus Walleij <linusw@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 042/359] gpio: rockchip: Unregister gpiochip on pin-range lookup errors
Date: Mon, 21 Dec 2026 16:49:02 +0100
Message-ID: <20261221155106.991536170@linuxfoundation.org>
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

From: Lee Jones <lee@kernel.org>

commit fac1f0836597cb01e19d061df455af23b647429d upstream.

After gpiochip_add_data() succeeds in rockchip_gpiolib_register(), the
fallback path when gpio-ranges is absent returns -ENODATA or -ENODEV
directly when the parent pinctrl node or device cannot be found,
skipping the fail label that calls gpiochip_remove().

Jump to the fail label on both error paths so the GPIO chip is properly
unregistered on probe failure.

Fixes: 936ee2675eee ("gpio/rockchip: add driver for rockchip gpio")
Closes: https://sashiko.dev/#/bug/linux-d336bb33-7381-45ac-868f-1124190c27a1
Cc: stable@vger.kernel.org
Reviewed-by: Linus Walleij <linusw@kernel.org>
Signed-off-by: Lee Jones <lee@kernel.org>
Link: https://patch.msgid.link/20261213164134.3360665-5-lee@kernel.org
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-rockchip.c |   12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

--- a/drivers/gpio/gpio-rockchip.c
+++ b/drivers/gpio/gpio-rockchip.c
@@ -613,13 +613,17 @@ static int rockchip_gpiolib_register(str
 		struct device_node *pctlnp = of_get_parent(bank->of_node);
 		struct pinctrl_dev *pctldev = NULL;
 
-		if (!pctlnp)
-			return -ENODATA;
+		if (!pctlnp) {
+			ret = -ENODATA;
+			goto fail;
+		}
 
 		pctldev = of_pinctrl_get(pctlnp);
 		of_node_put(pctlnp);
-		if (!pctldev)
-			return -ENODEV;
+		if (!pctldev) {
+			ret = -ENODEV;
+			goto fail;
+		}
 
 		ret = gpiochip_add_pin_range(gc, dev_name(pctldev->dev), 0,
 					     bank->pin_base, bank->nr_pins);


