Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386312;
	b=hDCdi4lyfFGEqIeEWzVu53dcG7kJj3rAAQmOOCTsQ0irxm2efj/CxW7UEkKJ7lX677BL
	 s5VX16/lP2T+mVEhMh8d1vSGPdLwQFTTRZ0T3a+2SaiPdItKXnqaeEhbpcqNyIFHauZsJ
	 PnUzrPWLlKEd6RorMWyqeP7algyQZiXQ8i2ct5B2zvRddEpjoZLWjn2QaYxGiZlcZJYFf
	 r9Q0+ceSNuTG8TxcxouWlStOa4YaaBBf0VnVbtWYkqvdYTAs6ck1v/+MSCE0bfaABVg6q
	 rA46UtOjfVn4lijgxnn8ljNq7h4bxDxSNzE+kLKvgREM+UugaOvYQuPomae0ehRwjrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386312;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=v/3mM/wmJuyC8Vb84lnEOhwE2Nkvl5ybuhPWEsEcCYo=;
	b=mcsrZtnrfceQRIAjtmxTgE2ECxfPg6cGnBfR9okKRaZoIu/DmWTByrAXyw5ADgnbkZMY
	 eQ7Op4iu4PvLaQDT1UUrf59vcErHR+96tiJ8vk11F0vSN/odikQUJ4dqNES85TDfpcuXF
	 t0KmK5crZmfRpoZlUOoCJ3kEW42l4vOzmGi3PifP+VbtoJVp3E79Wso7WhfEubHkyLIPd
	 Qo7SmADiI7Rf8XyMZ9TWioQyC62JeK8pPVhZugH1QV/UELvig80BRF4iRoblxbzxOng7u
	 duywP9Y7KSdD3F2iR+L9R2JGJ7A6ab6SFbvAG/L4hIQbQooWGIBEZOkYJMt8Nn2zbtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="ayXU/0wP";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B3EE606A322;
	Fri,  4 Dec 2026 12:11:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ayXU/0wP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E72771F000C2;
	Fri,  4 Dec 2026 12:11:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386312;
	bh=v/3mM/wmJuyC8Vb84lnEOhwE2Nkvl5ybuhPWEsEcCYo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ayXU/0wPEVQ7660MERbZnzijtmy/ObWHIa33ryGyTUvY5isaQ61TNn/QXq1QdtQRl
	 4Br8oJp0AZGBf2eMDU43XeJxdwujgUukbir7ToCDIkNyMaKA9AAV3Nm1w6xLW5NvS0
	 jyoR92MCgGNq99Adq8j3RbtOp9exDxg70kV4suFU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Eren=20=C3=87akar?= <hey@erencakar.com>,
	Hans de Goede <johannes.goede@oss.qualcomm.com>,
	Jiri Kosina <jkosina@suse.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0911/1167] HID: letsketch: skip string descriptors the firmware does not implement
Date: Fri,  4 Dec 2026 19:05:38 +0900
Message-ID: <20261204100725.929477988@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Eren Çakar <hey@erencakar.com>

[ Upstream commit f2f69bbddd34801cbf6af2e89235ca427f3811c5 ]

The Starcom GC-422 is a rebranded LetSketch WP9620C with the same USB
ID (6161:4d15), so it binds to this driver. Its firmware
("Vision_V201_180530") does not implement every string descriptor index
that the raw mode handshake reads. For those indices usb_string() keeps
returning an empty string or -EPIPE, letsketch_get_string() gives up
after its retries, and the probe fails:

  letsketch ...: probe with driver letsketch failed with error -5

The tablet then does not work at all.

The handshake only needs the reads to happen, not their contents. Once
the retries are used up, report an index that still reads as empty or
STALLs as missing with -ENOENT, and let the probe skip it. Other errors
still fail the probe as before, and the retries stay in place, so
firmware that only fails a read now and then behaves as it did.

With this change the GC-422 completes the handshake, switches to raw
mode and reports pen position, pressure and the five pad buttons.

The change and this message were written with the help of an AI coding
assistant (Claude Code); I reviewed them and tested the result on the
hardware.

Fixes: 33a5c2793451 ("HID: Add new Letsketch tablet driver")
Signed-off-by: Eren Çakar <hey@erencakar.com>
Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>
Signed-off-by: Jiri Kosina <jkosina@suse.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/hid/hid-letsketch.c | 21 +++++++++++++++++----
 1 file changed, 17 insertions(+), 4 deletions(-)

diff --git a/drivers/hid/hid-letsketch.c b/drivers/hid/hid-letsketch.c
index cf8f47134fb6e..53bb35b46cd41 100644
--- a/drivers/hid/hid-letsketch.c
+++ b/drivers/hid/hid-letsketch.c
@@ -212,6 +212,12 @@ static int letsketch_raw_event(struct hid_device *hdev,
  * string descriptors. But the firmware is buggy and does not like it if
  * we do this too fast. Even if we go slow sometimes the usb_string() call
  * fails. Ignore errors and retry it a couple of times if necessary.
+ *
+ * Some firmware revisions (e.g. "Vision_V201_180530", sold as the Starcom
+ * GC-422) do not implement every string descriptor index the handshake
+ * reads. For those indices usb_string() keeps returning an empty string or
+ * -EPIPE (STALL). Report such an index as missing with -ENOENT once the
+ * retries are used up, so that the caller can skip it.
  */
 static int letsketch_get_string(struct usb_device *udev, int index, char *buf, int size)
 {
@@ -224,9 +230,14 @@ static int letsketch_get_string(struct usb_device *udev, int index, char *buf, i
 			return 0;
 	}
 
+	if (ret == 0 || ret == -EPIPE) {
+		dev_dbg(&udev->dev, "String descriptor %d not implemented\n", index);
+		return -ENOENT;
+	}
+
 	dev_err(&udev->dev, "Max retries (%d) exceeded reading string descriptor %d\n",
 		LETSKETCH_GET_STRING_RETRIES, index);
-	return ret ? ret : -EIO;
+	return ret;
 }
 
 static int letsketch_probe(struct hid_device *hdev, const struct hid_device_id *id)
@@ -255,6 +266,8 @@ static int letsketch_probe(struct hid_device *hdev, const struct hid_device_id *
 	 */
 	for (i = LETSKETCH_INFO_STR_IDX_BEGIN; i <= LETSKETCH_INFO_STR_IDX_END; i++) {
 		ret = letsketch_get_string(udev, i, buf, sizeof(buf));
+		if (ret == -ENOENT)
+			continue;
 		if (ret)
 			return ret;
 
@@ -263,16 +276,16 @@ static int letsketch_probe(struct hid_device *hdev, const struct hid_device_id *
 
 	for (i = 1; i <= 250; i++) {
 		ret = letsketch_get_string(udev, i, buf, sizeof(buf));
-		if (ret)
+		if (ret && ret != -ENOENT)
 			return ret;
 	}
 
 	ret = letsketch_get_string(udev, 0x64, buf, sizeof(buf));
-	if (ret)
+	if (ret && ret != -ENOENT)
 		return ret;
 
 	ret = letsketch_get_string(udev, LETSKETCH_INFO_STR_IDX_BEGIN, buf, sizeof(buf));
-	if (ret)
+	if (ret && ret != -ENOENT)
 		return ret;
 
 	/*
-- 
2.53.0



