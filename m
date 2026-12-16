Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445366;
	b=KasaRGws+uZWy6RHkJLQKT+gKlh6ELdfYaMtBe4eBEviC1+dF1t7Fu6MXWWu5gqTfIBt
	 YcbT82Cf3fdxE2fL8s2TYb27wkwxXO2c+NbxyMSN68ZxE7J/uuhR+phvLBdjD0f6dsNo8
	 IaQUmPPDtiNsCblYTJJzEVwOkQo6qcn8Rm17yLlGHSmBpvN8pITrDrbVwX45PJ0aVtgR2
	 l3YICyWlzrRqmPWE2gtiJFOQQm6vqKhUQy90S9b58IfKC3zQEP1gFroe/TLPOT+f63d51
	 sXECe64XEDqKqx8/g37TjmVIpFfJWgcNpw5SNqRwSzFIZxS1llD6jzjFr/7AjdpI4Rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=DB5qgJB7/Wl6O/AxCo9Zu+qayCIhttv29JRvRq02P6Y=;
	b=u913cWA8CdYELuMOqMp2pEsl87h8Hs4lyLlXTswWXAt7hnJy8sF4sUvPCR/sykf4MC4+
	 vNr8rzTNHZlcLvE67Hwb9V1A0lIJc9VHovxsYl9ZAR0Ch7gBu3rMt+OrogMM/n7X4P+0N
	 zl8xd52jhBqyEYPbFZGeqr9uhYlp2zvplOMlPsXFc+4MT76VYiriZ3+dMH09ti6k9eGft
	 roygoTIHXexJpRRmtziSkSgfBIHC2zq5sR7LEWcwZSj7bLnqpSxre7ArUA+10icjczYFO
	 m76me174SJj6W1jpAbnqeUVk0oQkbwIjFQ3GJW/idm9nBczi8Cm4fanZAIf3nItAg7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qj5ARIdB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 990B1606A326;
	Wed, 16 Dec 2026 18:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Qj5ARIdB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB5081F00936;
	Wed, 16 Dec 2026 18:22:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445366;
	bh=DB5qgJB7/Wl6O/AxCo9Zu+qayCIhttv29JRvRq02P6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Qj5ARIdBZV1b3DxvVKlH5S/p/EfAvffGHHUGchuedsTPnXQygQTfrj+r2zTtmMyfK
	 zm4Utyinxb7ZCgYvDCUm+u1WOLLfFKfPcYzkZLYRkq9MdJOBQ1UNIfOXlQYG1sLXv3
	 NBYiBmkjQvz5uraxC/T6Fq8BdcfOsVejYTJAab4w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Pecio <michal.pecio@gmail.com>,
	Alex Kononov <alex@albefly.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 6.1 434/540] usb: xhci: Demote isoch buffer overrun message to debug level
Date: Wed, 16 Dec 2026 15:51:31 +0100
Message-ID: <20261216145258.287758519@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

From: Alex Kononov <alex@albefly.com>

commit dfc1860a283ceb44abe1a2b7b98a3047dad5bc0e upstream.

An isochronous Buffer Overrun event means the device sent more
data than the TD could hold.
This is triggered by the device, not by a driver bug, and the
error is already reported to the class driver as
-EOVERFLOW in iso_frame_desc[].status.

Logging it with xhci_warn() can flood the kernel log.
A USB S/PDIF adapter (262a:9123) whose S/PDIF input loses its
signal produces this event on nearly every microframe,
about 7,200 messages per second, keeping systemd-journald
busy at 100% of a CPU.

Use xhci_dbg() like the other device-triggerable completion codes.

[mn: remove the "WARN" part of the debug message as well]

Cc: stable@vger.kernel.org
Suggested-by: Michal Pecio <michal.pecio@gmail.com>
Signed-off-by: Alex Kononov <alex@albefly.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20261127121755.281420-9-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/xhci-ring.c |    6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -2805,9 +2805,9 @@ static int handle_tx_event(struct xhci_h
 			  slot_id, ep_index);
 		break;
 	case COMP_ISOCH_BUFFER_OVERRUN:
-		xhci_warn(xhci,
-			  "WARN: buffer overrun event for slot %u ep %u on endpoint",
-			  slot_id, ep_index);
+		xhci_dbg(xhci,
+			 "buffer overrun event for slot %u ep %u on endpoint",
+			 slot_id, ep_index);
 		break;
 	case COMP_RING_UNDERRUN:
 		/*


