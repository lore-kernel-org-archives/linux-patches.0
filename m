Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435574;
	b=xeNRfVvZaCunvZTQJRs2lACN5DYD2q5j/YvuUIPF34925i2GUW9MZTNzJMoVXE2HhwCf
	 91u7iH7wGyFiT1BrHvtvgii/61unys0QfHwBVsOwI3KyWQLJUNsZQP7e0dt+X44dc0nxW
	 kBPZQNnwGTXWAH5lW+t4wYjngE9rCKPujQKXCmF0dPhu2XFgPq5PPsNrwBkBcLXiQRE6/
	 ESEIzdsSk+11b8PHviipxEam72CyFTSbioM1177y+ibrvTGq+XHy7kevfegxKW5ufHL8h
	 9J0jHRtRa9lXPL/etRD6DEHMb4AQUCWQYlBZ1On/mBwPeD8VHUj2YISxgUFKLyQqiEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435574;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mGHgyskSHgZUy/8M59PySyUmy44ou22Wfq7iYNSDKYw=;
	b=R7RdFt/m3cmDnu+DW9VwLTH4c2w4mYP4m3Ni93R0LWmBPa8N94GwOV6wMQNYod05JEqY
	 3NcueiwlJWXwc4+Fz3ZOS9u0B1JVwkTfxbr1etkpLTarfWlogVII0bIpUHAoqkFSbOsHm
	 mq1CZImsi0DwZF5mfVYuWBrHgJ1w4ZcOaEBiz7rY9AsbkMcc+yJmX9ouaXDgilQOqaDrq
	 KocFuHr59JBvX9zkAQizNvzj3JOqXxYuuUzZMclwi4AuDe6kj1EVFxi1a06aQ3T6zIwJU
	 Ko9cICCzOaRrm1qNpTZuy8tywDQXwR3yBjm+KLkohFkGvKa/VBZR9ch+YOe9FC4UOuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M1WO9osm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22450606A31D;
	Wed, 16 Dec 2026 15:39:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=M1WO9osm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 314411F00936;
	Wed, 16 Dec 2026 15:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435573;
	bh=mGHgyskSHgZUy/8M59PySyUmy44ou22Wfq7iYNSDKYw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=M1WO9osmIRQjzlgDMavn2vdadgilJxFguStBf+8hmwmAMA+mKuXd/wBMFOlhJaZQD
	 MrHVdujj91cCSFsqMP9AyFjebIPYBZsGuQ5+HNuppwjA5/JClKtOL8Ubnm/B97Du81
	 xOnmsWawu7U8ACGNrn0tS4JyJqbFfAd5xL5x8wUw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	co+02480a85e1a0d4f5@bugs.sh,
	Boyan Liu <yymhvert@gmail.com>
Subject: [PATCH 7.3 0749/1124] usb: gadget: f_ncm: Fix use-after-free in ncm_wrap_ntb()
Date: Wed, 16 Dec 2026 15:48:10 +0100
Message-ID: <20261216145401.552803133@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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


