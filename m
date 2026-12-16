Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439132;
	b=5bjuvh0Up+vZF5NtxBgit/67D19qKhoSPblqVKuwKwcNXebMTQKImV+b7+nmUqokSORS
	 hZdqhoLk6ajQNHNiFT489oulW1UcVaMzPWxObU1sRxHLxEh14wHJIGZnIxOUhCquor2H7
	 V0GgfBhwWLsRm2LP2mDJcwqR6ltAen5Alq8CD324gvIbilIoUHk+P0XibDwLs7RerNcDw
	 5ZKwi+93vHI0lGAZbu2vwBgApmf+onNNLjD422KwVVCd7WradvqXLpYXLkZa0OeW94SJW
	 t0M9rTW0aiF0kRRqhFxV9Qhzsut6mEgPjU5/Bno0sFrmeZ26ftGHS4ttW5OWbJelaqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=t7A7pRZs7o8WFe62v2X/A1YMXqm9pXMml8s2Q9cJQ6k=;
	b=sFxCv2IZa2BQpf+mb71KAfmL98bu+8HvVE6wLYwEYFSAYAflZSbkwTGEAMz/ha2LbeLg
	 G8nDsPB3+Ai973L1TB6g15WofntPR0NGTpmDNELfoh4lJNgci3LgU7qDcYf2HWX40O3LH
	 baRyUytqL/OfLBhYjjb4EJBEPaEd+Ra/W8bIk3gKEx431EHpMQEWz+zSXObmr4Dq+Nh6W
	 p51Lb/iD7QF4yjmhchxq8KiwAjvhZKMHCnk3Puo0ZPOs8n++1UvxHN6gjReArQLLhB2Ae
	 o42LR2PGpPix4Qe2EW4SZ5Wmr41FQZiQZjxziro5eoiJ35sc64HDxfiTbgveGRLWy4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pjj1ZPCA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF05606A320;
	Wed, 16 Dec 2026 16:38:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pjj1ZPCA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C6261F01568;
	Wed, 16 Dec 2026 16:38:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439132;
	bh=t7A7pRZs7o8WFe62v2X/A1YMXqm9pXMml8s2Q9cJQ6k=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pjj1ZPCAyhZu5JRmj/ZRBXG7xshIVRkm09virYs8F2QCmdL3BxVOzKIiYXiRPh7AK
	 dEcIO5S9aYPVEV9zAbr5RN+KAls1xXztf1nKao8AlxkzyAU8YLXV8t824lfOssLYjf
	 O2Kt1wg7SnTMmr0ykh7II9fk/qg+37KzzeDEdfmA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haowen Tu <tuhaowen@uniontech.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.18 588/986] USB: serial: f81232: drain work on failed open
Date: Wed, 16 Dec 2026 15:47:27 +0100
Message-ID: <20261216145343.000115005@linuxfoundation.org>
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

From: Haowen Tu <tuhaowen@uniontech.com>

commit d091d9a05f78af9332785f1767467a0a88d24233 upstream.

The interrupt URB is submitted before usb_serial_generic_open() starts
the bulk read URBs. A modem-status notification can therefore queue
interrupt_work before a bulk read submission fails. A bulk read that
completes before a later submission fails can also queue lsr_work.

The error path kills the interrupt URB but does not drain either work
item. The tty port is not initialized after a failed open, so the close
callback, which normally flushes this work, is not called. If the device
is then disconnected, the work can outlive the port private data it uses.

Flush both work items after killing the interrupt URB. The generic open
error path has already killed any submitted bulk read URBs, so neither
source can queue more work at this point.

Fixes: 87fe5adcd8de ("USB: f81232: implement read IIR/MSR with endpoint")
Signed-off-by: Haowen Tu <tuhaowen@uniontech.com>
Cc: stable@vger.kernel.org	# 4.1
Signed-off-by: Johan Hovold <johan@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/serial/f81232.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/usb/serial/f81232.c
+++ b/drivers/usb/serial/f81232.c
@@ -698,6 +698,7 @@ static int f81232_tiocmset(struct tty_st
 
 static int f81232_open(struct tty_struct *tty, struct usb_serial_port *port)
 {
+	struct f81232_private *priv = usb_get_serial_port_data(port);
 	int result;
 
 	result = f81232_port_enable(port);
@@ -718,6 +719,8 @@ static int f81232_open(struct tty_struct
 	result = usb_serial_generic_open(tty, port);
 	if (result) {
 		usb_kill_urb(port->interrupt_in_urb);
+		flush_work(&priv->interrupt_work);
+		flush_work(&priv->lsr_work);
 		return result;
 	}
 


