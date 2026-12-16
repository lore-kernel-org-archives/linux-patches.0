Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435134;
	b=hG5tS4kH8vWifwUiPcn2I6yxtD41vVUqW8ot7QcEEdPPMboSkO2721zHI4FrctSGt3t2
	 TAqvSHxv3xBfut7vLUiUYrCVqw5vppi6rB3CrlVPT+YAujL1qBCVLDbvHIrYSFlmDoC46
	 tmG1NzWgalKghWnn7lqSpt5E39kMgkZ3EY92/lsvZYjg8wt4U8PsRJQn8AF3ydlWWEdzc
	 6xmXg47Zqr9Xe5IP/CTegMNPNUECXYQs/1u1+Dbuh3BMmcQzRmgmLags1LMOl2y4srEAB
	 oegn0JmThQjEUwtZknqVxXPhxE7zXmoUB7WH6IljP8h5RsVmIxt1PALYt9+p76gMwmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435134;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=A6pCAFDXDETamQ9m14l/BoiqRtxK4j7FNf3wo33kSxs=;
	b=bCLn7nBdH/aXeMpTLxeoCfg312MCBfijeFHbBzqoasnDTA1oIe6AD2JF0EROiQPTrZ1p
	 +UXDrPQSCpTCiu/IgO9DrmQevJCX48DVkh7rMQlFCXhCglIjvzX4wxsueiAPtk9BGKjNo
	 Qxz2oqQTTdVNpthIFipHoRLA5lnVyEdP3wH40juthb312JUGOqbppvtMAko3TAJZTWOus
	 POXa7/MmCCMsFQMFaYo9yNqp6e4WTEe9LoioFubvfcJHilqtWqUhH5hHb0A7BdZNCJf8i
	 HrtDAn9fjMTX+iIv2TRxlFS4tsxXEywv1X9IBWi1qL9q5f2W+0iL+q/e7krnxuyhVDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ykjX0Ugt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC637606A31D;
	Wed, 16 Dec 2026 15:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ykjX0Ugt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 355151F0156B;
	Wed, 16 Dec 2026 15:32:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435134;
	bh=A6pCAFDXDETamQ9m14l/BoiqRtxK4j7FNf3wo33kSxs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ykjX0Ugtsoszmd+EGp9iZj0ciilsZPjY6EBzLhyIj47IbkGliuarY9k1i8IVuMyS1
	 SrxgOT2fb0yQLhWZ0w9Gck8paHJokE8yXyQpTCC7O8dwJnwOmIf5gTsxuqWmmEFn/k
	 4pkSpDpsAMr/8gZla/5ltW5gwsKQak9SKHeZ1v4w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Maxin B. John" <maxin.john@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0592/1124] gpiolib: fix kfree() of an error pointer in for_each_hwgpio_in_range()
Date: Wed, 16 Dec 2026 15:45:33 +0100
Message-ID: <20261216145357.431603158@linuxfoundation.org>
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
@@ -549,7 +549,7 @@ DEFINE_CLASS(_gpiochip_for_each_data,
 #define for_each_hwgpio_in_range(_chip, _i, _base, _size, _label)			\
 	for (CLASS(_gpiochip_for_each_data, _data)(&_label, &_i);			\
 	     _i < _size;								\
-	     _i++, kfree(_label), _label = NULL)					\
+	     _i++, kfree(IS_ERR(_label) ? NULL : _label), _label = NULL)		\
 		for_each_if(!IS_ERR(_label = gpiochip_dup_line_label(_chip, _base + _i)))
 
 /**


