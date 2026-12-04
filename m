Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389601;
	b=uaF4Vv748FjU7DW4sfBiZ8/SCm8Udl4qkiDlcfmR2ai5Z7k59XVmHObyHMYR35a2zSTD
	 j1WethcyhP3fg8e+awtZQ77XsbP9AePkfeTlpD5R9QW3EmQKMNUMmfP6VNc+5KGFdzGdc
	 cdI7yZA5rXhXpv/40x/2kPYuEv6M/jMYg0gR7ZlfeblW/b2QNDFahKfVfQ0FPTAEC54Qy
	 +7FIu6vBXhCWAN9/fp/QOkUO7dU6JnQOEhzBNHWDW7nSqzAaMVIWiLi7iF/Gh5b6+Ftej
	 NyTIaCW2ngudYlUhIxY4azg2AMyrX/w7j1+sXPvcLBaGNGJM+etASU+thw1NqHnJ7Og==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389601;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/AaUp1XRa0KxIryI/+AlLvSquMFkNrgC7O028bLoXtw=;
	b=D1Vhd6LtHvLxCTj/WbhAvwafswQyqPSK8/o89XyKCeC8vN79fHA+Z4ID2gSn75JwlCiw
	 h9kDQcCLwgIEdS14n8JMN/fVsQGXTCUJd0VE6F9FyQNnhii/Kd3J3NXKUh0bDZOQL/VMb
	 udeVLtrE4ctl8O89TqfMybDVkQLbnHV3LBwRPA/mkxLqO178isDUJdvwRt/Cd3SgP+vZL
	 XS3fBotTaLwYvCHC08tDG9k17bOgAkBJeTaM0uL0YS0jHekHGn7dFolSoFQg7uF/31tZX
	 81vZdN3Eqsaw/SWxJdBoL5Rd0YttZXSC4PsjxO1mNWHzx1nm+AyYpygfAIcLVUEbiRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wzEPRNi6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38B6E606A322;
	Fri,  4 Dec 2026 13:06:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wzEPRNi6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB6451F000C2;
	Fri,  4 Dec 2026 13:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389601;
	bh=/AaUp1XRa0KxIryI/+AlLvSquMFkNrgC7O028bLoXtw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wzEPRNi6tlr79DxfawMj1Otf6T5hkB8Sq7G6TnQ9dzip6oj7dINHHheSGA0fgj0zm
	 /jecsndEm7TaIZRcVmOvZ0L1Bne/pXIfEuD2xbvTaoMQHSk40NduCsCYG02zGNUAYK
	 H3k6dulCRnILVKqDUzQA2+6FS979LYA1l+8bPolU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Ruben Wauters <ruben.wauters@linux.dev>
Subject: [PATCH 6.1 1055/1059] drm/gud: fix potential divide error due to optimisation
Date: Fri,  4 Dec 2026 19:09:46 +0900
Message-ID: <20261204100711.285868305@linuxfoundation.org>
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

From: Ruben Wauters <ruben.wauters@linux.dev>

commit cbea6bdc930b2de974e77e6c3031f67796793625 upstream.

Compilers can potentially optmise the read of gdrm->stats_actual_length
to two separate reads. As flagged by sashiko, when the rect is flushed
the stats_actual_length can reset to zero. If this was to occur between
the two reads, the divide error can still be triggered (albeit rarely).

Fix this by adding a READ_ONCE around the gdrm->stats_actual_length

Fixes: 431c2dffd2b7 ("drm/gud: avoid divide error in gud_stats_debugfs")
Cc: <stable@vger.kernel.org>
Reviewed-by: Thomas Zimmermann <tzimmermann@suse.de>
Link: https://patch.msgid.link/20261117141943.10540-1-ruben.wauters@linux.dev
Signed-off-by: Ruben Wauters <ruben.wauters@linux.dev>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/gud/gud_drv.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/gpu/drm/gud/gud_drv.c
+++ b/drivers/gpu/drm/gud/gud_drv.c
@@ -341,7 +341,7 @@ static int gud_stats_debugfs(struct seq_
 	seq_puts(m, "\n");
 
 	if (gdrm->compression) {
-		u64 actual_length = gdrm->stats_actual_length;
+		u64 actual_length = READ_ONCE(gdrm->stats_actual_length);
 		u64 remainder;
 		u64 ratio, ratio_frac;
 


