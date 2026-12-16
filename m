Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441482;
	b=JlaLWIZkEUGRisSn7uQFUXUv08o8VwDGF4P3UFhHetgS3prQXV5VVzj4YEkLCRSLeLPP
	 DQntzBweZqVyQg929LK5YV49ANbO0Fv2isGMpHS1bG6UAG/PmzWtf7+bwh7jPi8ERWngH
	 rcT7vMepUo4M/5n/K0t2Yc+I6p4SyS5J/ErZc8DSj4daiDJroR3ajoRazx8tS38lvjqs2
	 LX/9vBvn/uml1ZJ3LL6bzDdZF/85GVvnYjFQUFdYyDHiF8ezJ+lJRIuzygEH1kd2X7ATA
	 0NA9YLl2NOaDpequaVtWfb77PB/gGQuYTXJVacuH00hjRXuUTs8X+Hf6EKbBqMOx/Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441482;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zseG+wof9ASl3FrtJtPSBfD72ijekXWpcfRmdKCzf6Y=;
	b=V4fLDSjnBqNNQxPVnTYTgDlOPXs+52jD88BNqUq2NSxic1TjTh5hIc4fGbrH3/vV0r45
	 RNkyyq0xB8Z8svSk0tVhMM8eemyzpKABN4M3lZ7PM6ErVjN0dyiBE72wn8NInskAl8Vpx
	 Xy8cxepisRVU9ko6d54IFiZRBIatqF7gHIN5CmijGJGzTHns1hv6WV62L96kxwlioP6ep
	 RnIGxNnG4PnXpNTi1Y0a32ncRjPyzFJ53C+RmKP6605oHNnHLPRzAAOHO5O4jgzNc6M0s
	 EiwbdXHFDzNAyAbh8/FBHvvY+3v4odEWpoF9dLay4ZbMePl0R2v0NLyq+SOydkMcRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2fz8ODEc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2CBF606A31D;
	Wed, 16 Dec 2026 17:18:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2fz8ODEc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4C80A1F00936;
	Wed, 16 Dec 2026 17:18:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441482;
	bh=zseG+wof9ASl3FrtJtPSBfD72ijekXWpcfRmdKCzf6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2fz8ODEcA4XNlxlHZguV9tBKt6dVBRRxoLqE6p9lE3HR0CMfHdKUVFZl29P7vFY1t
	 hyrUUFuTWRgO3cPZ8/icRxIpGEo1K+TZzxrv8dcbHHWOmx22c8DGaIMDmhtaRjzI7t
	 HWq2H3tRhqvwOXjK8pbm1df/YA/31N1TZYe+Rxgg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lin Tzu Yang <rongh7426@gmail.com>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.12 441/747] gpio: virtuser: fix one-byte overflow in lookup entry key show
Date: Wed, 16 Dec 2026 15:48:31 +0100
Message-ID: <20261216145318.008138322@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1153,7 +1153,7 @@ gpio_virtuser_lookup_entry_config_key_sh
 
 	guard(mutex)(&dev->lock);
 
-	return sprintf(page, "%s\n", entry->key ?: "");
+	return sysfs_emit(page, "%s\n", entry->key ?: "");
 }
 
 static ssize_t


