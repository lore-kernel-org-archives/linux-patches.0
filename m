Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438873;
	b=z9f+URCH6QoC3zSuzRLY1J65AGunRNAUiyJ3P5oLPQOxLaDFUXjlS1cSteLMyYafIDxU
	 v0OtobxKSWDgF5SfqpuDQMdoYh/wzNLLW3TyudDPiOUwzN46dAxwSpCnO8RuDLHYlxOy0
	 4TZb/ZetFVpxKyhZJW74EhO763jluZirWj0WJpNbAL0NiUcijVYlKEBjCJif9LkEIJpdv
	 WDFpp96EjkYmNPviq7ik2vVr/qAjsEKkVjPAJc+CMw2NEMwQ3jjJIXhKLyX+uTGhRV1+F
	 Mk3uskrWv2O+R4ICgKK9MnCq8Fvo7kWXLx9FH1qQSNxzEF+2q/kzA9pwp2q/uvIQaRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438873;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3DVMtlFHgOjsYo4Sucf0X3J6ITumvluddeYgKDlmDBI=;
	b=fIpHL1tkznVRPkVWjkLycl7VGRQ8BCgbmv7cgB0PKorU3m7xMxsw5tWKbRyYSrU+OD/J
	 jR9bu4N76CXoCtRfS98KSqDbaryx/k4ptbLP/xAaKu9Tq8HzhcqfunFyLTzRtru2SMghb
	 WC1ISRWr6uautvpjzkTrfLCnxq0QE3T8Gvpf7Fu5mX6iMWGRhYJk8cLwtigLkVuPlD7gH
	 ZX0KRsyORzxsrYSicKde5ONCTSnKXhQsnbcPSXs6u8lhQ/BrXFGjyOHwqe05Juoc165ot
	 uuYXe6g19Z498dYwkNsj0qwSz9oSKD3jFRpRhi/gFd6BaaLT1n8iplhZdh78CH1afLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z6vtNHpX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D24D606A31D;
	Wed, 16 Dec 2026 16:34:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=z6vtNHpX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCF771F00936;
	Wed, 16 Dec 2026 16:34:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438873;
	bh=3DVMtlFHgOjsYo4Sucf0X3J6ITumvluddeYgKDlmDBI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=z6vtNHpX37xKcEkdXx1VDQ9YVzwm3eUe2pwVZhM5Mt/3hPVphSwJRHK7rtMuSbLP6
	 AdjlgVHDiQ0+CAPFUPsrxr+zmNvIyrQPpOx5N7/3Czk0x85GNAqx6Q82AO1ncjMP1G
	 JhCqYL1odTPKxWqLq00KsyI5MVCg3heFhQUx+vO4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 497/986] gpio: virtuser: fix one-byte overflow in lookup entry key show
Date: Wed, 16 Dec 2026 15:45:56 +0100
Message-ID: <20261216145340.934300024@linuxfoundation.org>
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
@@ -1120,7 +1120,7 @@ gpio_virtuser_lookup_entry_config_key_sh
 
 	guard(mutex)(&dev->lock);
 
-	return sprintf(page, "%s\n", entry->key ?: "");
+	return sysfs_emit(page, "%s\n", entry->key ?: "");
 }
 
 static ssize_t


