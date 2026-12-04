Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382343;
	b=w/H2wvAa57IaNJ8YFFLFZX4bbkYQO3x05Ca6SuLJiGbGDSIwI0P4X9ybogQWA+A08plw
	 jENrSCfBTdej0EA82FtoGfR2pJZnnpl/XwAdn143Wkq9eZo2gpUkJ4reGulgCr0ZsrKaV
	 fceyBSIXKw0iMn6QPtOSn4sgmwr4vC1lfjCdVdKw2XtVNgsDUf+BBoqp9TVfC3GwKLqwm
	 emhAXQri+XZBZKEu85nWw4HIHTXI4suwYId3zgIiuLZf4IwDbAA8/LgTwqecKx4rVuxlI
	 uVofoqL+e3tAEeGdt2RSueQJI4D+fb/5PISwtrU2mRArmg/P795g8QOKMVDsX8U+r1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382343;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KU0i7oyNIv1bO/kAXzGqJ8NzAZ48UrR8cY5S79QX9To=;
	b=KFcwoYEnTryprHEmIm7966juEXeT3PMHw/woBSPHMsnvC73qXW4t5xtByvn31tfxQkpO
	 xV3skB1UvrTbHq6q4F9E1ctfxbHYQx6AlC5mE7iV5sF3YDVWI2e9FiqZTrn8E0aFW/foX
	 3XHSqJZGG8RcI5ZSva9cRIUklDMRndysQIBfmtsKFs4mUUazOfiW7k6lootGh7K4VvoQO
	 eL97mAgMlh8T2ycb20ceWik/LRu6jwSbmwfixV5gupd14CHrgC2Gcu7NJkxgBV1MKYgIh
	 EE048/Cy6YPWg7CYVJq6aRVRqAsss7V0yBTXmHalpzNtZ4c69dSxzRUHoATpe/8uCLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hlC+YznT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41974606A322;
	Fri,  4 Dec 2026 11:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hlC+YznT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BEED1F000C2;
	Fri,  4 Dec 2026 11:05:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382342;
	bh=KU0i7oyNIv1bO/kAXzGqJ8NzAZ48UrR8cY5S79QX9To=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hlC+YznTkWfmL/4VK13E3OWxonKw/tBlOCekzGUM2sqJhzokNMbP+cKD/XqJ73SOk
	 1F64v0qELyhj5bnj+F1U2Ma/h3F2/7wuKC2wDHJN64uoiI4Q2ZSW6IYxgKYK25RA/M
	 IEUt3NCwxN+mtmv13qdFP0makgeB64JGW7V731/4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aristeu Rozanski <aris@redhat.com>,
	Andrew Luebke <andrew.luebke@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>
Subject: [PATCH 6.18 414/703] EDAC/i5000: Fix slot number passed to determine_mtr()
Date: Fri,  4 Dec 2026 19:05:13 +0900
Message-ID: <20261204100638.845242002@linuxfoundation.org>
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

From: Aristeu Rozanski <aris@redhat.com>

commit a088b092a8962db62327690ae2d0d68827e81229 upstream.

When the logic mapping branch/slot/channel was reworked back in

  64e1fdaf55d6 ("i5000_edac: Fix the logic that retrieves memory information")

i5000_init_csrows() was not updated and kept passing twice the number
of slots to determine_mtr(), which leads to accessing past the end of
i5000_pvt.b1_mtr[]. This was found by KASAN.

Fixes: 64e1fdaf55d6 ("i5000_edac: Fix the logic that retrieves memory information")
Signed-off-by: Aristeu Rozanski <aris@redhat.com>
Signed-off-by: Andrew Luebke <andrew.luebke@gmail.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Tested-by: Andrew Luebke <andrew.luebke@gmail.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20220921181009.oxytvicy6sry6it7@redhat.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/edac/i5000_edac.c |    4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

--- a/drivers/edac/i5000_edac.c
+++ b/drivers/edac/i5000_edac.c
@@ -1250,14 +1250,12 @@ static int i5000_init_csrows(struct mem_
 	struct i5000_pvt *pvt;
 	struct dimm_info *dimm;
 	int empty;
-	int max_csrows;
 	int mtr;
 	int csrow_megs;
 	int channel;
 	int slot;
 
 	pvt = mci->pvt_info;
-	max_csrows = pvt->maxdimmperch * 2;
 
 	empty = 1;		/* Assume NO memory */
 
@@ -1268,7 +1266,7 @@ static int i5000_init_csrows(struct mem_
 	 * to map the dimms. A good cleanup would be to remove this array,
 	 * and do a loop here with branch, channel, slot
 	 */
-	for (slot = 0; slot < max_csrows; slot++) {
+	for (slot = 0; slot < pvt->maxdimmperch; slot++) {
 		for (channel = 0; channel < pvt->maxch; channel++) {
 
 			mtr = determine_mtr(pvt, slot, channel);


