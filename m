Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445341;
	b=fzLnOJ0IertDHlCZBe2INVV9Gb28ejrVljCMY8DrTsIczQLndxtXu6NbZQ4ULAxwsguG
	 C4abSi5PdMW6PIYbaJDLZbcHyh5Dw5hEZlZZv1O4GdwcAGMBIs0gb6e3xXlsdklEpeu9g
	 SW9Cu2G+b97dT6tKX7DonArJOcDOEL/uwj1wK5WisyKInD9jS06j7PgxDSd+NFXf8cvmN
	 qM6+L/2byX3fBAYBaIE5b1+e812fZx4jG5DpljvwjeFiO6Vi2Bx1KGeakWZ7LgEo7V70L
	 fZT0ugT6MIPWBcMx2FunGhIjqNyxzV3xZbBZLjOxBu54bv/bl8uGX5sL3RIQSetue2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445341;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=WiGNL8/1M5HVnxtsOQpjmLTgIsmNTmDbCoHS3nBnOBc=;
	b=4HM97utryhi3qxu8t5kPoshsPlLAfW3BaeVfbts87pWBBE8cMpAsugBb/+CDRYJIv6ZG
	 MRG1txUh8h0pYtx6yq8l/r9pO3GzPOL7hz//zRi/Hl6eGhPGj+eiTHgM4tmL1xweowjLU
	 GxdEnzivkLCq1FWcPgiY84xdTy4Bmh9hjia7qfWkACmmlDRklpoJ7he2cIorCRZIAfcBg
	 SAeQdWNL3v3M5/t+ytQWZENR/0e4wTMj1VwYKN+NUA8y5ZQkUn2DaFsjcw9UR1YQVYwgH
	 1yPN36fDAwF+4oiHeSDsZqcviCyYvrEDX7A6tft2O7xoH26aUWMqrrMxACFCdhiHUBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xr6YpdzU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76888606A320;
	Wed, 16 Dec 2026 18:22:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Xr6YpdzU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA86B1F00936;
	Wed, 16 Dec 2026 18:22:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445341;
	bh=WiGNL8/1M5HVnxtsOQpjmLTgIsmNTmDbCoHS3nBnOBc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Xr6YpdzUbAgSmeIDXAMPm7Ju/lknl+3LCwnPjkCnbD8eXhc0NfgYIMHMaae/vusGV
	 nFiOmVkMRVOUtlYBwx2A/Qkp/OCGL3y/mcVGWOvu82gY5nwQ7XkXvZkNHmMp/bMNVc
	 5Iuo9FSCRUtrqywqsU1RI0+2QfO4MiyAm4YZeP2s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Subject: [PATCH 6.1 426/540] usb: gadget: f_ncm: prevent double-free of OS descriptor table
Date: Wed, 16 Dec 2026 15:51:23 +0100
Message-ID: <20261216145258.073820814@linuxfoundation.org>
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
@@ -1726,6 +1726,7 @@ static void ncm_unbind(struct usb_config
 	hrtimer_cancel(&ncm->task_timer);
 
 	kfree(f->os_desc_table);
+	f->os_desc_table = NULL;
 	f->os_desc_n = 0;
 
 	ncm_string_defs[0].id = 0;


