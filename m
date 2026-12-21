Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869538;
	b=rVidMRCzF05c89/ScTLPY7/nHS3//fh/niWJQ2RrI+43DucgT/UBw5iGg0Sk29O+tLj7
	 CldPAoxmZJ22/ooRtlqwCY8wE04epEKMLBhE7VCmD0hAs9AwJvnLHizCy2HrVk1MgKgVF
	 D57wV5NybCHo91Gcx/inMHafEAr91OySwwHsM+HZcOKhQj76ALb10x+Y8Vs/wwnZsNo9n
	 voTwdL+axGKHMCQ3ppT50XKwhXA0DfIqkOXrLaRLx2c7NSJUi5mvUzVZvZVXdsKYGzV19
	 t1rxOmOus2sHiTEWqSbjw6EGG6qD0E65SfdhwS/d4Aeg1JoR8wj+vxAe4v0ilgePAVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869538;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fOSH9tbIIHOGYSItidMNUSOZoYZf+ayuybMLK9c/UkM=;
	b=3o0YsEdffxVaamgT2gDqNPnN+XNZk5eXOBjzdNgRbtFwWyJEhZ8PCPJN/GQEYgWdWXwm
	 xwKMkrRDFktQVdpJPqO9yGNUE1nLEYGF9YObB4Whbskyh661fmka9h6ztjLoXUBHdfnGE
	 763odLkFRMijx7cWBU5Az9Bmq2VwnTiEU+suzkLqI+Gb3XOBVY3pyoFEFyJvreImCYJy/
	 3xkAhyYt10CMO6qUG/vXaFfD3Prp7qlBFeEhrSIE5B3Jk+bHU9YZDGX+Vj0x06gE/z6jB
	 cSfyI2/1zUCnUB61xJvOEsnCj0qJRUuq76A8x27bW5R+SCkE/YgQVpp67Nmy5koe+KA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qfJLa4i1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B998606A31A;
	Mon, 21 Dec 2026 16:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qfJLa4i1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD0801F000DA;
	Mon, 21 Dec 2026 16:12:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869538;
	bh=fOSH9tbIIHOGYSItidMNUSOZoYZf+ayuybMLK9c/UkM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qfJLa4i1DV2chqpfmfOQCY9kGBAbwMooUQMgYarXSMpPvXECqVTezvY7/yWHGQrwK
	 RTAxUUs7y6CESYHVszb54UX9fygBvLO1bwhaxSP5i+UO9hv3Yqz5VfXwFSosM5FuBP
	 nisLmJ/QRyNcomWh2PkKUGaO/XBIyskPPESHWgls=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Sally Haj <sallysocial-int@yahoo.com>,
	Andi Shyti <andi.shyti@kernel.org>,
	Diederik de Haas <diederik@cknow-tech.com>
Subject: [PATCH 6.18 074/336] i2c: rk3x: Do not sleep in atomic polling transfers
Date: Mon, 21 Dec 2026 16:50:15 +0100
Message-ID: <20261221155105.048939016@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Sebastian Reichel <sebastian.reichel@collabora.com>

commit 92a20818cdded215818b20363f6b1b74b21ae00c upstream.

On the RK3576 Sige5 during shutdown the following trace appears on
kernels with multi-core support and lockdep enabled:

[  167.961946] WARNING: kernel/irq_work.c:296 at irq_work_sync
...
[  167.963902] Hardware name: ArmSoM Sige5 (DT)
...
[  167.972228] Call trace:
[  167.972445]  irq_work_sync+0xe8/0xf8 (P)
[  167.972796]  disable_irq+0x44/0x60
[  167.973101]  rk3x_i2c_xfer_common.isra.0+0x254/0x708
[  167.973544]  rk3x_i2c_xfer_polling+0x20/0xa0
[  167.973925]  __i2c_transfer+0x180/0x9d8
[  167.974269]  i2c_transfer+0xc4/0x180
[  167.974589]  regmap_i2c_read+0x64/0xc0
[  167.974924]  _regmap_raw_read+0x120/0x468
[  167.975283]  _regmap_bus_read+0x4c/0xa8
[  167.975626]  _regmap_read+0x6c/0x260
[  167.975945]  _regmap_update_bits+0x104/0x160
[  167.976325]  regmap_update_bits_base+0x5c/0x90
[  167.976720]  rk808_power_off+0x70/0x110
...

Avoid waiting for a handler from another CPU to finish to fix the
problem. At shutdown time this won't happen as the other CPUs are
already stopped. Apart from that disable_irq_nosync() still prevents new
invocations of the handler, which is what avoids the spinlock recursion.
A handler already running on another CPU is serialized against the poll
loop via i2c->lock.

Fixes: 19cde9c92b8d ("i2c: rk3x: fix potential spinlock recursion on poll")
Signed-off-by: Sebastian Reichel <sebastian.reichel@collabora.com>
Cc: <stable@vger.kernel.org> # v6.7+
Reviewed-by: Heiko Stuebner <heiko@sntech.de>
Tested-by: Diederik de Haas <diederik@cknow-tech.com>  # NanoPi-R5S
Tested-by: Sally Haj <sallysocial-int@yahoo.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261127-rk3x-atomic-transfer-fix-v1-1-076c94c07241@collabora.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-rk3x.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/i2c/busses/i2c-rk3x.c
+++ b/drivers/i2c/busses/i2c-rk3x.c
@@ -1096,7 +1096,7 @@ static int rk3x_i2c_xfer_common(struct i
 			time_left = wait_event_timeout(i2c->wait, !i2c->busy,
 						       msecs_to_jiffies(WAIT_TIMEOUT));
 		} else {
-			disable_irq(i2c->irq);
+			disable_irq_nosync(i2c->irq);
 			rk3x_i2c_start(i2c);
 
 			time_left = rk3x_i2c_wait_xfer_poll(i2c);


