Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443710;
	b=32pNymjM2FvR7AJHLnUGkKYNlZfIk/alPuOJYIECNSD91U6fnuOvMCbFXhZv3/R47MLs
	 m5cPyx+3FHvoo/qV2k5su+s6Dt7lVArJi6hAjj+3fYowj5K5IaCi4uoJP6tLhw+cfH3bL
	 OgJf1rhMeYdgrdwONYb5P6HCoEZ7QkJXu578KnR/L9JKv42VQuLJrsSvzUsShf4gAugKy
	 HiWh0QISGzKfugF/l3G0sUwEUTgkezjlGVH1CSvHsC6kYqrdXE/sArisOLl4fCGCy4Sky
	 SpACYTzXTQSGOsBrYb/AsasGgAtN828sdCW5egoZ/njafOfkjo8r6V/c577R+F2JllQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zdSzhX/GvACp+F8uuw4r+s0RPG0/vEfFu6MXf3E4XzM=;
	b=u1Miyj+XKmwGQYiKFDPmK4G3m0XPQAsD75mAJtvEsLrrD4Mzu3L8u2dxOX692vHpMmEm
	 sqAwfer7jPD+mrHSC1q6F21dIQLm9z8HvFMxJq+FUqP+G8+1I0mwZr3RNAVwzf5y5DwVc
	 p6T4EOHs7RNeExautqk8K8EaSBBX8LnVZHZbtFpypgM+w3Pm1VH36hjAxfL2aVUQGd/Bz
	 2QlOZ7stbO49nyEssLbeXrDiDSdAq3gvMcjnM4yFBqhBtOcdrqBZkol+ZBd4bxFZ3IyDI
	 06cR+/At4phYBl+86g57ofeqGPZlQq0ps369XG/9JtO8aGu87xViHfWPx+vyA9ThiCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NxxO7PML;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95662606A32E;
	Wed, 16 Dec 2026 17:55:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NxxO7PML
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E348A1F01566;
	Wed, 16 Dec 2026 17:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443710;
	bh=zdSzhX/GvACp+F8uuw4r+s0RPG0/vEfFu6MXf3E4XzM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NxxO7PMLiymuDsDOEi76wR/dIkatu9gd9VvsL91OUlWv1R5NQxjWmYWFUPIX2kDF8
	 zaY9LcYsH/zvUaqLVwVAN6by5Uufi/bjSQrVqaQFvsEr2Cm+aoO2qcKVUK1sOGV8C2
	 i1xbPS16xGg4DgSErL3k7fKFWe861yw8V2hMTmjQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Subject: [PATCH 6.6 482/631] usb: gadget: f_ncm: prevent double-free of OS descriptor table
Date: Wed, 16 Dec 2026 15:50:58 +0100
Message-ID: <20261216145306.889446189@linuxfoundation.org>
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
@@ -1709,6 +1709,7 @@ static void ncm_unbind(struct usb_config
 	hrtimer_cancel(&ncm->task_timer);
 
 	kfree(f->os_desc_table);
+	f->os_desc_table = NULL;
 	f->os_desc_n = 0;
 
 	ncm_string_defs[0].id = 0;


