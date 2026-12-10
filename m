Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918050;
	b=mMsEKpSaak3bwCKhzHPy1AFVCyuQ8mnRM4kdda0rWW5222rSeLckCtW+juutaJkxJYHu
	 dVpFtydo5P+8Gr7H1FU6mKMo6rpyAnWPGuYT+unfUS018q0J/BUgUi5Q0LCvrN/dxRJjp
	 p+OL+tdT2p9NAO5NQgMqrQEYtwDqjN+tz6pEEt98KsdhPQBZnS7Ouk90p032jSQAduh+U
	 zopTJvvlWnCUmJ5f7vXeerqMob/7NQNeHuy+KlaGBaVGHc8i0onNMRno4VIerBkdPnPZB
	 7SHpH1ESS3o8cQX+Sti6ncz0XKs5pNXR16B4eP7EtfCN2pg3RUxP+PieHorRfJrDh0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918050;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9yuTxoKynmc6mRxzsJgw0CiiA8yZQCLQfisG2Ob6plY=;
	b=e95K14dUxJhUowZQue7D/o25ZCjXdwGubNIUVCuUE425OWMj331DBeidyyoX6dN4IPxu
	 X7opkS5K+vKD1hkDIksfI2rPM/lNGYhN4kvahzyT7TFeLqsoAa/eHOYlFg7LXeBkjrke3
	 /WEqEJdbT8Kvlox/HoU2lkwgeO1oG/f02iNffXbC7nQQZNNgowInqIepN1B/8PvYb8+ot
	 TI7MGQ7FzqUAuJ4fUCnh4dkrdRqws/YMd1ObIh7CmD8hTR3pgChts/xM6OcL0WKLTTXT4
	 DRdJBABz87WKGHzubUrQ7Mhxt5WN/pY3ZggaEJ/WXs+N78LGMoZaH7pbPDBu0rytaHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FUMPqO27;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6929606A325;
	Thu, 10 Dec 2026 15:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FUMPqO27
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FF021F00A10;
	Thu, 10 Dec 2026 15:54:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918050;
	bh=9yuTxoKynmc6mRxzsJgw0CiiA8yZQCLQfisG2Ob6plY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FUMPqO27HlI6kJD2y/I9cmWGYYn95tMvxdopD8w0MY0M5GMUStL4eF6EAQ4CtBYnc
	 S+ZvceWc1AxQ827ucMRlRgMkaKhyZadMN/s3UglG5+WoF8MwggU0K+EHh/QOIWcvYh
	 FNpzjcIEuEOQwHFZthFRKUCg7aUmThVJEWI5oVnU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Rui Miguel Silva <rui.silva@linaro.org>
Subject: [PATCH 6.1 440/443] usb: isp1760: wait for the TT clear in endpoint_disable
Date: Thu, 10 Dec 2026 14:40:43 +0100
Message-ID: <20261210134031.768267132@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 49d3668edddfb442836558963de2797ab5ee076e upstream.

The driver sets qh->tt_buffer_dirty and calls usb_hub_clear_tt_buffer()
when a transfer to a full or low speed device fails or is unlinked while
it is running. The hub driver stores urb->ep in its list and
hub_tt_work() hands it back to isp1760_clear_tt_buffer_complete() after
the CLEAR_TT_BUFFER request to the hub.

Nothing keeps the endpoint until then. isp1760_endpoint_disable() frees
the QH at once. If the device is unplugged, the unlink of a running URB
queues such a request, and usb_disconnect() goes on to free the
usb_device and its configurations, which hold the struct
usb_host_endpoint. The callback then reads ep->hcpriv from freed memory
and, if it is not NULL, writes to whatever it points to. A change of the
configuration or altsetting only frees the QH, under a callback which
has loaded ep->hcpriv without the lock.

The HCD has to wait, like ehci_endpoint_disable(),
xhci_endpoint_disable() and fotg210_endpoint_disable() do. hub_tt_work()
calls the callback for every entry, also if the request failed, and
hub_quiesce() flushes the work, so the wait ends.

Fixes: 74ad60292bf0 ("usb/isp1760: Clear TT buffer on interrupted low & full speed transfers")
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Acked-by: Rui Miguel Silva <rui.silva@linaro.org>
Link: https://patch.msgid.link/20261027-llm-usb-v1-18-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/isp1760/isp1760-hcd.c |   11 +++++++++++
 1 file changed, 11 insertions(+)

--- a/drivers/usb/isp1760/isp1760-hcd.c
+++ b/drivers/usb/isp1760/isp1760-hcd.c
@@ -2071,12 +2071,23 @@ static void isp1760_endpoint_disable(str
 	struct isp1760_qh *qh, *qh_iter;
 	int i;
 
+rescan:
 	spin_lock_irqsave(&priv->lock, spinflags);
 
 	qh = ep->hcpriv;
 	if (!qh)
 		goto out;
 
+	/*
+	 * The hub driver still has a pointer to the endpoint. Wait until it
+	 * has called isp1760_clear_tt_buffer_complete().
+	 */
+	if (qh->tt_buffer_dirty) {
+		spin_unlock_irqrestore(&priv->lock, spinflags);
+		schedule_timeout_uninterruptible(1);
+		goto rescan;
+	}
+
 	WARN_ON(!list_empty(&qh->qtd_list));
 
 	for (i = 0; i < QH_END; i++)


