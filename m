Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435112;
	b=ARkwonWcgKsI8OV4h6CE+ZJmhcl4HemP5uk3NrrXVWRURSE6AD60gMQhVdGCZby9Gasn
	 YdFHBZCewjkv55fsZk2FWUPqTx3EQ0a/rrT7PdLZhcBgG6KJxVxt5sn+zDCYDTYNarMUb
	 Qr2hHkXP43+WWL46QJjbv/v3sH6DlgfmfwD953dEMynG0XkNmtf/r6bpE+GbnrpkE4kF0
	 H9+m0E/zfPusEj4HQLz/7HeVf3YIGY1KEVIz71PToBy6QkSyWMCr0lYeJsxDR5mSYi6Za
	 br3rvkhs+HegJ2W3nN0Yk59IwWorRkEzHcjOAEpZpZfI7NkZDjI3wOVmRQD/HtkpfYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435112;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xvbm9qzxpBU4nefQ3GtmCE1ykxLcjta4ksiCztDSysE=;
	b=1tmaLtAykSdJbYgoL/OK4DfEqHrQG3aRWKTOdG9d3sQEXzgsP/V8C95D8HUnXkrz/WyW
	 GFi+1pSz0KsVAXzsYYHeCIjhcOjTfWkViok9KLQjtnFL7NxgEg7zCqZLgm/qoQP70hHIv
	 YTNnQLLAg4YCx0TDqhruehhd0y1VIxtQyjholSYX+vWMmwkvR8d/YdUanAZomYJ7K17yF
	 1cSa9Xkn4d9EzSRB+B+RC7umAl1UKQE6IEtlWXXXR9YXTECjGu5iVE2KNTrJTWpPVYlJE
	 k6STQR+WEHoUBDsk/O41G7Kz+3pu99xnzMmFEQlgE8gCXtxqdgj2m9XyjzJzQsFWBtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V3EhX7Dp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3137606A320;
	Wed, 16 Dec 2026 15:31:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V3EhX7Dp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA2221F00936;
	Wed, 16 Dec 2026 15:31:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435112;
	bh=xvbm9qzxpBU4nefQ3GtmCE1ykxLcjta4ksiCztDSysE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V3EhX7DpyXS2QnXu+ajzbP8ambf6M9z07z8rYkcu7m+zALN274wl876W6ht8/QZ8I
	 aVB/DD325Q5Rg7cpQCbDprutY+nQW6LK8QBOTSGImQLgmZSHdVlF48PTBVrWR/SPsP
	 LumdSNLmec5ZQKgEiP6Izz+JCTci2x2wMMH71+wo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Norman Herms <dockseed@proton.me>,
	Mika Westerberg <westeri@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0585/1124] gpiolib: use the of_xlate() result when hogging lines
Date: Wed, 16 Dec 2026 15:45:26 +0100
Message-ID: <20261216145357.240637350@linuxfoundation.org>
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

From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

commit 64b7a47c24cd1fa01fd7e70bdfd72ea95c8c8e60 upstream.

Since commit d1d564ec4992 ("gpio: move hogs into GPIO core"),
gpiochip_add_hog() takes the hogged line from the first cell of the
"gpios" property. The of_xlate() callback is still called for OF nodes
but only to get the flags so on controllers that compute the offset in
of_xlate() (sunxi, Qualcomm PMIC GPIOs, tegra186, ...) the wrong line is
hogged.

Use the descriptor returned by of_xlate() for OF nodes.

Cc: stable@vger.kernel.org
Fixes: d1d564ec4992 ("gpio: move hogs into GPIO core")
Reported-by: Norman Herms <dockseed@proton.me>
Closes: https://lore.kernel.org/all/qh4LV99kGaQYdQuGbsPX4b9Fm6Cip_Ow7ImY4icfwI8IsbMQy_09FovZY82b-_HVkDmR2ELMlKe8bzCuBB5NpaZizoO-s4tc11zAX30FDhw=@proton.me/
Reviewed-by: Mika Westerberg <westeri@kernel.org>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Tested-by: Norman Herms <dockseed@proton.me>
Link: https://patch.msgid.link/20261125-gpio-three-cell-hog-v1-1-724b15c4f0d8@oss.qualcomm.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib-of.c |   10 +++++-----
 drivers/gpio/gpiolib-of.h |   15 ++++++++-------
 drivers/gpio/gpiolib.c    |   14 +++++++-------
 3 files changed, 20 insertions(+), 19 deletions(-)

