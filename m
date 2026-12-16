Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440137;
	b=JXC251iQszAiReULHvFTdFA2jczwHKX4Vfei5c9gvMI9/QZHWLochkcAgtjIPj8KHqyF
	 InBL4BRIMRj6/Wn2I9yEfGj2Pyor2EFfqzcPMv4/xp5NtbnN5Arzhd7sAdN7wHHzXCR+4
	 NWecOHj5MS9BLqzhdC7EO1+QsWfWmq/GgOS11S9c1kLXnRowJnLufyLNMhlVJzOEKaXvL
	 puWtuLdirhjtFk9v9H7nnrN0yngqUp5v4vR2uGWKBl2rOlKN+t8AS+zX7KK4+JmyaBWmG
	 B6W0pqludxqjNdk5dsWPHkqH5AuVYF3khJhpYO/wDyYB/7ZxAwl4ZdKzspMmI4r1GtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440137;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5r9WHkblaOSSwyJTqkN4NlnhOCbuDpKeRzvX4NX8c9w=;
	b=VFERsegEPVq/6hW7RgJluLyUoZycBWw1VeFiffNYB2XDVBx59hMiV4ztpaVCNocv/EjN
	 /A5VyYMxDqFqhHoAuFvI7eayx7JswBRZS3lH7ym3q26cToac4h71I7F6y6z2JM/bk1FQe
	 2us6IFeJ2UsZqceG4i5Xso+G2ZuJK2L7C6GbHNPL5HmEXJx12xAzdMimlMJDbwj3B7yGu
	 H7bNzXTHjRzAhbMV7ORjzS/RF4L6aE7ApHxoQSCmAcO2/dKcR6uTabovRikxSYeKgi4gO
	 3bFOQMnkB14ppqStDGRxIhzkospFAMo1DTOhcTpt6fssWd5hxaQV0aFAQOq4E3QV7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KkR409rc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C0C4606A333;
	Wed, 16 Dec 2026 16:55:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KkR409rc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8F9CA1F01569;
	Wed, 16 Dec 2026 16:55:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797440137;
	bh=5r9WHkblaOSSwyJTqkN4NlnhOCbuDpKeRzvX4NX8c9w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KkR409rc/+agV/lEi/LrAqjioKPBFmspCUZbBV+t7wobmSXtBlAHdlKR8Sf7OHUF5
	 dfJ0ekFErYr0fruweQVa/jIujC3o64F9vJyuNny9fwLMrj6ncyVMdQTuPUpLvIviqV
	 foVj7dqbYR4auGv0Pspjpw8DP0qbXl1DIbQmJ38s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Xu Rao <raoxu@uniontech.com>,
	Mathias Nyman <mathias.nyman@linux.intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 945/986] xhci: prevent endpoint recovery after roothub disconnect
Date: Wed, 16 Dec 2026 15:53:24 +0100
Message-ID: <20261216145351.634705509@linuxfoundation.org>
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

From: Mathias Nyman <mathias.nyman@linux.intel.com>

[ Upstream commit 042aad8d0db6607ac9789fc43b6221909bd6a3bc ]

Prevent transfer retry and endpoint recovery if the device or its parent
disconnected from the roothub. Just like link error case.

There is a suspicion some xHC controllers may stop processing endpoint
related commands after the last USB device disconnects from the host.

Disconnect often causes transaction errors, xhci driver tries to (soft)
reset and restart the endpoint to recover it.
Hub driver again will cancel all pending URBs once disconnect is detected,
stopping the endpoint right after (soft) reset restarted it.
xHC controller sometimes fail to complete the stop endpoint command,
leading to driver timing out, and tearing down xhci

Prevent extra endpoint (soft) reset after xhci driver is aware of the
parent roothub port disconnect.

Tested-by: Xu Rao <raoxu@uniontech.com>
Signed-off-by: Mathias Nyman <mathias.nyman@linux.intel.com>
Link: https://patch.msgid.link/20260806142113.2436238-5-mathias.nyman@linux.intel.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Stable-dep-of: 3a8ea89f0189 ("xhci: fix NULL pointer dereference of rhub_port in xhci_urb_enqueue()")
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/host/xhci-ring.c |   12 ++++++++----
 drivers/usb/host/xhci.h      |    1 +
 2 files changed, 9 insertions(+), 4 deletions(-)

--- a/drivers/usb/host/xhci-ring.c
+++ b/drivers/usb/host/xhci-ring.c
@@ -1001,14 +1001,16 @@ static int xhci_handle_halted_endpoint(s
 				struct xhci_td *td,
 				enum xhci_ep_reset_type reset_type)
 {
+	struct xhci_port *rhub_port = ep->vdev->rhub_port;
 	unsigned int slot_id = ep->vdev->slot_id;
 	int err;
 
 	/*
-	 * Avoid resetting endpoint if link is inactive. Can cause host hang.
-	 * Device will be reset soon to recover the link so don't do anything
+	 * Avoid resetting endpoint if link is inactive or device disonnected.
+	 * Can cause host hang.
+	 * Device will be reset to recover an inactive link, so don't do anything
 	 */
-	if (ep->vdev->rhub_port->link_inactive)
+	if (rhub_port->link_inactive || !rhub_port->connected)
 		return -ENODEV;
 
 	/* add td to cancelled list and let reset ep handler take care of it */
@@ -2068,8 +2070,10 @@ static void handle_port_status(struct xh
 	 * Tag broken links to avoid retries while hub driver sorts it out.
 	 * Link status is not relible while port is in reset.
 	 */
-	if (!(portsc & PORT_RESET))
+	if (!(portsc & PORT_RESET)) {
 		port->link_inactive = (pls == XDEV_INACTIVE);
+		port->connected = !!(portsc & PORT_CONNECT);
+	}
 
 	if ((portsc & PORT_PLC) && (portsc & PORT_PLS_MASK) == XDEV_RESUME) {
 		xhci_dbg(xhci, "port resume event for port %d\n", port_id);
--- a/drivers/usb/host/xhci.h
+++ b/drivers/usb/host/xhci.h
@@ -1463,6 +1463,7 @@ struct xhci_port {
 	struct xhci_hub		*rhub;
 	struct xhci_port_cap	*port_cap;
 	unsigned int		link_inactive:1;
+	unsigned int		connected:1;
 	unsigned int		lpm_incapable:1;
 	unsigned long		resume_timestamp;
 	bool			rexit_active;


