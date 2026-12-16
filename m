Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439295;
	b=xSTuWJ39OUs+HQz3h8to/r6rt2UGYt4Ojb4GQtdg/49ccgRM9VOJtyUwnREheAQeqUUY
	 Nulf+5QYmextYqp7x2a6lhSns0D2humPc4CcR5kysMLozX8f1ng84KPe6CMspyzoWz0Mz
	 P3CSlhludkZDzv7w9uds1mbmTZzGHjMzcw0H/zAnn+yayw8us8aaicGfpGQIXXwxyt8XK
	 It5Kx8/ej4QNA+nhW+h1hXq1CE9+rw6rWKZ6qeGhkwJ2pAN81QbHc/q0ZGeJ/ElEpxo4l
	 /oTRhoQBERnm7imutrFToS2iYysa4wDb2ijd6gl+Dhaf6ezNLNscdY/3tQdZ+kAyqSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439295;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pOjzTrn02xVsvLAJC/EsxM0oYp8Mq6yopPcwEggLjqg=;
	b=IiaWus8kr7wO7O47CLWEXoTe3fwNA7FRqHg9xFS6cOTr/AyZu9nU71+N/7lPWS6+/Y2j
	 2MOCzAz7hr6ph2C9n6XWGcUfEgb3j5as2R4dgdqVaISukbzGm1zpoRjvpmtnU/7IkeKq7
	 CORaWe2xVhYfK7d0nX56NzN9DIrYafsCFEn8xCOKl60S8MOQF19PyQf+LZIa6p89sRl1L
	 3mBHTPc+4Kb+dYPak99b6tiBCeWN7Ofaof05Uj/zIPAK9rX9WZ9nsnWRWUJCUKaS+Hejz
	 CYJmx6WyE7XAznc/pEcL9ig7xRKD4mveMueW2B82NjlPcB+2Y1l2PxQ0rW1/4aMZSYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fcMGnB9r;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499CB606A31D;
	Wed, 16 Dec 2026 16:41:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=fcMGnB9r
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B3511F00936;
	Wed, 16 Dec 2026 16:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439295;
	bh=pOjzTrn02xVsvLAJC/EsxM0oYp8Mq6yopPcwEggLjqg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fcMGnB9rs6vaI/7yaAF0r4VUFkZTp27vUue8U2UDQOWTWdODy0VB3vfgmq3eFSOud
	 CpxdV0MOxE+GY+nCufMEgJDsADEdjgI2Gtsi4sBQFIQD4Ipyg35n0DB+Gjg0d0vx3m
	 xLF0jwgoK4RM9hBHlpJVegtdpDVQJBcFsMAocmQs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Pecio <michal.pecio@gmail.com>,
	Alex Kononov <alex@albefly.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 6.18 647/986] usb: xhci: Demote isoch buffer overrun message to debug level
Date: Wed, 16 Dec 2026 15:48:26 +0100
Message-ID: <20261216145344.406249206@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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
@@ -2798,9 +2798,9 @@ static int handle_tx_event(struct xhci_h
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


