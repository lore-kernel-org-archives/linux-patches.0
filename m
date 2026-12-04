Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381246;
	b=DB3FBFrY98FdGrBzSmN71+lLX/3T1xu2rgFDMt3mMIpGsIXg0vNooVA+Fy7gYAhwUsCm
	 g9+bCBtgnlfAb2M4BDDCNvr1NMf3VTLwQitteokd4MCymTt25+BwNg8xZzK2fRgbJbEKN
	 /OXH41pro7xFzEVqI7ryZNNcqn8htqVqpk0rvC6/pbfNTJLPRRuS8SJNDm2bDJyJLn8Tz
	 3XwkWGjfLhEEzTmD1G1CByDDIRNzT/yWNm38txlA03zXVo4sJcftC1IyjQKQ/AU/8oaMq
	 YNoQ+rmr01O+wIEkHX+Y0zU2ZA2YmeFudz45WQFbY//gfvH29Iij/eexAYeoFssuKZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381246;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7OBXTwy9oReYzBJ7E9/BNGQGlkbHQJwBUUYdjnY2pTM=;
	b=wzT7bf57zQJqkHWlTgRhNgEfFH/Ljbb0MrZN0PKweYEAHvp7Xf2/xE8tkv0NaN3EdRad
	 MwtRnrUcakQYTO+BIQ5mdz5BSom9w2mJQJ/OMOgRF0JrJUy1QeYpSCsrYtgKpCnHxao6c
	 lCzRR3lbE8K/vU8LhfqGJLScEroH1f547NxJqaX+c8IsaSJ112RKSC9cEa4PIgfpXdgyC
	 tcibupeLa16lIlyqcSDg9jGlHuyAhxEZqQKwxhyWs99eSei5ipJtESF0ZXNTg3Nbx9Iny
	 i4T9jx9kVpei4XJeMX/OSpcigMR0Tl1xM80dOf7kVgdSAAlF7l2M7Agd3v3BHd7iV3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dnt6Mynp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A312A606A32C;
	Fri,  4 Dec 2026 10:47:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dnt6Mynp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 193341F000CE;
	Fri,  4 Dec 2026 10:47:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381246;
	bh=7OBXTwy9oReYzBJ7E9/BNGQGlkbHQJwBUUYdjnY2pTM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dnt6MynphSlQYZlSlGwoqjnpkzW49hAHHlfWl+RVQ+e1goENJSawHlZWIUcPlSGLH
	 WiAu+Jx70Iuw96FbWFDidJn6l1VJkuZ1K+vjSwfhDTOr0Afnr2UXEJ8EuPob17VaZ+
	 eG1zO4bPE23Q+78pcpoR4zDtU+FxrX6eN3k52cOw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+ca1ef9e2e234b8d3599b@syzkaller.appspotmail.com,
	Svyatoslav Nikolenko <nsvatoslav515@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 7.3 623/742] net: e1000: fix warning in iounmap on probe failure
Date: Fri,  4 Dec 2026 19:08:07 +0900
Message-ID: <20261204100651.654969875@linuxfoundation.org>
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
@@ -1227,7 +1227,8 @@ err_mdio_ioremap:
 	kfree(adapter->rx_ring);
 err_dma:
 err_sw_init:
-	iounmap(hw->ce4100_gbe_mdio_base_virt);
+	if (hw->ce4100_gbe_mdio_base_virt)
+		iounmap(hw->ce4100_gbe_mdio_base_virt);
 	iounmap(hw->hw_addr);
 err_ioremap:
 	disable_dev = !test_and_set_bit(__E1000_DISABLED, &adapter->flags);


