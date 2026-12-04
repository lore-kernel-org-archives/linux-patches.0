Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386765;
	b=xucEq3TBvcJZvC0Gov11xLIpWeobaJGrjeVZm665X2eRdBDnmZ+uMb1WE1UZSBe+wp37
	 bg7sbRIHGspTIqQJDDgpiZDRW17Rcfn1zB5TnFxua/L8FRsUfXW5IdgsXnC9MxQoRK7ZU
	 NRdz2hifk3LOEZzGy/QTiUTBzTh6hjY3gykyfQ4qw3pj9wKAPWOTze0lxfWk68D3Diz4a
	 ih2XjO4Sr+jF+d5Xisq8aUfeh6yP3AWbf4zwU7zZfaZPUEqaX7km095wpsfolXupLxmXG
	 0gQNKnCU5cOYp+LapdGwsO2qqvIqdVjppjYB8rW+rOrXz7GKtEEb/4qwXjPiqVLUCJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386765;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jpe5R4PgBCIWMWgkG+tjvRwSf4i+LOkNiTJ2/0e9TII=;
	b=Uyu3NQS4lR6cYA5X79rKEQJuh1zNhQL3vI934O1HWP/MSTJeSAl/TAUh9uXa2WCGceUQ
	 n+QBGrw78zn6lJ0D3p+8NpXOVNY+gHqmCoLVVoOtVvT5ZPRaLcBlztlTXCjI59GMSm0Ez
	 Cwpef40bDbO9jJ7j1a5PTSkvb2i6T66AZEnAfYLCTQij8TJLUllvbdgviDlqMhmoxCurZ
	 YUFDoSU63a9eSKiOcwY+wAqUEHNGXgx36l5pjcbHS88OyDS8HbY8Cb6UywyEgRNhs+pQd
	 u8S4en40LYebTDRekFEfTmRuPiGmnMwlZCCbkdj9jDnqasrMHaDHkqJ2K6jWBpEtMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Ik1p2RS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF592606A32C;
	Fri,  4 Dec 2026 12:19:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2Ik1p2RS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C50A1F000C2;
	Fri,  4 Dec 2026 12:19:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386764;
	bh=jpe5R4PgBCIWMWgkG+tjvRwSf4i+LOkNiTJ2/0e9TII=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2Ik1p2RSLAXz0xegKZeGa3g1hJUOEAqO8/OSZNolE/FUbQ3UpOK9dOmpjyatiHQlE
	 D51rJ06HX015Tq6RblICPmzXa+UqnRAqdq8rWL1lpcUIwWQ1fJ+9CiOmT1y8fOAEtJ
	 iPoVSI0mkyVVbsTfciMo49cW5qWiEYWE0j7KPKNQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+ca1ef9e2e234b8d3599b@syzkaller.appspotmail.com,
	Svyatoslav Nikolenko <nsvatoslav515@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.6 1103/1167] net: e1000: fix warning in iounmap on probe failure
Date: Fri,  4 Dec 2026 19:08:50 +0900
Message-ID: <20261204100730.921719604@linuxfoundation.org>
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


