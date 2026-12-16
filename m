Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445355;
	b=lEAchkBt1ij5g3ZR4F3U93iWCRCasr1/C1ebQoK5AWIkB9RW7168iO5fTDR32cvttyXB
	 9QIbUoJeNzQoC95GkhSvulFy8Mnc/5G6WLK06gf3BeA/nuY0Hy6hB6/vOlns2VEWiH/JH
	 r80mCPIqoQiIkxekugDldvaTrEn7QX8lKCqrnDaYr1eOi/MOXO/NRm1WBva9rCXLgJYR1
	 E8ZJ0qJU+iAl+pjFe0Jt+Rv0672OVOCDu8uOsNa2GLZP4xR1Y2fl1aqNJSTPx89LDuKar
	 eydcxjarUn6tj8mwCY3+kWtftSJSzQf3mEG9g0QakKpvksUizrnZmboPq9znvroCziQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445355;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gACqSHKZxZSc7l7JY6lPVNZ41Wg+x8mgTiMU2+EDhnc=;
	b=Ux+p+wwim1mVUl0KnfrRPrdq4ow6LH3yLrAN6zWcM11sY+E6tUJi5P1lVffm8uc3tw/e
	 cYCurPoWcr7vVKjeRXLAkHE9Qsl/WCUGrWsHLbNj53EsX59JSKig6q3x0t1kiq6IER2PU
	 XvNygK6QGWk1+gjMAyt9BvUrmOIWo0tFmuy3hZ4dssFbJCKto+Ccm0oJs/mHCuuhMLxpd
	 nKuSY/fbep5iUU5AfchDIp1bpeTyS7NW4BnTsaAjh0jIaLnk/tSRSWRlCOl1+G/P8QqML
	 ynVdKQXOY8TRGsLvwqi2AfP2unucJMmh7PXHS5xXHT2VGsuwWbE8YVGn/dZfNpt8VIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FkO8Dgxu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C437606A31D;
	Wed, 16 Dec 2026 18:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FkO8Dgxu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F3CC1F00936;
	Wed, 16 Dec 2026 18:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445355;
	bh=gACqSHKZxZSc7l7JY6lPVNZ41Wg+x8mgTiMU2+EDhnc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FkO8DgxuhARVgXjTXxqN3adio+i4yH0V4zQgqNkkZ7g3F29Hi+JpMcAcoeIJPFbek
	 MPqZ8nd1H1QjzT23czM027rMxTJpNBxy283WzSOGLZvHC9FS0lp93Jk0fkn1Hlfj6Q
	 LPkBM4x+HBW5L+haGdZb0XqmOfO/7y2V9hYpGaBo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yu Zhang <yuz08559@gmail.com>
Subject: [PATCH 6.1 431/540] usb: gadget: f_printer: fix pnp_string use-after-free on reconfigure
Date: Wed, 16 Dec 2026 15:51:28 +0100
Message-ID: <20261216145258.208730615@linuxfoundation.org>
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
@@ -1266,6 +1266,11 @@ static ssize_t f_printer_opts_pnp_string
 
 	mutex_lock(&opts->lock);
 
+	if (opts->refcnt) {
+		result = -EBUSY;
+		goto unlock;
+	}
+
 	new_pnp = kstrndup(page, len, GFP_KERNEL);
 	if (!new_pnp) {
 		result = -ENOMEM;


