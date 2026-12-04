Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386913;
	b=vmjounvI/W2Evski5nC0lmSh9rnaGn20oB3pe0po31c6IlyAQk4651mnXO6+ZhgTG4Vv
	 y1E80d7DEAzvoV5BzGvk9qXCoGhUCwiq8DGX6YMlRsXZ8wZyxAkv11SZkT4ki1LaF3Tis
	 kS41BfpuI2FWjciOyZ0goOt0z42AmTayXHTt9nnAvy2K+qp0+tAoEC8uJcQybZZ2TmF7d
	 cu7oG9DqCLSrMjB8NHP/CIEoRdMSJ46rSrHQoWme7nakJbw5MTbJAlwJijDfxpNNZJoja
	 uUu1GU9mGhiDunhNTAnVZAKGwcs4WjovJGj1ELoZgQ7VKyFAKOKyXffj7stau2jwavA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386913;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=OqgpnKX9yKqDUdukEZREufEafJvMoibhghwG/FuMDS4=;
	b=hT0tWP8YUvO98Uqzv63i/OfFs4a8E9S38XjbC8vk7xQnKql8kI2IaY9OBQUoR/BmFZMW
	 gicfrN5/TXec9D94Jbs9Y7FrzgfKe9FnreT8knaVll9pC3AovDGMe5Mw0gEQhpEsBNbp3
	 odJ2o0iwcs0Ce2wyOS50VCoF1KnAFSgoXhCgvRoQ0gT1LsjcLcIYN4GDelxeVqjKZfW/u
	 J2lQriXDvHaH0A6brg7fY6928OZtPZyyhSkGHR9v+6YLwMap/3JP4toVrnEkS1A/G5g1g
	 npqPlCpMIN2BriL5xaPPg1WaHCpeubm5MIB96opvM6plaGqrI5mhtZu9rXi0y/D1fvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wS+3Orcd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BFE0606A32C;
	Fri,  4 Dec 2026 12:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wS+3Orcd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 679471F000CE;
	Fri,  4 Dec 2026 12:21:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386912;
	bh=OqgpnKX9yKqDUdukEZREufEafJvMoibhghwG/FuMDS4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wS+3OrcdvORYwoeBaGDqtk0dA6Uz49iMR5iaKss6q183A2KELbUIvvizalyRav743
	 LTLXDjR6VMhjOPnPbBNso3npu7vy6vPqQN0EpNB51wncaWEv1gEfGqX+UpAHCMKuFj
	 ccor/GGNPoJOwveeNu9W4E1omEuIbmnbrEOTIr08=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Ruben Wauters <ruben.wauters@linux.dev>
Subject: [PATCH 6.6 1166/1167] drm/gud: fix potential divide error due to optimisation
Date: Fri,  4 Dec 2026 19:09:53 +0900
Message-ID: <20261204100732.559490369@linuxfoundation.org>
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
@@ -343,7 +343,7 @@ static int gud_stats_debugfs(struct seq_
 	seq_puts(m, "\n");
 
 	if (gdrm->compression) {
-		u64 actual_length = gdrm->stats_actual_length;
+		u64 actual_length = READ_ONCE(gdrm->stats_actual_length);
 		u64 remainder;
 		u64 ratio, ratio_frac;
 


