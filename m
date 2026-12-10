Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918023;
	b=2RUz5reTihnnyHbCrmGBiZTRtDovXTzVSSt1dh4O1Cj5yB3exmY0I5CqGJuR+X3ZNXmz
	 E1ODJ/q6s3JmNDIpZoddGOdpImjWL+UaEmF80xbmURXeZUkjV+fGkujYJgZjFOi0tR15s
	 YSxMVWNZPJ5Aa1ZvhGYeSMJLLfyvNLPlcHzXhszPsDx/kO0tuIFDQfwO2/IPaGXslOFMc
	 +ugcrN1id8yfv9vvvqaFaR15+Sr5SYJhZNaPFoE4GXZLUVhUWoQrydj3QwQsptMF//UtW
	 2Wny/8yZTv8l4tHFUAuqnlnBjZVQRpbWhjanG7TNHeIWNKygTyzwqojPMTh8Sc+i/6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918023;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Q+64oEEuUM0LGtIhVbYM2q3Vpm7BsM7eDy901lMTAD4=;
	b=QhXp1dYKFsGugEvglcCg/S/vUM9j/DyTb7LJyf5NcvoU1I4+jYtqcYNtYE0ucPZH0PVk
	 e2O7Jg1RlC+M7HzKet6PmkeFhKA6u6HHoleyBwEwv8LhIWCqVC8k7Yafuj9K/uwlauYn2
	 LdCrnDA8tsWLH3cDy9pjb6lO+t5Y7VG8NV6gC0UgZv59f+R5nhPnDJ1jR4qzYgsArePPK
	 SJXlpncj/JZ2oM6D5Zc5B1YKOFci5M57ArQbhIlqX4TKRykVGdsR//p6b774lewJnCe9u
	 DGvfIZ2CKIhggWj/m0VS0WuSTRVzn1ydkl0n0c9WDxpprAWf20YqR6EwX3uY0E/Gp5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dbcFeJhm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9A35606A31A;
	Thu, 10 Dec 2026 15:53:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dbcFeJhm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C8041F00A04;
	Thu, 10 Dec 2026 15:53:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918022;
	bh=Q+64oEEuUM0LGtIhVbYM2q3Vpm7BsM7eDy901lMTAD4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dbcFeJhm/zBymSPEqx1GklJzBX9AlvPSGaVDgs3eXKCYpgtipn+Z91fb96jgHDr/L
	 IxKaMAi1BcieQhe6t5qcn8lSMLs2BGGP5q+tmO9MM186RMnF6QzO7OzBHOJxiY7Hpb
	 8saK9iCelzKg5DZjpTVnc+JImbM+hoZI/XIXtHjQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Minas Harutyunyan <hminas@synopsys.com>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.1 435/443] usb: dwc2: wait for the TT clear in endpoint_disable
Date: Thu, 10 Dec 2026 14:40:38 +0100
Message-ID: <20261210134031.638381597@linuxfoundation.org>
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

commit 826d8fe80db5450d5f526d57f33eaf3111428cca upstream.

When a split transaction fails, dwc2_hc_handle_tt_clear() sets
qh->tt_buffer_dirty and calls usb_hub_clear_tt_buffer(). The hub driver
stores urb->ep in its list and hub_tt_work() hands it back to
_dwc2_hcd_clear_tt_buffer_complete() after the CLEAR_TT_BUFFER request to
the hub, which can take up to a second if the hub does not answer.

Nothing keeps the endpoint until then. dwc2_hcd_endpoint_disable() only
waits for the QTD list to drain and frees the QH. If the full or low
speed device is unplugged, usb_disconnect() goes on to free the
usb_device and its configurations, which hold the struct
usb_host_endpoint. The callback then reads ep->hcpriv from freed memory
and, if it is not NULL, clears a bit in whatever it points to. A change
of the configuration or altsetting only frees the QH, under a callback
which has loaded ep->hcpriv without the lock.

A device which contains a hub can provoke this: fail a transaction of
the downstream device, report its disconnection and hold back the answer
to CLEAR_TT_BUFFER.

The HCD has to wait, like ehci_endpoint_disable(),
xhci_endpoint_disable() and fotg210_endpoint_disable() do. hub_tt_work()
calls the callback for every entry, also if the request failed, and
hub_quiesce() flushes the work, so the wait ends.

Fixes: 7359d482eb4d ("staging: HCD files for the DWC2 driver")
Cc: stable <stable@kernel.org>
Cc: Minas Harutyunyan <hminas@synopsys.com>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261027-llm-usb-v1-19-b9751ddb9c7c@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc2/hcd.c |   15 +++++++++++++++
 1 file changed, 15 insertions(+)

--- a/drivers/usb/dwc2/hcd.c
+++ b/drivers/usb/dwc2/hcd.c
@@ -1993,6 +1993,21 @@ static int dwc2_hcd_endpoint_disable(str
 		}
 	}
 
+	/*
+	 * The hub driver still has a pointer to the endpoint. Wait until it
+	 * has called _dwc2_hcd_clear_tt_buffer_complete().
+	 */
+	while (qh->tt_buffer_dirty) {
+		spin_unlock_irqrestore(&hsotg->lock, flags);
+		msleep(20);
+		spin_lock_irqsave(&hsotg->lock, flags);
+		qh = ep->hcpriv;
+		if (!qh) {
+			rc = -EINVAL;
+			goto err;
+		}
+	}
+
 	dwc2_hcd_qh_unlink(hsotg, qh);
 
 	/* Free each QTD in the QH's QTD list */


