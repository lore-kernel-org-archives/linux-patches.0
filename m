Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445253;
	b=5IWEKJ/18WE0xEn9mMTKenaQmL46IZ00Z8vHcDB4x+CqjEzHG5m1iKQO9JFNCFxMAFCI
	 sxtiHPJ28u1qQsNSNyitpqKf41L1fcYOyTDId6oXZpHp3GlLCbppxTm6T6jsPVgfAU96Y
	 upqaQCb0K25hF489a9oCanulfJXYxIoMCHGfgTPWcehzne9Fp4WYY41XtTHtuZnS2EV5A
	 tgSPSs9kgSYPxha1RPBBtbwrhDef/AsoazaOUc7E5DFlqn5e/ukMXrSudOqgaKzOhphaO
	 8PQaxCyqFmy6JeKW4Ja53b/MJgzJN0zMM9mD3O2GyPFjeIKZqaOkMVXUFQJiXaK7vRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445253;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=MPwKqNJe60st5IvrvKcV27z1lgyglpOiP4/o5USFmf4=;
	b=25xiJ72aIreC5Io6hqcO+p56GryYp5/tTrf3MoDVGp6p79qgWDe4rn/PwBbs9gUvXtm1
	 QzViPwghIzFRJO9cIZhO7mYljdhqGyYwU80cL9CHvyvYkpYmuZYGbAios8IVWs1y9WGDB
	 LyKneKEx+58uiBbuEaAje/jg7KaeP00LjLi6BycdlRY32eqRRQig8mddAuSTePZ/+2xIi
	 1upsYt3Ao8hnzojyVgQysFmZTKwzHjUEiNTcYmeS2eygzrFhJbVpuN9kN2GigI0uXE6E4
	 3Z/pgDqwlr80aUCaNfXh91pN1uoY/H76YN3N5WtX9SjVxJfquX4Hwl4Lx3Fln7PVdTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U9I1ZzXT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25B9B606A31D;
	Wed, 16 Dec 2026 18:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=U9I1ZzXT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7956A1F00936;
	Wed, 16 Dec 2026 18:20:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445253;
	bh=MPwKqNJe60st5IvrvKcV27z1lgyglpOiP4/o5USFmf4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=U9I1ZzXTCXL1jJV4PHiu9OztETY2apxzWKz0t1M881Mq+dHOepdKzZp5f1Y60lHGp
	 KhyQQ5PSxaaQZ8B1mCsL9RzfMXG5s/JUSL0J1AF2MUG1bns1Ny1GwXR9Lh67MOxjcA
	 K/P4DGZYN3ztk+oNwKjJGv4M0qebmXHk54pRSt4Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haowen Tu <tuhaowen@uniontech.com>,
	Johan Hovold <johan@kernel.org>
Subject: [PATCH 6.1 393/540] USB: serial: f81232: drain work on failed open
Date: Wed, 16 Dec 2026 15:50:50 +0100
Message-ID: <20261216145257.153586601@linuxfoundation.org>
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
 


