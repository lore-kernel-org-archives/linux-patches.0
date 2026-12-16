Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439392;
	b=WE+yEVAUmL1DQw/SxGD0lIYXXfVYiCtTz6jZV5bOlS4MvhypIhUcxLWJL88Ks3NVF8FD
	 o3QsuVJgX2eJoycCSdPfnNfI03PhNtJHrJG5LxkTYI4gTfW0TvlBo1K4sYGajfLUz04HU
	 h4WKwKaR+qpWkkKV6NaiLfLaaCSy03I0oRLgnLjjRbNiP4WpeNwVhKrBtiauj40gk54YO
	 H4tga9HNzaAAcNe3D7cYZ/J6mYu2gae8GUWpvi2SOxdTHSHZ4S2wKptkiSV6GJejmkOIf
	 mB/OfrpaR6u/bLzZ6eu78BeR4EL2HVIoLNasU767M6tu46Hm7OX1SBqyUCDQfEIAbxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439392;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WJRA7KVkQjG/zG+0zgI7cOW1UR7e4AoRVhTI4//XC7Q=;
	b=GY6H42rTYrmBfXjodzXHvtm8XF4i5qggEN17/RCUaVSYIcMpFZSRQHzoVb1/wLeU7NDk
	 bEA5szu+SrnbnQQB5ThC4bL/WmFPjczOD3QxPt3DVqOn2qisRL20mzsage0WEjqyDk6zw
	 PDjn87avyyDTV+QE1XpfkVRY6MpcNpuh9ZEdRdftpYhwdGD9McBf30sG1BiHAX7RvwV2v
	 UmRnmt2E6N5u4dNi8kTDRIW32XzujcrS/1RWWpYVvQzJEPxLuRsGPeBxZ0/UqwcRrwY/O
	 6xpZP9joNXUh8elfj4GLQ+rbLEo4ZWK++16B2kdMC0gC++6b6lM2Zn9c+x9YxYQLINQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dHhtb8Fe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6FF1606A31D;
	Wed, 16 Dec 2026 16:43:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dHhtb8Fe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F3F81F01562;
	Wed, 16 Dec 2026 16:43:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439392;
	bh=WJRA7KVkQjG/zG+0zgI7cOW1UR7e4AoRVhTI4//XC7Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dHhtb8FeuN863nuscQjYHRGbt8YPKu2FXI+Y0zCY2eh7unptJkakKld4Tqx0mOncP
	 1YNNY9TYQ1iCiy6QXr8X3Asbi4sUykYLkTNCbZfgtFznbfGM9w3SCdbwMocKJbOHU8
	 q68589d0YRG5+eefm3+jFhAN+HXRCUOFIz23WeiE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yu Zhang <yuz08559@gmail.com>
Subject: [PATCH 6.18 643/986] usb: gadget: f_printer: fix pnp_string use-after-free on reconfigure
Date: Wed, 16 Dec 2026 15:48:22 +0100
Message-ID: <20261216145344.309712086@linuxfoundation.org>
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

From: Yu Zhang <yuz08559@gmail.com>

commit 3cd2ba6950de2c3fa8eea06b394c511b19144dc4 upstream.

f_printer_opts_pnp_string_store() replaces opts->pnp_string with
kfree(old) + kstrndup(new) under opts->lock only, with no opts->refcnt
guard, so the IEEE-1284 ID string can be changed while the function is
bound and the gadget is enumerated.

printer_func_setup() answers the host GET_DEVICE_ID class request from
(soft)irq context and reads the string with no lock:

	value = strlen(*dev->pnp_string);
	...
	memcpy(buf + 2, *dev->pnp_string, value);

dev->pnp_string points at &opts->pnp_string, so a concurrent configfs
write that frees the old string races the setup read -> use-after-free.

KASAN, a configfs writer racing a host GET_DEVICE_ID (reproduced over
dummy_hcd):

  BUG: KASAN: slab-use-after-free in strlen+0xe/0x40
  Read of size 1 at addr ffff888005036000 by task swapper/1/0
  Call Trace:
   <IRQ>
   strlen+0xe/0x40
   printer_func_setup+0x410/0x890
   composite_setup+0x67e/0x4690
   configfs_composite_setup+0xbb/0xd0
   dummy_timer+0x1934/0x1e40
   __hrtimer_run_queues+0x1b6/0x410
   hrtimer_run_softirq+0x13a/0x260
  Allocated by task 3486:
   kstrndup+0xb2/0x130
   f_printer_opts_pnp_string_store+0x3f/0xf0
   configfs_write_iter+0x1a7/0x250
   vfs_write+0x5df/0x940
   ksys_write+0xfd/0x1e0

The setup path runs in atomic context and cannot take opts->lock, so
serialize by refusing to change pnp_string while the function is
instantiated, exactly as the sibling f_printer_opts_q_len_store() already
does for q_len.  While the function is bound the string is then stable
for the lifetime of the live reader; it can still be changed when the
function is not linked into a gadget.

Fixes: 24b7ba2f88e0 ("usb: gadget: function: fix dangling pnp_string in f_printer.c")
Cc: stable <stable@kernel.org>
Signed-off-by: Yu Zhang <yuz08559@gmail.com>
Tested-by: Yu Zhang <yuz08559@gmail.com>
Link: https://patch.msgid.link/20261015084658.70918-1-yuz08559@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_printer.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/drivers/usb/gadget/function/f_printer.c
+++ b/drivers/usb/gadget/function/f_printer.c
@@ -1269,6 +1269,11 @@ static ssize_t f_printer_opts_pnp_string
 
 	mutex_lock(&opts->lock);
 
+	if (opts->refcnt) {
+		result = -EBUSY;
+		goto unlock;
+	}
+
 	new_pnp = kstrndup(page, len, GFP_KERNEL);
 	if (!new_pnp) {
 		result = -ENOMEM;


