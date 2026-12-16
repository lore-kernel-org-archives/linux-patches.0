Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435579;
	b=1sve+JZ76hQ8YGS6nGW7FAEVFk47UOApVN7IMZ5oYkTtKy4yc8I3XI4xnOVEofAkXypy
	 qkGNrg1X2kwSaSoihMy3Da7tolS531sA8/ARSb+vyKMCGDcqkJf0cAuOY2gdSrCWwfmu8
	 eLnffALYU9cMjlU6HHXDsXX0W3J9cQ9F01K9S34rEmsElEIBoSImi09KfQmzyfYXCbrzN
	 GZpZ3uBg3glGaw3XoCJcULBVEMITTpiBfADtlr7/wQDO3SjeuhH2tU3/G9KPA/K13gwOc
	 KeNODajk3jpynQDgEvap0r2FKBcG+setW544lieMOGlAnU0cYj0wPDUgAE4PqL6E4SQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435579;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xj2G2YGpcYzWGaCZuqLQ+3R5kCFdaKD6g62QYFg2WTo=;
	b=M1SvTP9UoFwkYcNL8u42pPJHnZ2FOPMoPCl8iqItQqekHGkoe37kEbQASVgbLDWjMapw
	 ysQA9XjAw8jns4bkvnNfYkNEOBFIWvJoMxFY89n6eO/52C8WOAWsXi5XtVZoeI0DMnTmL
	 KQiPqcrxzc/L691JjtW3Hi83KJP3T3rihrmmgIJ0SOLVmGDzbGJ5E0NxT+UUfe6PtOtHs
	 HpFdwSdzy0oUkredlnarZP4BeFIpmwW6Az3pxf+UDFs9fBpK4vLyAq9n2gHBFDNe1MFPQ
	 1eq1+RySCl+zGcto0fkEqBZyq99NB7UUqzPbegavTWnVpnzXahlhlT8t3QI2xupTNfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FdQDjnNK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8526A606A320;
	Wed, 16 Dec 2026 15:39:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=FdQDjnNK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D0C061F01562;
	Wed, 16 Dec 2026 15:39:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435579;
	bh=xj2G2YGpcYzWGaCZuqLQ+3R5kCFdaKD6g62QYFg2WTo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FdQDjnNKMm+MMMn0RZ4CuuzB6Lrh5fewTGa7CQItGpnSKHkeIrmrrkSd1+CcFbZg0
	 YHD7ihO46DjF7+b0VCFWv7/E/aSG1KUrZ+jqHSwgEs8nwzRol6RFdobIghxEiqqwWt
	 bSrLWuiQaTBgpNnOdyujU0oMxjB3axdcqCkcsSEM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Subject: [PATCH 7.3 0751/1124] usb: gadget: f_ncm: prevent double-free of OS descriptor table
Date: Wed, 16 Dec 2026 15:48:12 +0100
Message-ID: <20261216145401.605299298@linuxfoundation.org>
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
@@ -1771,6 +1771,7 @@ static void ncm_unbind(struct usb_config
 	hrtimer_cancel(&ncm->task_timer);
 
 	kfree(f->os_desc_table);
+	f->os_desc_table = NULL;
 	f->os_desc_n = 0;
 
 	ncm_string_defs[0].id = 0;


