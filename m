Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911646;
	b=EOvUBk/w3TF7TZGW31+Pg+GvCr5hCwKY8vg3Zen4dNRR/oD3WechxcVwMdh/fbS/FSKp
	 1zeYEpWm1A8fK00BfdLJwgRHFBMj6uxljxo9OU3xFOenDp2xljQZgkqndsb+65O6FeER9
	 CSlSzpLDb72oSg8HH6ta+6DJuDUZIINkWrq2iBZ61TeFkpuownrzPhPqK4oqHJlJbz717
	 7i6/WE5BNuvE1zGrjjaRwDsGH9fZq1gB0nxvmi8mEY4WMheafCVbtwFHr2uADEwbvFC0D
	 XpztjiVQGoviAY+R+7kFPbAbWrWVNx0sTATwrzGvRvOE1VIxTVa3pYViZFLCqjnteQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911646;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=rV4E6YEPjfdWUwvhynuRZAIS98HvQTWGLaqzxOenQUE=;
	b=TrnP5Z6qWP2+KsBIbon9Lixoq52+RvKCBHu1lALw/1otj6Qdm7MGFum4fLcjYIc/MLog
	 oZQqM5Ot4Jx2zG/iLSRZWlInYVyoIo83OLFwtblSvAgM2yR2fDvcsMuNOG0S1rntsU0o/
	 mh18Anc0ZUHFe/vCgXq5uoe6bkegs2LMvG/TkFkgbMXog2ULu9beMM124OwklZ9riRL/5
	 d/xtc31F5+pJU2GNh3TlJ7+U3X1dsysvkfEdlv1WRNDiq+eHKFhaoLqHdSrZG1scv7FTT
	 mHMxPTJ+PMKsUcjHfgXMWzw3e9P/TUgoDYFfL2oe9mYZDa2j2aTUoTUWXG0PaFYo1TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eedjM7KJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7633606A31D;
	Thu, 10 Dec 2026 14:07:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eedjM7KJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30E901F00936;
	Thu, 10 Dec 2026 14:07:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911646;
	bh=rV4E6YEPjfdWUwvhynuRZAIS98HvQTWGLaqzxOenQUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eedjM7KJ1PnGVmzVKx0XF+UVJTUtH+m6zUp0Xa1z2BcvXsQdf8hrThKSoSVGB57P+
	 ye7/z4LyvMYznTHn5kCSJtFGOSMlPBjhl+XbwyrzsY0nTJbyqTQF7gQMGg/vGBoGOW
	 GgRAe33Suxizb9wUWxv8T9Y6iRedI351N/N8+ouE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+9f57c1b2792029198fcf@syzkaller.appspotmail.com,
	stable@kernel.org,
	Ruslan Valiyev <linuxoid@gmail.com>,
	Tony Lindgren <tony.lindgren@linux.intel.com>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 034/588] serial: core: fix NULL pointer dereference in serial_core_unregister_port()
Date: Thu, 10 Dec 2026 14:31:46 +0100
Message-ID: <20261210134032.888397898@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Ruslan Valiyev <linuxoid@gmail.com>

commit 499485a67fbacf4d9afbdb43522388c64f853428 upstream.

port->port_dev is NULL when no port device is installed: it is cleared
on teardown, and never set if registration failed before
serial_core_port_device_add().  serial_core_unregister_port() passes it
straight to serial_core_get_ctrl_dev(), which dereferences it:

  KASAN: null-ptr-deref in range [0x0000000000000040-0x0000000000000047]
  RIP: serial_core_unregister_port
  Call Trace:
   serial8250_unregister_port
   serial8250_remove
   unbind_store

Return early when there is no port device, and read port->port_dev
under port_mutex.

Also clear port->port_dev on the serial_core_register_port() error
path, where the port device has already been removed.

Fixes: 84a9582fd203 ("serial: core: Start managing serial controllers to enable runtime PM")
Reported-by: syzbot+9f57c1b2792029198fcf@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=9f57c1b2792029198fcf
Cc: stable@kernel.org
Assisted-by: Claude:claude-opus-5
Assisted-by: Codex:gpt-5.6-sol
Signed-off-by: Ruslan Valiyev <linuxoid@gmail.com>
Link: https://syzkaller.appspot.com/bug?extid=9f57c1b2792029198fcf
Link: https://lore.kernel.org/all/20260826073237.1377668-1-linuxoid@gmail.com/
Reviewed-by: Tony Lindgren <tony.lindgren@linux.intel.com>
Link: https://patch.msgid.link/20260826084654.1392851-1-linuxoid@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
[ adapted to 6.18.y: release the explicit port_mutex on early return ]
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/tty/serial/serial_core.c | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/drivers/tty/serial/serial_core.c b/drivers/tty/serial/serial_core.c
index ae42a067f20da..8847ebdcca2c3 100644
--- a/drivers/tty/serial/serial_core.c
+++ b/drivers/tty/serial/serial_core.c
@@ -3380,6 +3380,7 @@ int serial_core_register_port(struct uart_driver *drv, struct uart_port *port)
 
 err_unregister_port_dev:
 	serial_base_port_device_remove(port->port_dev);
+	port->port_dev = NULL;
 
 err_unregister_ctrl_dev:
 	serial_base_ctrl_device_remove(new_ctrl_dev);
@@ -3394,12 +3395,26 @@ int serial_core_register_port(struct uart_driver *drv, struct uart_port *port)
 void serial_core_unregister_port(struct uart_driver *drv, struct uart_port *port)
 {
 	struct device *phys_dev = port->dev;
-	struct serial_port_device *port_dev = port->port_dev;
-	struct serial_ctrl_device *ctrl_dev = serial_core_get_ctrl_dev(port_dev);
+	struct serial_port_device *port_dev;
+	struct serial_ctrl_device *ctrl_dev;
 	int ctrl_id = port->ctrl_id;
 
 	mutex_lock(&port_mutex);
 
+	/*
+	 * A NULL port device means there is no registered port device to
+	 * remove: serial_core_remove_one_port() clears port_dev on
+	 * teardown, and it is never set if registration failed before
+	 * serial_core_port_device_add().
+	 */
+	port_dev = port->port_dev;
+	if (!port_dev) {
+		mutex_unlock(&port_mutex);
+		return;
+	}
+
+	ctrl_dev = serial_core_get_ctrl_dev(port_dev);
+
 	port->flags |= UPF_DEAD;
 
 	serial_core_remove_one_port(drv, port);
-- 
2.53.0



