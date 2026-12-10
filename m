Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916787;
	b=NZ/+4Z6wCXLqiky60AHrR2ITFQDLDTEPPQ0oydsTe+QacGPd8aenvdfGmR8WEcc6uv0r
	 R1ZAM2KptQ4UaJegsns5ZinGSf/IZs1jiEW94H7bi4Tthw48fcPnpdYjWkyiefbgnAFE2
	 d4iqFyOgeQcFvZNYyuQXfa1kIn4SrHkhfkl8UzJOy+mb5YDRe9X7PlqdQxe7mAgUtB27b
	 n1seTmPiVC++XyaG0YP1v4LKl6fuH8jPvR56h7pzzRd9qz+rqLsiJ1IspJlY4amp5w2PB
	 RVML9GDGTvlF1bHHL4GGElk1lMxKQ+VDgFdpiFu2mHq7LumOEbS3NwcqSYqT0UtAjlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916787;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=InqYzhJh/osVAmsCbPpoIidMfVM7dl14DwvlF7cgIiA=;
	b=vQ72O9ByOEsWpuDLwWWIMd9a1mgiM2tnkkoIluBB68b0nHnI+lZoRq8WbnH21iwssLN6
	 c/xnHEdFXEEgav18oLErXTQACSdojqKMgGbrRn0cWWgHZ25VueGzyVUKx/hVpR+YAz1pC
	 HAWJiyVcwY9qj6O3iecrUMDYED9BFJBe2GdBFvL4M7yK5CSO10EBljtL6/mEM1xgTUTaL
	 9GlM/faP2kVESaZlf4yOG3G1hq5siOaR/JVUrdqGJuIl8Iq0KK+yejhlBVCSAyzBldQ2e
	 6Dx44KlpwbGbdrhFh+7vl3/FaWbxpZBn/sNRDXShP/Tc/m5BUCDu3d6m3/6lEssonyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H5bpqSLR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A10CB606A31A;
	Thu, 10 Dec 2026 15:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H5bpqSLR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 00B631F00A04;
	Thu, 10 Dec 2026 15:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916787;
	bh=InqYzhJh/osVAmsCbPpoIidMfVM7dl14DwvlF7cgIiA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H5bpqSLREe9fc8FxAQdXj+jPEGTPIvM0GffDHbMJonXDH0nSiKpf1/rakJVPOjXKK
	 1I+1p/LGExHjhSyINI5DPjli3FbyuIPLUWn+hppjNonKr8oP+XnQC+MZPdQERbDr9w
	 sduATaVVIwaHSi0eWevldWbb6nr4Oaiq2yQz5sJ4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Rui Miguel Silva <rui.silva@linaro.org>
Subject: [PATCH 6.6 499/502] usb: isp1760: wait for the TT clear in endpoint_disable
Date: Thu, 10 Dec 2026 14:40:47 +0100
Message-ID: <20261210134036.345289167@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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


