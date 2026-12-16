Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433794;
	b=hzHdiM1fV2wqtaIxUhSdV01KZjv3SDueOKpX8UQaPyr0qyVvwyCZu5FzbeAeXUYVPn6n
	 OFphZkq0oodQ+4uCLveL2zgofEQEFbxp5fxbDop7rqEefM3in/gMvvou8h9ulsgDolg+L
	 r++doJywgCz3ZYADvKKA/yhO6/5yVvMCrTGN/knC06PY44Ke+o+gG3qiDm8rQN83MJLfZ
	 L9R5uBmjsTRRNm3hrBwEuY0nqAp1oEGl+cgZcH3bmDfTpo2Z/oUIWo+KTM69WrtHej5Qj
	 7dlpxIv8006P/vDzrAMFZclO131L6Y0XOe1XUmtdTE5UVlQ/0FSnlNVDezURVNwuBhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433794;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+AIvjfY/RSPw9wC1Vo3HWR/N7xwnwMXliiEuBZK5EBo=;
	b=UTInObpFgFs4DAbJIh5tK1zCO9Nqybha0ayivGVgze93p0SL68bU+LSD6uBUjVqKO0XM
	 wLOLtelwi0GOQFZq8s6mXVh4xdBePRJRMRrr4/2x1485megQFXRbxd5Yj2LIfB+0vEtx1
	 lJywl0EU9QfRYDG3wQngFt1H1SWK0IYi/BUJ87p4BLbpKg2e7bteMYyS71HI3CJPFrJgE
	 5jfp2SfJPRbRWvEm75AwGenyN0d+v+q9ykHt7gVBAEL7VBJqH6gcEdrV0ElsPotAoTMtD
	 91sv8sduFrY+q1U+dLI1CxJkllQRerZ9oaCUwrr2WH9QT91ltKAUXNAy5CKeFo7kUJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YA9PpJrm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015E1606A31D;
	Wed, 16 Dec 2026 15:09:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=YA9PpJrm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 49F141F00936;
	Wed, 16 Dec 2026 15:09:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433793;
	bh=+AIvjfY/RSPw9wC1Vo3HWR/N7xwnwMXliiEuBZK5EBo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YA9PpJrmCU8mn6Xe/E6HTdkL7c80rkQBKHLKJN9NlYXpQ0AN9vtZRp3LKXMzQRSBy
	 Fxxi0q6SrpU+6AMDEc4VaR2CFbXXTtTZDdYP5K5gHOKCAuL60MbRf0xZ5SyXSOeHXP
	 Bvkj2/SZJy0DpocOtX7i+ldkn60BMOEwUi2en1mI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sinan Turunc <enscrpt@pm.me>,
	Takashi Iwai <tiwai@suse.de>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0283/1124] ALSA: usx2y: Count completions apart from the URB array length
Date: Wed, 16 Dec 2026 15:40:24 +0100
Message-ID: <20261216145349.538936422@linuxfoundation.org>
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

From: Sinan Turunc <enscrpt@pm.me>

[ Upstream commit bd691dfae024059d79eae38230c883e52ce9842f ]

usx2y_rate_set() allocates a snd_usx2y_urb_seq with len set to the
number of URBs, and i_usx2y_04int() decrements len once per completed
URB to know when all of them are done. Since len is also the
__counted_by() bound of the urb[] array, every access to the array after
the first completion is out of range for UBSAN, and the cleanup loop in
usx2y_rate_set() trips it on every prepare:

  UBSAN: array-index-out-of-bounds in sound/usb/usx2y/usbusx2yaudio.c:694:18
  index 0 is out of range for type 'urb *[*]'

Count the completions in a separate field and leave len as the array
length.

Tested on 7.3-rc7 with CONFIG_UBSAN_BOUNDS and an emulated US-122 over
USB/IP: before, the report appears on every prepare; after, a 30 s
capture stream prepares and runs without it and the rate sequence still
completes.

Fixes: f5cc9cdfc96f ("ALSA: usx2y: Annotate struct snd_usx2y_urb_seq with __counted_by")
Signed-off-by: Sinan Turunc <enscrpt@pm.me>
Link: https://patch.msgid.link/20261115121602.151-1-enscrpt@pm.me
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 sound/usb/usx2y/usbusx2y.h      | 1 +
 sound/usb/usx2y/usbusx2yaudio.c | 7 ++++---
 2 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/sound/usb/usx2y/usbusx2y.h b/sound/usb/usx2y/usbusx2y.h
index 7b6deed17d4b1..17edafdcc8905 100644
--- a/sound/usb/usx2y/usbusx2y.h
+++ b/sound/usb/usx2y/usbusx2y.h
@@ -46,6 +46,7 @@ struct snd_usx2y_async_seq {
 struct snd_usx2y_urb_seq {
 	int	submitted;
 	int	len;
+	int	pending;	/* completions still to come */
 	struct urb	*urb[] __counted_by(len);
 };
 
diff --git a/sound/usb/usx2y/usbusx2yaudio.c b/sound/usb/usx2y/usbusx2yaudio.c
index 798c9bb5386a2..31e2313cb5026 100644
--- a/sound/usb/usx2y/usbusx2yaudio.c
+++ b/sound/usb/usx2y/usbusx2yaudio.c
@@ -672,7 +672,7 @@ static void i_usx2y_04int(struct urb *urb)
 	if (urb->status)
 		dev_err(&urb->dev->dev, "%s() urb->status=%i\n",
 			__func__, urb->status);
-	if (!--usx2y->us04->len)
+	if (!--usx2y->us04->pending)
 		wake_up(&usx2y->in04_wait_queue);
 }
 
@@ -691,6 +691,7 @@ static int usx2y_rate_set(struct usx2ydev *usx2y, int rate)
 			goto cleanup;
 		}
 		us->len = NOOF_SETRATE_URBS;
+		us->pending = NOOF_SETRATE_URBS;
 		usbdata = kmalloc_objs(int, NOOF_SETRATE_URBS);
 		if (!usbdata) {
 			err = -ENOMEM;
@@ -712,9 +713,9 @@ static int usx2y_rate_set(struct usx2ydev *usx2y, int rate)
 			goto cleanup;
 		us->submitted =	0;
 		usx2y->us04 =	us;
-		wait_event_timeout(usx2y->in04_wait_queue, !us->len, HZ);
+		wait_event_timeout(usx2y->in04_wait_queue, !us->pending, HZ);
 		usx2y->us04 =	NULL;
-		if (us->len)
+		if (us->pending)
 			err = -ENODEV;
 	cleanup:
 		if (us) {
-- 
2.53.0



