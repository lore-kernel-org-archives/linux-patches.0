Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384032;
	b=RyRBU89SNId7K7+bc0qU9jkQ+e5U8owCCZdPUMZZtvPaBFGr3SWYkUvfD3mjtm2Sofda
	 Xd+WvcjucU7dDpkxkRK0bdsmbSFUcQV6myk5BBRhPOfxDuE35LHKeRvHDk36elBo31Toj
	 IuY1vOmXSniptbstR4f2mxBtTlzABK8VIi9duLuznVbr3QyXf6AiCToScpyiHLi1nZ5En
	 wBvuuzNZXS9GkjMfWLUrvA4Owyy2hiHzCBDD0IZngKkvsKWFHaeSLNo5Zz55KZEhz0wRy
	 jxxM7prJByJoyazAS6J5aQSEzN9pPCm18fgdM00qtBuwrUooZHm9VPYVqy2zz0jpQgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384032;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=wkskjOdlw/ui4TUFHiqR3uunMWn8x4IgjwLKb+pn/qo=;
	b=IHauts3jP0OcaMBM2dLGLl6KGt2ym1zonzAxV70FtfNHrKjglSSt27yAdg4Q3QSqRbPd
	 0uzl88eNq7zuvYa4VoXFjU7EBHqQn4PqUnP+H4iAzP90XlrAnNPl5LR/170dTnVRQot5S
	 SkKKHcL+MiiObQ6GexdtfluHTHgktho3248ku46ewX70/ZDXJjUSTLmeI0UYywgsY/8cd
	 5fs1d0xsBTlDo66fi2tMRNtMwOS8lZ1UkXWnXtCXQM6zvxY7ZYA4/0xslDNMekHJINMPB
	 09tOW9Wrcki7b9XhX5KJ+9fJsNOycYN11IWIAKeC8hh3e5KKyB8QDcvGqZBurxQG+Cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rpaTIUIm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7982606A322;
	Fri,  4 Dec 2026 11:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=rpaTIUIm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4FEED1F000C2;
	Fri,  4 Dec 2026 11:33:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796384032;
	bh=wkskjOdlw/ui4TUFHiqR3uunMWn8x4IgjwLKb+pn/qo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=rpaTIUImfWLn+pS1DONHz+QAYxBEKvxYf4Qju3j3GHOBaY9xDkujgqRHcQCivXSoa
	 zkfAI+Ld4T0TsleUeC9eCOyWeI38IqhZ3MLvJ+CMAm+pN5P8n7jUhUJw13dVHj261d
	 E3XYqknRwdzNQQVzsyEOE1Xp9XzNmnbJooMS8ku0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+ca1ef9e2e234b8d3599b@syzkaller.appspotmail.com,
	Svyatoslav Nikolenko <nsvatoslav515@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.12 468/555] net: e1000: fix warning in iounmap on probe failure
Date: Fri,  4 Dec 2026 19:08:31 +0900
Message-ID: <20261204100627.136576896@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
@@ -1230,7 +1230,8 @@ err_mdio_ioremap:
 	kfree(adapter->rx_ring);
 err_dma:
 err_sw_init:
-	iounmap(hw->ce4100_gbe_mdio_base_virt);
+	if (hw->ce4100_gbe_mdio_base_virt)
+		iounmap(hw->ce4100_gbe_mdio_base_virt);
 	iounmap(hw->hw_addr);
 err_ioremap:
 	disable_dev = !test_and_set_bit(__E1000_DISABLED, &adapter->flags);


