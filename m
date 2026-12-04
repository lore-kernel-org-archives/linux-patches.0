Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382357;
	b=JyBWuYpdrbPstf/qTsitGGEjYRnaAO6g0UrLfQhqur1XCpurVuH9FJ0df42VNNFYU6ZY
	 RLV6EuDQ+YVjvXre59C6PDud5VScgosoC1FwCjbd/WKWTGBu3s/rpXMAvmoIE4/N/i+nD
	 0XliEuF8Jmb+7bQb3zFWUKxmRkIBZpZq3OHLN1wvpzHyPu8ku9BASTpzo6CxjiDhni26U
	 9jqcWVgZXTDKBEk+aTNr0NhmDyhherheqJ+rYdlmjSvLLhEbkLb4aoK2NAUJCc5bYycJd
	 VLAhua6e/6V9TyKp/OlumX5sfXvKHIpI0H1deUIXJF8goxfzFjablaYjl4mxAGjpEEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382357;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5NTbHtLPZkjvguaqIg8E1kPTKKg8DwBCu49p7JmSzYc=;
	b=B/PO43lMdgi6CneoaOTYzhe25cXoSFZPjSpngAw+qw1AUp39MzloyvrEbFF8ScTnF+by
	 1n7m8W1IbpguxYh260ObtvaZLsfi9aSrt3MjDE2SaEtzBwK3bRsugWt6OLBkgkSEe71j7
	 PEENgVPPkuimcrIcgTUEMO0511isBDY9wTrRC4T3eCdQ8s6uCnaRap9khQjoZHyUHBGIp
	 3P8JqFDMCIm5foopSlb3y0RFsZAzL6M0ulVBekAE173xcSqdRTKpzOx2Qkgnl/I8j8kiy
	 XCgwyWMwWiAmCFi4D1RrJPsYCKRwhdOTEJwv4ALtHfTKSshDrYvJ70v9qyJYhjaofvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k6VuJyhX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4026606A322;
	Fri,  4 Dec 2026 11:05:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k6VuJyhX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11ED81F000C2;
	Fri,  4 Dec 2026 11:05:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382356;
	bh=5NTbHtLPZkjvguaqIg8E1kPTKKg8DwBCu49p7JmSzYc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k6VuJyhXDz9qlVfo1la8KYApyFFtZc9cOwzydfB4T62ORvv7/MZYQiXcL10qKg0t7
	 SXe6G1ta9e8qPC55TKexJ0YsNNYea3YQVkhyRtajm2nz3iRQdShJ61ez6lrgA+8XQ0
	 nV5Rv59/AHl8WKfEQfs5JTz8GWKNEXIFsJw93B04=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Steffen A. Mork" <linux-dev@morknet.de>,
	Helge Deller <deller@gmx.de>
Subject: [PATCH 6.18 419/703] fbdev: fm2fb: Fix iomem access
Date: Fri,  4 Dec 2026 19:05:18 +0900
Message-ID: <20261204100638.975462853@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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
@@ -257,7 +257,7 @@ static int fm2fb_probe(struct zorro_dev
 	strcpy(fb_fix.id, is_fm ? "FrameMaster II" : "Rainbow II");
 
 	/* make EBU color bars on display */
-	ptr = (unsigned long *)fb_fix.smem_start;
+	ptr = (unsigned long *)info->screen_base;
 	for (y = 0; y < 576; y++) {
 		for (x = 0; x < 96; x++) *ptr++ = 0xffffff;/* white */
 		for (x = 0; x < 96; x++) *ptr++ = 0xffff00;/* yellow */


