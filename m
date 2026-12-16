Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435562;
	b=5fXNRQvQkCaS+kBKsl8LUx6KFwvM7FG96Q54TiquwXhWSx9NKqaRp/v4BnuGnjjlrvRu
	 gDOlb2ilJFts8q+CxP5XTJUKh87ku6g/9XZ+CgIJLat5yb/F7jUVekICzGnkjCj7mEPQW
	 q6eHJ7a/Wa6tF9Bp+yZF6uUaVLijVZ4XtyOXyIqAhp4Kg214zjboox2MZbntcmf/C4SBc
	 vdHil10FYTIb/DrZ+MH/LtDY1U85wAcvNB9FFCxeQaowverJdyuxBsdWqw4Cr0+RuLdSN
	 7bSVHL/06uXF+qQeUAJPTAqTKtRMcfTNTrKRY7uGMfWkk0yr58xOmjbXUpqpeeWdWnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435562;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=K6AL+AhUbcO6kOQUk67zkYF9Kdd6UxHWBPDZVk2cBug=;
	b=Wm4klp3oVV2lY8qeeeUEARxjloE4//7+TmgegSOvLT+xVXyoZYmXD5TjXn39WT+QLXyZ
	 6mJH51aZwwGSlbvq5IDrUU9c10n2gGbLmOp7Utjr7pA6GllLUQBAkJYStAbfZPBAmGaOz
	 g4oPiV9z63T5k+q6xKfbIcJpYDEwIQ64amT2t9bwFj6InuBj3ExzHkmRfXnnMuHOWKVKW
	 xUgGaqWn+by/9P3Xu5GLqjcEP/e9DssE3ZlIONEKZrHwZ9KpM1gA/P+vcRefKcPwfyhuP
	 baXOvxjgEQcuP5WD4sNb6OplRATQzisKX45S7S4nQzIMZwkPsWfJehK8KiGsDmqHiKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lrPWEe09;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3615606A31D;
	Wed, 16 Dec 2026 15:39:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lrPWEe09
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 042901F00936;
	Wed, 16 Dec 2026 15:39:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435562;
	bh=K6AL+AhUbcO6kOQUk67zkYF9Kdd6UxHWBPDZVk2cBug=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lrPWEe09v6MNYm4aMtCsz6lJPKlb7RaAQG7hpDGbOyXEtO0KnpepLIGxWcXOj0lQ7
	 DuundRvFjY4hH85CQfpqFzSxwa5gkE/czieWOhTMcrP0RMeqvL3aU09Asmnu4UKxlp
	 zW6gipT6av8qeADD5T7BXSRT7oFALHkR0zjWcahE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	syzbot+3a0d6aa450317f25e501@syzkaller.appspotmail.com,
	Alexander Bendezu <alexanderbendezu10@gmail.com>
Subject: [PATCH 7.3 0737/1124] usb: gadget: f_phonet: dont call gether_get_ifname() on a non-u_ether netdev
Date: Wed, 16 Dec 2026 15:47:58 +0100
Message-ID: <20261216145401.245733504@linuxfoundation.org>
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

From: Alexander Bendezu <alexanderbendezu10@gmail.com>

commit ee7b2cade62ff4565049b0abdd6359645fb7999b upstream.

The f_phonet_ifname_show() function incorrectly used gether_get_ifname(),
which casts the net_device private data to 'struct eth_dev'. Since the
Phonet gadget only allocates a small 'struct phonet_port' for its private
data, this resulted in a KASAN slab-out-of-bounds read when accessing
dev->ifname_set.

  BUG: KASAN: slab-out-of-bounds in gether_get_ifname+0xda/0x100
  Read of size 1 at addr ffff8880091feaea by task cat/190

  Call Trace:
   <TASK>
   dump_stack_lvl+0x4d/0x70
   print_report+0x153/0x4c6
   kasan_report+0xda/0x110
   gether_get_ifname+0xda/0x100
   f_phonet_ifname_show+0x3a/0x60
   configfs_read_iter+0x2ea/0x600
   vfs_read+0x6da/0xa40
   ksys_read+0xfd/0x200
   do_syscall_64+0xe0/0x5a0
   entry_SYSCALL_64_after_hwframe+0x77/0x7f
   </TASK>

  Allocated by task 189:
   kasan_save_stack+0x30/0x50
   kasan_save_track+0x14/0x30
   __kasan_kmalloc+0x7f/0x90
   __kvmalloc_node_noprof+0x1c2/0x5b0
   alloc_netdev_mqs+0x78/0x12d0
   phonet_alloc_inst+0x9e/0x1d0
   try_get_usb_function_instance+0xf9/0x1a0
   usb_get_function_instance+0xd/0x50
   function_make+0x163/0x340
   configfs_mkdir+0x47d/0xfc0

  The buggy address is located 154 bytes to the right of
   allocated 2640-byte region [ffff8880091fe000, ffff8880091fea50)

Fix this by reading the network device name directly with sysfs_emit(),
avoiding the invalid struct cast. The u_ether.h include is no longer
needed and is dropped.

No locking is needed: opts->net is established before the config group is
initialised, so the attribute cannot exist without a valid netdev, and
holding rtnl_lock() across the read would not prevent a rename from taking
effect before userspace sees the buffer.

It went unnoticed because the helper function is reached only through
USB_ETHERNET_CONFIGFS_ITEM_ATTR_IFNAME(), which is used exclusively by
u_ether functions, so phonet was the only caller passing a netdev u_ether
did not create.

Fixes: 83408745b202 ("usb: gadget: f_phonet: add configfs support")
Cc: stable <stable@kernel.org>
Reported-by: syzbot+3a0d6aa450317f25e501@syzkaller.appspotmail.com
Closes: https://syzkaller.appspot.com/bug?extid=3a0d6aa450317f25e501
Signed-off-by: Alexander Bendezu <alexanderbendezu10@gmail.com>
Link: https://patch.msgid.link/20260913000546.99778-1-alexanderbendezu10@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_phonet.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/drivers/usb/gadget/function/f_phonet.c
+++ b/drivers/usb/gadget/function/f_phonet.c
@@ -23,7 +23,6 @@
 #include <linux/usb/composite.h>
 
 #include "u_phonet.h"
-#include "u_ether.h"
 
 #define PN_MEDIA_USB	0x1B
 #define MAXPACKET	512
@@ -600,7 +599,9 @@ static const struct configfs_item_operat
 
 static ssize_t f_phonet_ifname_show(struct config_item *item, char *page)
 {
-	return gether_get_ifname(to_f_phonet_opts(item)->net, page, PAGE_SIZE);
+	struct net_device *net = to_f_phonet_opts(item)->net;
+
+	return sysfs_emit(page, "%s\n", netdev_name(net));
 }
 
 CONFIGFS_ATTR_RO(f_phonet_, ifname);


