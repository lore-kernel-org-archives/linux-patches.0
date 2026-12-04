Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382659;
	b=5CjAUOVHFf37crkJvKWPwo4f1KePjmKZ2FN9Ksc/OVdY93RtLuCe8gIuE5d+90OYxr3D
	 hqPqWkllO6D21W/rgsEnI+MtZsi/ul6cOi483jmOf9EIPrKCz5WAxhOVQu3Sw2INSRIku
	 61ObPeIqbAzAea5KerhgN1Vk1lYhRtLoLNCErruNwb4CWkmiAUHizYuD+UrAp1G79WY9e
	 VBa3sOPfdpjz6GOvkRn07DXmS17qhU+93Nvk9/kdTc3n6c0+khZtT3ru4eBpzXuNR9+wh
	 +PsvTxqrzMtj7ubT+55LhTQEqMZaXfvIz4xRxIP2PVPds5mzReuxt5P98zm4encgFZA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382659;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=hYPLngGz8I+xrR+Jb58G31ksR+6dQZ0YRKZyX/zUQ2k=;
	b=vbfFTRefDNgZpDtyP4jknbHl5NZ0Et3cJ7aBrUL+gb/Fqdg0TeiiUxG7prqGO7eLIFPM
	 9seLAb4UzFRpAD/vGwty8KtA4YbrJem1PhVhxA+VAz10y2dySlBntMfdz0qx04TJ4FRCP
	 CAC6Yjm/f71H0KH9Jeky3dpKuGf0P0g60q6evHXBPCP3v56CAt8NdK9Qlir7m6zwxgvbA
	 +w9qTX3D5tKcf0YdbQ+ey6lsOr5DCTuVxvltqjB+999UdyCflWi92BkLz0uV/brUvrzCz
	 Mt5lu44ujybg/sipP/Zsypjrnqcv3wFhXBtmHG20H12XbkCYRC+Yjs5F6FJdyXotr/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2CEc8v2m;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52C7606A32C;
	Fri,  4 Dec 2026 11:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2CEc8v2m
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2AE0F1F00897;
	Fri,  4 Dec 2026 11:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382659;
	bh=hYPLngGz8I+xrR+Jb58G31ksR+6dQZ0YRKZyX/zUQ2k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2CEc8v2mtwxgUrtAn6rX4oJ/TvaMNJmnRmXLYpSrOmCdKJISgQu1m3KUbAXAeOpMm
	 v/xO2sqV8My7/5TgVRvj2+3aCUEgOsNopy0XSccvUK/D45K9Es5zSdnrUCzjsLQSwX
	 JTfFg3S6tVV7AJiQlKA+5vaUbFrh/SNZLgLXDu2w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+ca1ef9e2e234b8d3599b@syzkaller.appspotmail.com,
	Svyatoslav Nikolenko <nsvatoslav515@gmail.com>,
	Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
	Tony Nguyen <anthony.l.nguyen@intel.com>,
	Jakub Kicinski <kuba@kernel.org>
Subject: [PATCH 6.18 550/703] net: e1000: fix warning in iounmap on probe failure
Date: Fri,  4 Dec 2026 19:07:29 +0900
Message-ID: <20261204100642.409573766@linuxfoundation.org>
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


