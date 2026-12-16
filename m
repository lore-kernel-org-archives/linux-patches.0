Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441821;
	b=Liatr6xRzAi9cen0t9OLFaEVQoXdoKs5x2Y7DENQHwVdGu5nQdd17p3+YeRQtvGAaM21
	 vuo5xscC9W8ASdttNda/ylDEOiSCus0VkDn/V+vTZZfZ9jknYfOUeC86+nTycpccW3AJk
	 KAEtA+ElQTofT81NzOa0F3G05hvKGsMm52hBE+QxRJR0uTFxUP2n890XVyztXOHUXVVnX
	 K6+jQZTl8GLxmqiZLWSh35a0a1EsoEKtH/1kyNUF8/vJLeVODswSx0iJfL0oMDXshIRhT
	 uaIVtRSdZGm81+rH4S6ArukZWw/kWZh2zvmIn41zHxMZ2ZvsFogNQ7dkYHkdVbFvTQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441821;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UICmr28Hx4MTfkCGcYVP1AIMa770700UYMdlWB0Lmfw=;
	b=JJ48+vFTUxKGNKX4jUg/dfx3b208omtQgs+hNw8pVWWHARtaR2qd+3XLgBlcuOUQZ2Bk
	 Gf9lt8CWuBUxe7+Ly1qMF237QkcG0kkVhMVSnSQijpDylR7T4p3BucYvxCRgBufgPW8dk
	 WpY6rWeTaoSfKXl+07qmZMeI+StFcoLvEQRGMd5Kbtv7fSBh/+Czja42g2MFAEPAGr7RR
	 qcic1hixT7nRoCrhhMppX1ip9/MjttnCtAHBeFnnPKna0d1bgqheM1AbbrrKOD0fbSMRD
	 h+yyOZO1qZwrNIvDL2zjeCZ4UHzoH1XTeTNPaTtzQ9TmW2zJNwHMYQgG2v6uYvOwCVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V9n6iV50;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 585DD606A31D;
	Wed, 16 Dec 2026 17:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=V9n6iV50
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6592A1F01562;
	Wed, 16 Dec 2026 17:23:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441820;
	bh=UICmr28Hx4MTfkCGcYVP1AIMa770700UYMdlWB0Lmfw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=V9n6iV50Uap5Hmj38OxE8aYyzE+Xui8Wm9sQKm5OCkBIM1QLGm7ZaRZUfX/QCexvV
	 piZqBaRRHAHHCo+8pkx4OIctEEhBD8W8CLsgBu5McSXofPAoqVEZ4ogPn8llzp2lkD
	 Z933EFVtESe3HjPIAYU5gxyNL5c6yka83U6aPYWY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	co+02480a85e1a0d4f5@bugs.sh,
	Boyan Liu <yymhvert@gmail.com>
Subject: [PATCH 6.12 562/747] usb: gadget: f_ncm: Fix use-after-free in ncm_wrap_ntb()
Date: Wed, 16 Dec 2026 15:50:32 +0100
Message-ID: <20261216145320.897304270@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

From: Boyan Liu <yymhvert@gmail.com>

commit 3146702513069d070a8374e20ee0da3a256da2d0 upstream.

The err: path of ncm_wrap_ntb() frees ncm->skb_tx_data and
ncm->skb_tx_ndp but never clears the pointers. The rest of the
file treats NULL as "no aggregation in progress", and the other
release site, package_for_tx(), clears them after freeing.

When the NTH skb allocation succeeds but the NDP skb allocation
fails -- both GFP_ATOMIC, so this happens under memory pressure
-- the err: path frees both skbs and leaves stale pointers.
The next transmit passes the guard on the freed skb_tx_data,
reads ->len from the freed skb, and package_for_tx() may then
write the NTB header through the freed skb's ->data:

    BUG: KASAN: slab-use-after-free in ncm_wrap_ntb (drivers/usb/gadget/function/f_ncm.c:1044)
    Read of size 4 at addr ffff888108582930 by task kworker/1:2/1623
    Call Trace:
     ncm_wrap_ntb (drivers/usb/gadget/function/f_ncm.c:1044)
     eth_start_xmit (drivers/usb/gadget/function/u_ether.c:543)
     __dev_queue_xmit (net/core/dev.c:4884)
    Freed by task 4999:
     napi_skb_cache_put (net/core/skbuff.c:1471)	/* deferred dev_kfree_skb_any() from err: */
     net_tx_action (net/core/dev.c:5854)
    The buggy address belongs to the object at ffff8881085828c0
     which belongs to the cache skbuff_head_cache of size 240

Clear both pointers after freeing so the next transmit
re-enters the allocation branch on a clean state instead of
dereferencing freed skbs.

Fixes: 6d3865f9d41f ("usb: gadget: NCM: Add transmit multi-frame.")
Cc: stable@kernel.org
Reported-by: co+02480a85e1a0d4f5@bugs.sh
Signed-off-by: Boyan Liu <yymhvert@gmail.com>
Link: https://patch.msgid.link/20261015024508.3179-1-yymhvert@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_ncm.c |    8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1132,10 +1132,14 @@ err:
 
 	if (skb)
 		dev_kfree_skb_any(skb);
-	if (ncm->skb_tx_data)
+	if (ncm->skb_tx_data) {
 		dev_kfree_skb_any(ncm->skb_tx_data);
-	if (ncm->skb_tx_ndp)
+		ncm->skb_tx_data = NULL;
+	}
+	if (ncm->skb_tx_ndp) {
 		dev_kfree_skb_any(ncm->skb_tx_ndp);
+		ncm->skb_tx_ndp = NULL;
+	}
 
 	return NULL;
 }


