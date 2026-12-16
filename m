Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441826;
	b=kG2uelTs2jOQT7/3HJleL58wMsq4dc4W8uupMce2yIjK6d3xc7qZrLd+sWBjDDEgHWcS
	 kHq2vXGKSb6Rl2PZ0aRgZQkOyzDN/ddSzLaI202IPr/mmCVaHgO6jjBboZWE4Fxn5fESv
	 ATnICT42ibKkrESZiKYo/8A2TWPtR5cFJIBrnRk2ZrX8c62569vH4cI3mlq4nKipuVvgo
	 76Y95xO4/933KA0NOH3/t4qWQzU7/oHbyJQbZowhLHlC9GLnAl/ZMm/ZErRPYcEOnCXhH
	 I/KXV8hXyeXGpRl1B0ERVCFrTSr137olbX6svbQ2EEUJRc5nrwFZNfAXIRxNBoM+Zzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441826;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ioRf2pPAsMAjWQcshy12XQt5PT6QaAcvTAqLNYuUsmE=;
	b=4OFZAxjDV+lW92GeqTRSRB73JXdzld9w1lbC3gV7WKcYgem8aNe9eHSXyiReowBfwTmm
	 MUl/EFc55vXdbef0Z/fLCEYIDMtzYqoLYJXcoZMsaP79GSGZXv5/vDcj2MVSkfxS5LaAm
	 X0pm1nQuXATO1zTW8f1p88j23Z0ok2T6j0Tn7PXWlJf/0daQD0ilwxdudzq3YT2gKZGdf
	 mJezmRW4wRym6zB9fIP73ejFE0km4gAfFDN9CyPPqQHgmT/8E2JKvohbykF9zzl5wg1AM
	 8yhdFSmywbeUDAUmShHVLB6JgUvehyWWWTEKAMSb4tNVOZaJn3EcVjfgt+lAf3qQYYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="cazgPgs/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B46606A321;
	Wed, 16 Dec 2026 17:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=cazgPgs/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E5711F01562;
	Wed, 16 Dec 2026 17:23:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441826;
	bh=ioRf2pPAsMAjWQcshy12XQt5PT6QaAcvTAqLNYuUsmE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cazgPgs/np1HxibJZl4NFMFrcdQrnF1Ydy1NwMsp5eI7wy7tZ8h4/022sUF0UnY/X
	 DkP1wfoLzTRQn+qAmrW8O+teMw2IC+u2I5P42WtC1pYfPNshoigjqeQYfbKK7mNu1J
	 5OWyAaMoOBM1/p5zfuLCnTEI62uPHehpz3Me4NQA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Subject: [PATCH 6.12 564/747] usb: gadget: f_ncm: prevent double-free of OS descriptor table
Date: Wed, 16 Dec 2026 15:50:34 +0100
Message-ID: <20261216145320.948128934@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>

commit 0f02f0a79b33c3e1ce210837b6fcf26819306d5a upstream.

ncm_bind() allocates an OS descriptor table only when
cdev->use_os_string is enabled. However, ncm_unbind() frees the
table and resets f->os_desc_n without clearing f->os_desc_table,
leaving a dangling pointer.

When a ConfigFS gadget is unbound, the function object can be reused
for a subsequent bind. The OS descriptor support can be toggled
through the ConfigFS os_desc/use attribute, which determines
cdev->use_os_string on the next bind. If this flag changes from true
to false between binds, ncm_bind() skips the allocation and leaves
f->os_desc_table pointing to the previously freed memory.

A subsequent unbind may therefore free the stale pointer again,
resulting in a double-free.

Set f->os_desc_table to NULL after freeing it to prevent the stale
pointer from being reused across bind/unbind cycles.

Fixes: 793409292382 ("usb: gadget: f_ncm: Add OS descriptor support")
Cc: stable <stable@kernel.org>
Signed-off-by: Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Link: https://patch.msgid.link/20261109061110.80422-1-xinsheng.zhu.ny@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_ncm.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/usb/gadget/function/f_ncm.c
+++ b/drivers/usb/gadget/function/f_ncm.c
@@ -1772,6 +1772,7 @@ static void ncm_unbind(struct usb_config
 	hrtimer_cancel(&ncm->task_timer);
 
 	kfree(f->os_desc_table);
+	f->os_desc_table = NULL;
 	f->os_desc_n = 0;
 
 	ncm_string_defs[0].id = 0;


