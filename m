Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438879;
	b=xqII+PlyzzMJgO+nOR7BTd7LwKvJ4R+CIUhFRFflCZm06Unqi12ppj+Qb0eHcEtkP9s1
	 ygeppAcpGpHO79CH1zsfMTWkJHbKzTiwjYV55vkTKprD9oqlo4lRQ1qF/LWAGEQH+wMnQ
	 CQaeT8fpaMm1z5kRojXGJWCtKibygIMTPg/0Ls2avrTH3aSeORx6oJIZ+PCIyPJ+l4Qoq
	 KxaW6TFxEkAPCS3wm0xAAlfQ+etfpK0hJnJUEvFkllRKRMcUFKF7eOvKVpAjPaFX2x0TQ
	 gOhIXclc/Rgj1v35TvI1beiWXI785il56EzOopmkMORkeTOmpbLus16jiWwXglw32KQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438879;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nX3HuHWRb7PVzM9vizEb0fr9g2go+v6mc31jrptrHiI=;
	b=PwjamXWyPdu+6cm0nxh3kXMGyuOJzEoxz/Dog/55B4A9WfrBMDpoKDcPnha5NGiTD3Qg
	 WSwsbLGAF6g0MfwlwuaIP2L8k0S0KDII6OS+lUNotP3Oxxe7pG8Lafbuob4vIHL2tPIe6
	 CO0OGyd7I1C86xLq3OofhhBdYAe9juwMFcFz+0n3foRc1jK5BBIAygn6Gnke7a/ZVqtL+
	 e3zQVfmK9nAAaStucSPvGryeQ1T3EpXZntKMwOcK1jZGdEId8GrCjMyXpLyaFG9QSDhgK
	 CyGrL8WYwMynJtvyy5e2KQox4NCIcul9q1+IMVztHTU66qSOTlOfWZ3bHnLn7T9VF0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iGknnVmp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58FA3606A326;
	Wed, 16 Dec 2026 16:34:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iGknnVmp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B4F81F01562;
	Wed, 16 Dec 2026 16:34:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438878;
	bh=nX3HuHWRb7PVzM9vizEb0fr9g2go+v6mc31jrptrHiI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iGknnVmp344pkzVRpDLJala99evuFgNPStId2wlOxh9CSgvd8o28R5TrfQxGYFxv1
	 m/X1fH+WJfzzwfoKjcp3QXTx96xT90wRcSul1vO6yc0aeYCNl3KZTLGqlsxRMgeupS
	 7cz6cxBITYa4MoGke3B8k9C/juPkrC9ao6XGvusI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Maxin B. John" <maxin.john@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 499/986] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
Date: Wed, 16 Dec 2026 15:45:58 +0100
Message-ID: <20261216145340.979186127@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Maxin B. John <maxin.john@gmail.com>

commit 78fe71a32ccefb0196fcb640fed41707fdaeb9ad upstream.

gpiochip_dup_line_label() returns ERR_PTR(-ENOMEM) when kstrdup() fails
to allocate memory for a line label.

In for_each_hwgpio_in_range(), the loop increment unconditionally passes
_label to kfree(). When an allocation fails, _label holds an error
pointer, resulting in a crash as the iterator advances. Because
for_each_hwgpio() and for_each_requested_gpio*() are both implemented on
top of this helper, callers of both macro families are affected.

This was reproduced by forcing the kstrdup() to fail with CONFIG_FAILSLAB
while a pinctrl driver using for_each_hwgpio() dumped its GPIO lines.

Commit dae739137441 ("gpiolib: don't report -ENOMEM for a requested line
without a label") fixed the case where unlabelled lines returned an error
pointer, but a genuine kstrdup() failure under memory pressure can still
return -ENOMEM.

Don't pass an error pointer to kfree() in the loop increment.

Fixes: 6fd9c9933475 ("gpiolib: use gpiochip_dup_line_label() in for_each helpers")
Cc: stable@vger.kernel.org # v6.8+
Signed-off-by: Maxin B. John <maxin.john@gmail.com>
Link: https://patch.msgid.link/20261206192201.389134-1-maxin.john@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/gpio/driver.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/linux/gpio/driver.h
+++ b/include/linux/gpio/driver.h
@@ -544,7 +544,7 @@ DEFINE_CLASS(_gpiochip_for_each_data,
 #define for_each_hwgpio_in_range(_chip, _i, _base, _size, _label)			\
 	for (CLASS(_gpiochip_for_each_data, _data)(&_label, &_i);			\
 	     _i < _size;								\
-	     _i++, kfree(_label), _label = NULL)					\
+	     _i++, kfree(IS_ERR(_label) ? NULL : _label), _label = NULL)		\
 		for_each_if(!IS_ERR(_label = gpiochip_dup_line_label(_chip, _base + _i)))
 
 /**


