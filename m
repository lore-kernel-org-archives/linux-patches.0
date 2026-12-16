Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443798;
	b=wsGzQXLuCYYfvhLAepcRcJdbvRWHjsL9uWd61VZ2MygZSXUrqenvyzZPD6Y0WEjMKDTB
	 ZavYAU5d1FeE5jxR6DLrtQm6/ox1YAphZYSQ36uo8qMO+gJna1Bgldsayvt6zUCIwo7Kk
	 JU5PhFAmLTG4IfRUnkBy3mP6kgSszA0a77xYKVKfZoVNW7edmh6H+/et19e97hBR7VJ0Z
	 kFU270GIAfNFrpuhTbxFWsjv85ZdgE5AXlKNKalIjjkPsNL5H6A7EmTbrZfTK63K5JAq2
	 BLoUmvLL+bdShSywJQUTnap+eXVYT6YhbJaj2HKO9nBSoasIehjCg7NjTZH9wy+jSRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443798;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Ae59WTyvJetKiJZsPRMoxgH65aeeXZbnZ9pGN/gS2BA=;
	b=aKPSpsYOAIVE4lmAAPRbX95Uh61NAiIZVBrt/w4UVXl7xr1nlQFhmf7H6AS4t1Db8iWw
	 P9ixj4mAFVE2Jt5upcQeQ98R9NUI3KvxBmv847VusIjViMuvcVVQTNupWgnBtHYWjNgLk
	 IZY1i57s4OVm7AcQkeP2dBER3QXaTrY8JoNmxRy/7OzOHgAadczMNT2ughm9nOwN5169h
	 6Zeyi5C+0FwFJRRcHEx/O5z/oSpy0tw1WheDUkIy14390a5eVT9BjA5m431Y9jF4gmyC1
	 9/xwXzK0EJSKvLDopJFfmkR5RQAcCjaVd5vMsOD+jEO58aIQ+0wJunBjnw6q6xTApMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vaPbupbG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3971B606A31D;
	Wed, 16 Dec 2026 17:56:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=vaPbupbG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 87B981F00936;
	Wed, 16 Dec 2026 17:56:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443798;
	bh=Ae59WTyvJetKiJZsPRMoxgH65aeeXZbnZ9pGN/gS2BA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=vaPbupbGhQ5hkTDzEpf0Jz8H1xk/C7L+aDFco7J3VsbDZNmRBLr28N95Dd+Oxq8b2
	 n7zye6ZYH8KrcyWdk04JMCBX8L+NhN4IhqHVGHWBocAKfrHwZBRyhThQWQATgfOnvC
	 qBA2b8f30jfRvQor6MpzAiaTy4cqU6aZ3zw571Uo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Yu Zhang <yuz08559@gmail.com>
Subject: [PATCH 6.6 487/631] usb: gadget: f_printer: fix pnp_string use-after-free on reconfigure
Date: Wed, 16 Dec 2026 15:51:03 +0100
Message-ID: <20261216145307.029247804@linuxfoundation.org>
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


