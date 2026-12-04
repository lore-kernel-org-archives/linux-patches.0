Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389460;
	b=zOERZwmHrY7kDIK/+5Ssv6c8832TROjhe0VLVfbQ1GEu2JQz5awMPRGCaszqQ27rnlec
	 rDHWJli6Uu8zOj5zaF5uugpax0hoXpBLzEOUU45JZSx+ZF3vVvndPYfoNaZqOVWlgCAUz
	 VDapcF6qmGHcYT6zD2DH/HOTTJHirHV+PLFwjilpbuD41S9OyQeJeWKRWWkvRaZkTPOe3
	 8Ouq299HzhWWQKXIy1joY7ujASB/kHYvDWu/J+aTlnwiZQIa72+IJay11s2Is8QIsBRsG
	 ccjvjSy9sv4dGhWYZNNYivJMUrLfziegiln9c4Cs9+4isnlBBEa/xX3SR4aflLIYYoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389460;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=41FwihEtr1vZGMm8XKAbaBr/zga5PAGT91QJbvNF/pU=;
	b=vBCc4jeH0xaRvTV11G9OydXUi8unXrIG8rHihuAC6HDb20iVqrmzhKCeasGTkitxsKVL
	 ZPU7BNE4vEDpHQBVIbH5iiOYlCUG80nivwbtqVOtLd6muOKSY1ARtd4+yKwEKU3Av2RrY
	 h2xUovi1vKnuB702ADdVHyUSmae5ixGguyD2ty/NCOSQVTojpb3GeeQ8stsa99IEVPykx
	 j1p4C+eSN+ZoleFR79YTXMY2ZtCeeRfUJi2DH3wPsA4HZFD9RIvxFJMUVuyxZM9+TeA3x
	 kh7xSqSb1aaqDG4jau75JCGTJs8UUJ55H+fXvItEkpOCHwev5cOBE1gGCg94nAojAGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0GdTOKTL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A66B606A684;
	Fri,  4 Dec 2026 13:04:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0GdTOKTL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC0001F00A08;
	Fri,  4 Dec 2026 13:04:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389460;
	bh=41FwihEtr1vZGMm8XKAbaBr/zga5PAGT91QJbvNF/pU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0GdTOKTLB0LVzrFxVN4SyTvPBr/kyHpWSnBmT0qU4zbWjYC+QeJm/Luqv2uM23l+v
	 9QuACP1YQHAioM7SkOexXXATUhZutx4qbaVnMKNRiAOPDYFk+INyttEk7SrWjXxx1N
	 HogFzxANZvd/7xqMDw8T6pXc7TFchb+WGzifkZu8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+ca1ef9e2e234b8d3599b@syzkaller.appspotmail.com,
	Svyatoslav Nikolenko <nsvatoslav515@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.1 1000/1059] net: e1000: fix warning in iounmap on probe failure
Date: Fri,  4 Dec 2026 19:08:51 +0900
Message-ID: <20261204100709.893945942@linuxfoundation.org>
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

From: Svyatoslav Nikolenko <nsvatoslav515@gmail.com>

commit cf704cc62ffaf9206f1cbc12c2a3baec316b0ac1 upstream.

In e1000_probe(), the error unwinding path at err_sw_init unconditionally
calls iounmap(hw->ce4100_gbe_mdio_base_virt). On non-CE4100 hardware,
hw->ce4100_gbe_mdio_base_virt remains NULL.
Passing NULL to iounmap() triggers a WARN_ON_ONCE on x86 architectures.
Furthermore, on CE4100 hardware, if probe fails before or during
MDIO mapping, ce4100_gbe_mdio_base_virt is also NULL.

Fix this by adding a NULL pointer check before calling iounmap() on
hw->ce4100_gbe_mdio_base_virt. iounmap(hw->hw_addr) remains unconditional
because every code path reaching err_sw_init occurs after hw->hw_addr has
been successfully mapped.

Reported-by: syzbot+ca1ef9e2e234b8d3599b@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=ca1ef9e2e234b8d3599b
Fixes: 13acde8fffc0 ("e1000: cleanup CE4100 MDIO registers access")
Cc: stable@vger.kernel.org
Signed-off-by: Svyatoslav Nikolenko <nsvatoslav515@gmail.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Signed-off-by: Tony Nguyen <anthony.l.nguyen@intel.com>
Link: https://patch.msgid.link/20261113005823.130021-4-anthony.l.nguyen@intel.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/net/ethernet/intel/e1000/e1000_main.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/net/ethernet/intel/e1000/e1000_main.c
+++ b/drivers/net/ethernet/intel/e1000/e1000_main.c
@@ -1233,7 +1233,8 @@ err_mdio_ioremap:
 	kfree(adapter->rx_ring);
 err_dma:
 err_sw_init:
-	iounmap(hw->ce4100_gbe_mdio_base_virt);
+	if (hw->ce4100_gbe_mdio_base_virt)
+		iounmap(hw->ce4100_gbe_mdio_base_virt);
 	iounmap(hw->hw_addr);
 err_ioremap:
 	disable_dev = !test_and_set_bit(__E1000_DISABLED, &adapter->flags);