--- a/drivers/gpio/gpiolib-of.c
+++ b/drivers/gpio/gpiolib-of.c
@@ -728,9 +728,9 @@ struct gpio_desc *of_find_gpio(struct de
 	return desc;
 }
 
-int of_gpiochip_get_lflags(struct gpio_chip *chip,
-			   struct fwnode_reference_args *gpiospec,
-			   unsigned long *lflags)
+struct gpio_desc *of_gpiochip_get_hog_desc(struct gpio_chip *chip,
+					   struct fwnode_reference_args *gpiospec,
+					   unsigned long *lflags)
 {
 	enum of_gpio_flags xlate_flags = 0;
 	struct of_phandle_args args;
@@ -744,11 +744,11 @@ int of_gpiochip_get_lflags(struct gpio_c
 
 	desc = of_xlate_and_get_gpiod_flags(chip, &args, &xlate_flags);
 	if (IS_ERR(desc))
-		return PTR_ERR(desc);
+		return desc;
 
 	*lflags = of_convert_gpio_flags(xlate_flags);
 
-	return 0;
+	return desc;
 }
 
 #ifdef CONFIG_OF_DYNAMIC
--- a/drivers/gpio/gpiolib-of.h
+++ b/drivers/gpio/gpiolib-of.h
@@ -25,9 +25,9 @@ int of_gpiochip_add(struct gpio_chip *gc
 void of_gpiochip_remove(struct gpio_chip *gc);
 bool of_gpiochip_instance_match(struct gpio_chip *gc, unsigned int index);
 int of_gpio_count(const struct fwnode_handle *fwnode, const char *con_id);
-int of_gpiochip_get_lflags(struct gpio_chip *chip,
-			   struct fwnode_reference_args *gpiospec,
-			   unsigned long *lflags);
+struct gpio_desc *of_gpiochip_get_hog_desc(struct gpio_chip *chip,
+					   struct fwnode_reference_args *gpiospec,
+					   unsigned long *lflags);
 #else
 static inline struct gpio_desc *of_find_gpio(struct device_node *np,
 					     const char *con_id,
@@ -48,11 +48,12 @@ static inline int of_gpio_count(const st
 {
 	return -ENOENT;
 }
-static inline int of_gpiochip_get_lflags(struct gpio_chip *chip,
-					 struct fwnode_reference_args *gpiospec,
-					 unsigned long *lflags)
+static inline struct gpio_desc *
+of_gpiochip_get_hog_desc(struct gpio_chip *chip,
+			 struct fwnode_reference_args *gpiospec,
+			 unsigned long *lflags)
 {
-	return -ENOENT;
+	return ERR_PTR(-ENOENT);
 }
 #endif /* CONFIG_OF_GPIO */
 
--- a/drivers/gpio/gpiolib.c
+++ b/drivers/gpio/gpiolib.c
@@ -1036,9 +1036,9 @@ int gpiochip_add_hog(struct gpio_chip *g
 			for (unsigned int j = 0; j < cells; j++)
 				gpiospec.args[j] = gpios[i * cells + j];
 
-			ret = of_gpiochip_get_lflags(gc, &gpiospec, &lflags);
-			if (ret)
-				return ret;
+			desc = of_gpiochip_get_hog_desc(gc, &gpiospec, &lflags);
+			if (IS_ERR(desc))
+				return PTR_ERR(desc);
 
 			/*
 			 * If no line-name property is present, fall back to the OF
@@ -1054,11 +1054,11 @@ int gpiochip_add_hog(struct gpio_chip *g
 			 */
 			if (cells > 1 && gpios[i * cells + 1])
 				lflags |= GPIO_ACTIVE_LOW;
-		}
 
-		desc = gpiochip_get_desc(gc, gpios[i * cells]);
-		if (IS_ERR(desc))
-			return PTR_ERR(desc);
+			desc = gpiochip_get_desc(gc, gpios[i * cells]);
+			if (IS_ERR(desc))
+				return PTR_ERR(desc);
+		}
 
 		ret = gpiod_hog(desc, name, lflags, dflags);
 		if (ret)


