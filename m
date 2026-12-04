Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386611;
	b=4XxYc6ugIn4gzA3yoXGwiIJs5SDlwsfmyMVJ/scUq9+Kw4znWvYjMTC3XmAm9pDDBS14
	 u56441H+cij/na1OOlSJ4UqmZx9bVhKC4CVVEJW+odB4SCVWxP5+64IlvREO6iiKbsBxS
	 kl2uYNF5iBHsQPjJeTuqQsZv3/XPPl1Zs5fgauYo+pxSVA/vzGdBriQ7hm9qTySIwKtOa
	 h/qDWW/dn3ovLqxKjx952EV33PmBRDpUqo1w6M1LcRtS0c74wEpsRSQ+lLYjs6SricXXj
	 BFX27QQGNh0C5iqqYKowkjwd0cAmAgg0aZYjwvJEwQe+tsLG6pg/zv7L7we0p+cHbaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386611;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9Xi1DQD1ND+roYNBAqluQk6y+ddZ6mZ4JX8Ux6ocyFU=;
	b=suNA8YvUQ1PHGZT53Y+2H3S66ZbauLOEh+5fUbDBcwIsp4+tz+tu1bs88fgX0LF2udNa
	 cbOvQpdK3Nfn1vcqLS0+CnUsE9TMBj+efkJ5eslIrMMrRYIuHJBfPAplEjL9HFQrm+ff/
	 PaumH9ds+b/y/jiGKY+gSUHWLjmvoPGVA5BiuieadHsxOr7bAunoROnjyGZN3FATRUexr
	 ZuW/5evkymrF80L9tw3LmhY/3eenrEqxf4CCEGrRpZUeHLW/ZtqQpKDTGl1aek3/XEK29
	 DXGKsSA/6Dz/mQCQHnujVWS9Ap6O+NsrHQoInFihZAwD9N0UlkOV1oud+ixIif8zfyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="a/xmvqob";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D710606A330;
	Fri,  4 Dec 2026 12:16:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=a/xmvqob
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD3A51F000C2;
	Fri,  4 Dec 2026 12:16:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386611;
	bh=9Xi1DQD1ND+roYNBAqluQk6y+ddZ6mZ4JX8Ux6ocyFU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a/xmvqobtEb3fQLpSw+1OGViKQ+Y8/WhxHGqXFqcmawOH1sJFqpyr9Tkf8Uuqcu15
	 Hi71KXjLp7jOyWB7aqd15GLRJxVTc/oNvlNvMlB9PLbvZ+h0psNePfeeFbSwepwRgN
	 ibNnYHPD5b+mgO2xw/C5AC/BgGkA7wTTtN8qJpcA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lianjie Wang <lian@is.s.u-tokyo.ac.jp>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.6 1038/1167] gpio: virtio: bound the line names block by its configured size
Date: Fri,  4 Dec 2026 19:07:45 +0900
Message-ID: <20261204100729.239050370@linuxfoundation.org>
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

From: Lianjie Wang <lian@is.s.u-tokyo.ac.jp>

commit 74aee8e06277df39ec10ed043bae0ed5b7a83864 upstream.

virtio_gpio_get_names() walks the line names that the device returns in
a block of gpio_names_size bytes, which the driver ends with a NUL, and
checks each name only after stepping past it. If the block holds fewer
than ngpio names, the walk reaches the end of the block after the last
name, and the next iteration starts strlen() at the byte after the
allocation. With a block that holds one name for four lines, KASAN
reports:

  BUG: KASAN: slab-out-of-bounds in strlen+0x57/0x70
  Read of size 1 at addr ffff8880026687c0 by task swapper/0/1
  Call Trace:
   strlen+0x57/0x70
   virtio_gpio_probe+0xcb4/0xfc0
   virtio_dev_probe+0xa7a/0xc50
  Allocated by task 1:
   devm_kmalloc+0x6e/0x280
   virtio_gpio_probe+0xc06/0xfc0
  The buggy address is located 0 bytes to the right of
   allocated 64-byte region [ffff888002668780, ffff8880026687c0)

Check that a name starts inside the block before reading it.

Fixes: 3a29355a22c0 ("gpio: Add virtio-gpio driver")
Cc: stable@vger.kernel.org
Signed-off-by: Lianjie Wang <lian@is.s.u-tokyo.ac.jp>
Acked-by: Viresh Kumar <viresh.kumar@linaro.org>
Link: https://patch.msgid.link/20261104195632.1702765-1-lian@is.s.u-tokyo.ac.jp
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpio-virtio.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/gpio/gpio-virtio.c
+++ b/drivers/gpio/gpio-virtio.c
@@ -525,13 +525,13 @@ static const char **virtio_gpio_get_name
 	gpio_names[gpio_names_size - 1] = '\0';
 
 	for (i = 0, str = gpio_names; i < ngpio; i++) {
-		names[i] = str;
-		str += strlen(str) + 1; /* zero-length strings are allowed */
-
-		if (str > gpio_names + gpio_names_size) {
+		if (str >= gpio_names + gpio_names_size) {
 			dev_err(dev, "gpio_names block is too short (%d)\n", i);
 			return NULL;
 		}
+
+		names[i] = str;
+		str += strlen(str) + 1; /* zero-length strings are allowed */
 	}
 
 	return names;


