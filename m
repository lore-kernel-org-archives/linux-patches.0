Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435126;
	b=yfwK37FYI+Gp8UVCf6bQx5t7IBlGnPmiypq39XgNlL8E2xYt3R5qgQhirbVl3N5KdXHN
	 2bAfJkUTybwCLwPb1fZQzt/P8FTXgq0P8ngnAH4cK+gtTV7MmyyOSnnf/v7VpkuWFLkI9
	 tU7xspnqGg82asgHz9j1JPioC7ynSqiQF7JDFy5dCVKevHhdydOYh6WYAdjwJwji2RESS
	 SDXxYI8vJOWNB5sq6FO1ADAej++WKwTF6djBOEVeFykQLnHqi4MZEpJ19YAQ8flZITbrB
	 DICmloi81ZG5dMeg8PKF3r4oaBC808I5KFCc9yl30LO4p/W+2FGnHBu/ldXLkYZF3Fw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YA9g7p5FfEdSafO9VJy5odKgos/w7/Qx0S8SeCno09o=;
	b=mSze3rsXxLrW1Jf8C8F9ybde5VX5bpeg0sH4zjLbzbY3DLCaXuDUzbWGrUFu0jYYWaG9
	 +tf1K3X7cECMk5qnWaiMQSW/2i2vTqtR9q2JUCrzbx9Voz6E1SjbkZOo/hKPpnnNG61Nl
	 4AFSBnS+w+oT/807QM3wZfxMAGrt1cKeeMMMSkdXQnDa7UqckHs59IqT7vzDkWxpX6dGx
	 SjM/pf3nFNQKX6TOqsFs6mszbUQCn/8+7zHoD/FR0dp2w5UJQMXzg5Gv0p+3MA5JZkMEe
	 yXT4IT7lhYq03E8lo2QK89Kk9nq1Yy3stueMUgqKJD4gOfa4/F6ZU+ij6VN0RxTaVMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gQdEoLQ+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63A7C606A321;
	Wed, 16 Dec 2026 15:32:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gQdEoLQ+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B853E1F00936;
	Wed, 16 Dec 2026 15:32:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435126;
	bh=YA9g7p5FfEdSafO9VJy5odKgos/w7/Qx0S8SeCno09o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gQdEoLQ+iti+B8tTtrK8wXEd86K7XgndcUodOLrvU5e/WQfeoNI5AZDvfPmlt3SF9
	 YgU/Hmn+mLVf9rcTmDR32iv3KA0wPcld+obW9PyqJwchc7BlQOfB7q1TGqYGXig1p4
	 sfjH1ii/9Gq/zP8R5otjPqEtyHuZazaiODz4dUnI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 0590/1124] gpio: virtuser: fix one-byte overflow in lookup entry key show
Date: Wed, 16 Dec 2026 15:45:31 +0100
Message-ID: <20261216145357.375360492@linuxfoundation.org>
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

From: Lin Tzu Yang <rongh7426@gmail.com>

commit 51bd7c3f245efbc473af8a631d73fe0e2f01ed8a upstream.

The key attribute of a lookup entry is a configfs simple attribute, so
its store callback accepts up to 4095 bytes and keeps them in
entry->key. The show callback then prints it with

	sprintf(page, "%s\n", entry->key ?: "");

With a 4095-byte key this writes 4095 characters, the newline and the
terminating NUL, 4097 bytes in total, into the 4096-byte page buffer.
KASAN reports it as a slab-out-of-bounds write in vsnprintf() when the
attribute is read back.

Use sysfs_emit(), which is bounded by PAGE_SIZE. A key of that length
is truncated in the output instead of overflowing the buffer.

Tested in an arm64 QEMU/KVM guest with KASAN: before this change,
writing a 4095-byte key and reading it back triggers the KASAN report;
with it, the read returns 4095 bytes and there is no report. Normal
keys and the other entry attributes read back unchanged.

Fixes: 91581c4b3f29 ("gpio: virtuser: new virtual testing driver for the GPIO API")
Cc: stable@vger.kernel.org
Signed-off-by: Lin Tzu Yang <rongh7426@gmail.com>
Reviewed-by: Linus Walleij <linusw@kernel.org>
Link: https://patch.msgid.link/20261201024151.872725-1-rongh7426@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-virtuser.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpio/gpio-virtuser.c
+++ b/drivers/gpio/gpio-virtuser.c
@@ -1115,7 +1115,7 @@ gpio_virtuser_lookup_entry_config_key_sh
 
 	guard(mutex)(&dev->lock);
 
-	return sprintf(page, "%s\n", entry->key ?: "");
+	return sysfs_emit(page, "%s\n", entry->key ?: "");
 }
 
 static ssize_t


