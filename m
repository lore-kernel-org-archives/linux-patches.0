Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435610;
	b=4KUO/S44RVv6gWVagRGIbvoiTtW31R/PstSSCtM1NnD9P4/OO92Mn2Ic2lKOiGpkoSv1
	 BKpfLX7f3VjLyKVbIWbsgwC1ofsnJ04jnsjK2wPQMt5WCCrzI8jcUQCqVJ44Vc0KAFW1d
	 es4tngPXYCy4n7nuzAUICiaz3P8lspESXhAA+38X6oYMxG9HBZ8q1PGe/es5lMxuFnlzD
	 9+ObPlb4EtRdemJr6eKIbhr8Ts9VYgxQ5f4jqA2Prz6PeMxleLHjIaRDSAjPoAenk04KY
	 HhvrlYyxSsM4B4giocFLqgHs7ga9bdjbSs7sg7nLwbCGxJcjAb53a02DdP1ksXQq3JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435610;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gmJ7hlBIamU9tYhqI85SwOJ7NnQWzgRK7PaqrIjkogQ=;
	b=HNeE/j6+uszbDni/Nlx0QUf3sk1Gyr1zRAJxGsU45pQhQ0JZjcYbXyL6XyJRJUAkAmNh
	 LLlZJ8GiHdlKpca9zlVkll6/hLjo2iS3/AQVeWGsHwBc3bePVQZQ4hSoN2kMDBwXPQ5HT
	 ADd4C+nq34Or+yWb6iysDv9GKEXwfYVgCC+JShSXLu9Hp4g+Rw+g+mjUHJZCbB1GqcrN/
	 7Ops69yF9UI2nxpoju1TC8TFeYtOwsW9BtxGTAZpRUriJFKajrLtfP+luPw13jFFoXDJs
	 EFQ1+w3A6yQsoPeULDX1ukBZmA1Mcr8P9yrnHIv/Zy6NknHHLklEI81zO4Ctp4L063A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0EwG3zz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63DDC606A31D;
	Wed, 16 Dec 2026 15:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=0EwG3zz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B10571F00936;
	Wed, 16 Dec 2026 15:40:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435610;
	bh=gmJ7hlBIamU9tYhqI85SwOJ7NnQWzgRK7PaqrIjkogQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=0EwG3zz+AwBZts8rKYcYCyzEQVB4gX4CAvgxYem5Nid4dYBKtwBl7DU2ttW63I9gL
	 JqFP3jjUF1mb1nERu44lGd3oXEF6Mh3AhZDvOS+30l5UOHOy7THXzgd5gPtcY8hgp3
	 qo2S2PZGzDSI71mP8QdJYCaaODH9R+e4XDuEIUS8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michal Pecio <michal.pecio@gmail.com>,
	Alex Kononov <alex@albefly.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>
Subject: [PATCH 7.3 0761/1124] usb: xhci: Demote isoch buffer overrun message to debug level
Date: Wed, 16 Dec 2026 15:48:22 +0100
Message-ID: <20261216145401.859326395@linuxfoundation.org>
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
@@ -2793,9 +2793,9 @@ static int handle_tx_event(struct xhci_h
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


