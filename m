Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441852;
	b=5HxZ87pdot/q7R7HJGm7Km/xRuCnnv61pU6wRuujLMDhQrbAwmwtwvLV9b0OKWjj6O6b
	 b/DUlvdfct7d5fNYgPrF5uMgQoXQHNrkgTgmgEink0d5hE7jgyoStS6FiB3x49C5B2ZNh
	 oVvhfv/FhJtWhTa52E7ywoBhXywA6TBROk3yCfSggQjjXYhMtUNB03Tg/pNLqJw8zI8QH
	 sIBaFKwGcw/8nH36d/hLUm2LCntDlR1lFxgqpqR3nrMIxX09fSOLK57q3TCJ1bTbaHgKd
	 R8AEm6yLMKR8YPeF51VN/c6h8sdJofrwQlfrs9L+bkSg2iUTd0unpSORh1QriZ0fJ8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441852;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mRooRa/ikwUWPxi6tQDbz/RHiUH5/06z/WRqvNHqNq8=;
	b=3/LcEEO93Pzijt2ok7GX64/5kOF/0AFWtvl+GSiHSXP2JRsmEBfyjDfug4HajY4x1XBr
	 7iF/Sp+KC1yhFozjL4uKh0z7JaY9vKv0eHgkbq984ll4hdyUuA1F7GjhU4kVGPYxfqLus
	 /QT0YtqaZgz1O4ntBs0FwQsp9tmO1JkQ/YqjfHGsKvhxHKxj2A9NfkPhooz6U1oiYzl+c
	 KBVfs3x6BX1YJOPd0MrZR3dZCIG9VWtZlW7Sij0rru570wgRYAydSBXCG3SssMVljNmhu
	 c2RU0auZ0UEu/M0LxeTXyXkt6Xi6IPPDDiDUpC5yuIh0BXXk84nIrigZKbWNbC3wAew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j5Z2CtkE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CE33606A31D;
	Wed, 16 Dec 2026 17:24:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=j5Z2CtkE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 731781F01562;
	Wed, 16 Dec 2026 17:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441852;
	bh=mRooRa/ikwUWPxi6tQDbz/RHiUH5/06z/WRqvNHqNq8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=j5Z2CtkEx+iF6D8YLOaxQL0Z8ZFb+Dka2HSyxDMipmRQnYghRBAIJT5uFFjr+PE2h
	 gW3+BOmpktDI00jXf72bVDa/QcBz7pfggVsXflstO83j+eWOGCQEoIbtgOC/8FRENi
	 KkbNIBiNf1RZeKnJTJAo6OetZDFiK2t9JmkWWpjo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Pecio <michal.pecio@gmail.com>,
	Alex Kononov <alex@albefly.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 6.12 572/747] usb: xhci: Demote isoch buffer overrun message to debug level
Date: Wed, 16 Dec 2026 15:50:42 +0100
Message-ID: <20261216145321.134123838@linuxfoundation.org>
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
@@ -2811,9 +2811,9 @@ static int handle_tx_event(struct xhci_h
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


