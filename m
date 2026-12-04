Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380943;
	b=x2lOV21TyRbdgdW8Wcl1hwJIE5d6pXINcsHo4QXvsIeY0QuLc3xYQYthZnNuF2v5nPGR
	 /GMPtMg7nralpWaadDnqJEDDxzrTNRxA2TQCPFs2CO9NrihW/Owks/8XNinMqKUwWQ2nP
	 +IeHkZkm63w+PNMkPsym8BhK42R6dOG+G4S2sT8OtKq6u7RpsImi9jsE1WHQqHAhMn+l/
	 FGvvDpXWSKuPSruenxNmpXp11MB75MO0YQyaxjLhmGlESbHiJCyenRtejo0GdrpyQLoen
	 HcM5J2dfS9LAJbUSVEw2NgtVHMp3oWj5SxMkDtfT1DF2ceWo0bjG/h9bXyq4rCGd5VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380943;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SoKr41ScCG8V/eJT0PvIqVOGaOTrxZ+nB4lsOhFy1C8=;
	b=wO999Lc7mNCh0dHSdXzSbbHL5e4nDsHa0nMWnlUKCT8IQOMKZCgAu7s5zj2ND3xf4uRk
	 jelquIOKzPFXOX7JHXBGcXP758phG4vMVZV3EjjdiusTkLrMzUPhxZlB45ODHDUw13fRU
	 sReGbBrk9cfsemaHcxUcEUXHOisZqTW1aDFIIV2ey1nRvID5Glpixepue85YjpqdiMhq8
	 hkEMZPDKZHelZVT+4rKNafTMsGzaJ4pLWUbXwpuTg6NM9JWwZYrJQTSZAjbe9R7TVPaeR
	 HGllTXqUuwH+Pu1Q0oUXHOTHAj+jZSJpIyH/6nrGp627/VvAPUxHYJgNqsYj8NhgM9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SzmX08VG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61A2D606A680;
	Fri,  4 Dec 2026 10:42:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SzmX08VG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA78D1F00933;
	Fri,  4 Dec 2026 10:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380943;
	bh=SoKr41ScCG8V/eJT0PvIqVOGaOTrxZ+nB4lsOhFy1C8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SzmX08VGhMxAlD06BGEw/szmc1LzqI1jD/V+uLIdauoI5p8/4FeUieX7+VlFGGC2W
	 86uT7zG4F8fQUWtpnBPqXUndilpimUFfLFatXFatl1GnkNOj0DldYLeTeLgYLxKzo/
	 no3JryNUIiuT0FRmf60s38qWgEIAizjs+TEThpzY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Lianjie Wang <lian@is.s.u-tokyo.ac.jp>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 7.3 484/742] gpio: virtio: bound the line names block by its configured size
Date: Fri,  4 Dec 2026 19:05:48 +0900
Message-ID: <20261204100647.997486646@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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
@@ -520,13 +520,13 @@ static const char **virtio_gpio_get_name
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


