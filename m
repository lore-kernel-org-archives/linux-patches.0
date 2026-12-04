Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389270;
	b=FSfW6jnvBHqSX5JHIp6O9F1uCTT3rTGl3PIxw1tPf+cG1HxZWgGzMcJewH24tqPIasUV
	 7QVNC76lbJ+0rSNsg28vO/5a+APKQWX96lacIaAuZ3RTASo2N7nty9I6bWBa300VTl1bF
	 d9BSvH4wbXagZb4Ooc0S0sqJq3IeD/b1MNHZsz3VCHeVoJjsQ9DTKhD+WvWR3KA8CQ5YM
	 tZAaIxS/NnyZ0aCXv+tFvG9oVhnwqaMwUx6ZbMAhPvgOJTWt/uM2GR1Z/St/p4jHDV+6f
	 W+7cDDtPofpHYr0jjBTD9qb7CaTxivRMseRmPxLlPgD5soDenP8xNVOFcbr+M/T1wfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389270;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=78td5rz0KcxzB3mOqUk4qaaISvdj/B77dYeOJUB0Iq4=;
	b=C9SxwBaizwJ2vYUj/RrHvCviqmHkGvr0M1V5y246AdnAD3sKtMyK8wIuxGW6VujElO4T
	 TYm/fT+y15Yw9TKh2Ef5ioF7PUprr3ChymMr7oqQb7jeF1WBvnckw6pwvJ5VlAWXrhHCL
	 09xRci7ML6xmvAoVhQDpCfdjMIyzh7Xt5jrRjAKeuJy4rMU3GsAjkgG4d0xA9j1G1jAAH
	 NXA0j6iOSdqdFG+mlIN1hSQKhvw08TQe5sB0kRGFHzN4kMQrJflvM7sh7w44vM7TXKx9+
	 JSiWI8RM7NBWtXojg8I/d34c8ydrTWelxi0YJKNSVoq6wVLY2ZO43okF39s89kb+N9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aPlr05uc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890AE606A333;
	Fri,  4 Dec 2026 13:01:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aPlr05uc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6E09D1F000C2;
	Fri,  4 Dec 2026 13:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389270;
	bh=78td5rz0KcxzB3mOqUk4qaaISvdj/B77dYeOJUB0Iq4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aPlr05ucAJjjG5bRZu5FVjPEltzAlJTXZROPV4ybE2HgEDIJG3WOcfOccv6VGKQDI
	 WIjwfSc85Qn9wWNbz9Zohh1KAzAjN7zQCpuJEXIYrEuSr9qkprwQvBFWX4OKmE3lwm
	 7XMlApq12ZHCPj0zFtYHtmNSM9s7J1mWcgdif3lo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Steffen A. Mork" <linux-dev@morknet.de>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.1 0927/1059] fbdev: fm2fb: Fix iomem access
Date: Fri,  4 Dec 2026 19:07:38 +0900
Message-ID: <20261204100708.035188552@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Steffen A. Mork <linux-dev@morknet.de>

commit 7d4a8a804cd1a3bcaa1a9a38e87517ead3130ca1 upstream.

This driver has not been tested for at least twenty years. In the meantime,
the frame buffer API has been updated. This patch addresses this issue and
makes the driver functional again.

Signed-off-by: Steffen A. Mork <linux-dev@morknet.de>
Cc: stable@vger.kernel.org
Signed-off-by: Helge Deller <deller@gmx.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/video/fbdev/fm2fb.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/video/fbdev/fm2fb.c
+++ b/drivers/video/fbdev/fm2fb.c
@@ -259,7 +259,7 @@ static int fm2fb_probe(struct zorro_dev
 	strcpy(fb_fix.id, is_fm ? "FrameMaster II" : "Rainbow II");
 
 	/* make EBU color bars on display */
-	ptr = (unsigned long *)fb_fix.smem_start;
+	ptr = (unsigned long *)info->screen_base;
 	for (y = 0; y < 576; y++) {
 		for (x = 0; x < 96; x++) *ptr++ = 0xffffff;/* white */
 		for (x = 0; x < 96; x++) *ptr++ = 0xffff00;/* yellow */


