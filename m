Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915336;
	b=Jdx8lUpqLxkDSiGQgmLMGJu7IukEC2QcD9ZbeRkA8xetGgT+ejpPSiYaI/v+aleJVUCp
	 IBumQuL6In/HPks2g+BtjBkYn8ryRkSlW8LQAb9k2Or061BJBI7835Yk+WAJgyP30A5ui
	 0V5zLDX1bITUiktMWcHKJ0EvZVq44wH1jH/Ms5g2uDuDwfmVXxg19rjdYj9T5Dr9UMCw/
	 rP01MA0zqPBSZeZDMp6likoaJaGg6JrJDv70VK+rLrGNIdkMSvTkZEiaexy9A54VqOi0w
	 GHMAfNZhH4H3HPImkenqvnbQHpZNXFZRuuK+PKnpduYnRKGWKM6RNuUx3NcVIrYQi8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915336;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/7ghtNYMIOjDND1eGNCVKGvdEZpIniHF6zzBquzbCP8=;
	b=RFx9JjjQWOu/S4SAU/FT1b5OjjVIfTWjBihLxRgj4g2QME8h2JzvCTcTZUx42fs4XSjE
	 ez2D+ObkL4aSM1FQujWQ45hbJXT4p9syREwk1ia8rQ/76OGBVYD5jy1Kk3Dpzyarwzc0m
	 Zh/vFz4tL4z6ZSr/waY8UyClW0UNwYo6GhqA3Fn/A82UEl73+X1aj/EHoJ+tP82LgSxZT
	 BGEyuDQrawEFQhRSvxZ4xHy+GrWwin9faNjLdZG3uWFnkzNymB8cZ0Z+3g5zCNTUakbns
	 H9USNsNN0PlYicZGYZCucM3mVrAZ30tcMi668Xdm6dbQMSIWpUBF08x6Fq0TUVya5mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ahunaQKi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9907F606A31A;
	Thu, 10 Dec 2026 15:08:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ahunaQKi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD0C41F0092B;
	Thu, 10 Dec 2026 15:08:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915336;
	bh=/7ghtNYMIOjDND1eGNCVKGvdEZpIniHF6zzBquzbCP8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ahunaQKi4JOvheu9G9DZtRd7MdgTlNQcI4oHyM6AluLc9n6pmT+nnyopbJO8irfWs
	 1uDVlEe9kBMFr8BieVkdZZobX1zKOShOsjhcTZF3G8Iht5H+yfAMwZc5NGblH4qQPH
	 onKjQSTX8+WdkuJ6cpx/PR2jxO7ZROh7xcGUpAoY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Rui Miguel Silva <rui.silva@linaro.org>
Subject: [PATCH 6.12 586/592] usb: isp1760: wait for the TT clear in endpoint_disable
Date: Thu, 10 Dec 2026 14:40:57 +0100
Message-ID: <20261210134046.996104094@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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


