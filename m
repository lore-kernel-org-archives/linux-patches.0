Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911535;
	b=u56j4stjsldpZplIFuMunw7M6WN4+9OU96GQmXnYepsEXE+RTHe0A5AysGS3Lb0Ewksz
	 AlY5V8EmWX35l1VGaw6ghop4G5DPLjLVSVl+jFsl9inxN8yyalWLZfHypT1Em8PlGa8XY
	 /HB4DVWnsyWdcYAfiatJ+AUQKROoT+LI3Ez+Vj96O/4rld9l0L4TSNDpLwCWBb3SPz3on
	 Eym0QkKyeKcFdorhb94jjBybZT0tE38rbpU2GVHYRert0hmrKt9mllHqCXnBRL4ai/DEA
	 iZ2WUg79u0hsYJyZvXIQ8sGdZ9tLm4/UtygQFFcYm1m3dvh3Oj8Y9wmbbOdHSE16Jpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911535;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=6701usWBjBIAI8aeV45/GWP0U8tfOMhjKdtwZ1nv1dM=;
	b=tDboMyMCFLRVwDL6zX8E+9DQDYFzTsclPSaye4uxxatFQMiS8PLDS6OOxk7/Bd9yPOmE
	 xoU+xkjrtwuHGCOcluMIG8J02ugilwWScOLmEkYjaxsrC0gkG58SQPVNPpgteYehUUpOP
	 AVTEly5c4cZZMH9YUbbdZLnqkbJKcpVBubtKtpDe8R6i+a//zM2SrvTWq1VSmdFaJB8ZX
	 cx53T93UPXhAvBQBPMXtQO4bhDfpJMBvrHI7YPCqOfogKr+OyoXRqzUKtGuIRkOCdIWZq
	 41D5YGy3T2E34P1Zpl+ofr+x1LdSDE+ZcC3SS4MbAID3CpJk+UEvwjDQI60Vjec1j0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fdFPqFHx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5132F606A686;
	Thu, 10 Dec 2026 14:05:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fdFPqFHx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AFFE1F00A2B;
	Thu, 10 Dec 2026 14:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911535;
	bh=6701usWBjBIAI8aeV45/GWP0U8tfOMhjKdtwZ1nv1dM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fdFPqFHxi7M/B+HdxUtP9wF6jjFe10xmcccck05RCaK0sA8amG0yqMJsuiPSntR17
	 Qdr6gmCmb7HuGnTkWFgPTHhABf1wC2oHRTEecagIdiJTsI61EopuRB3fCTvog8Axe1
	 EAQvWgdzSVt2F37aPmu0ZNR5ow82fhLoYs/zhfH0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Rui Miguel Silva <rui.silva@linaro.org>
Subject: [PATCH 7.3 501/509] usb: isp1760: wait for the TT clear in endpoint_disable
Date: Thu, 10 Dec 2026 14:40:48 +0100
Message-ID: <20261210134036.637118114@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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


