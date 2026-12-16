Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443837;
	b=a6s+ctOMvZ5JNvbxNIj9Ln1z3rE+r+tRRM4c9bIwM5TtObgaQ+hb/Nwhn0iVA3rdyXcm
	 PGRHRJPYsgLPlrbfhCs8qEFGZyLf+LCdr+H4o3AfJnPj7mq63dYeB4RFvKhl36teaFAJ9
	 1fS7lD+RT0tQIsS0f0YtlHu0ow3iGSDQbnFZuLYU3l6BSDiP8GUqCSY7NwoKLhBYRqu9b
	 AY7Kl7SYA+X4riks62mRrSZXEpVnFg0SzShutgFV2c7ZBnv/X1mRXqURSO8hpy+QHKL9p
	 m6r6yrmOXAEfF5bc1rcBRVxaD8/gSaxOnHr25UUjXbEddcgdjoTLROBb1tFkO9ncJhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443837;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/fbPyfzEIlbOa/DmrvseUxlS3eoerzlR9Uk6nsTLiME=;
	b=N6Qpwk3mjQlaBCpxpArr73v1i9OUp0TNzLZoOW6768iwqmZQxRGgHFUGqUVSbtnlDOrG
	 b8zmXIqm65g8XnadHSQA6vBV3Z9uIz9EI/+sx+83plE+fyUHtAdGhesnKmDDHNS0heQpY
	 Sn6eCP8KhF/FVeU4dm3GJ9Z1kbQUK7oSXpgNGlovICNYRcT75eq1ghsjLwgaooOHM8Fai
	 aEqhOPMFF4O+5bFI23ehvQOUlqoBUuPecaE4rKrP09NaG9g13KtGEXk7Pkx5xhc6nvsXG
	 zcMymTKA02TvZxmOKfsYGUrHTrOOv934gOPSMoSzZjvcfdDHvPTRk+gHhHqWViYuLXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="bh/X+Yas";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 735E6606A682;
	Wed, 16 Dec 2026 17:57:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bh/X+Yas
Received: by smtp.kernel.org (Postfix) with ESMTPSA id ABEA21F01568;
	Wed, 16 Dec 2026 17:57:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443837;
	bh=/fbPyfzEIlbOa/DmrvseUxlS3eoerzlR9Uk6nsTLiME=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bh/X+YasBMdm9OMGAaP3bd649VcBBCTXTEAUjuXmxCjvvAiAbBmsxdXm7/vC2F9iT
	 p5Gz1+//rDB02CzE+lSH78aU9OH1Sx0mHaWKYPYeE0K+Cpk7Ks/YGuSgWj1giZgWB4
	 pVlq+jmSCYxIuzJzkFS0eDQEFFyy4aug0zVaoMsc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Pecio <michal.pecio@gmail.com>,
	Alex Kononov <alex@albefly.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 6.6 490/631] usb: xhci: Demote isoch buffer overrun message to debug level
Date: Wed, 16 Dec 2026 15:51:06 +0100
Message-ID: <20261216145307.117051640@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -2827,9 +2827,9 @@ static int handle_tx_event(struct xhci_h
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


