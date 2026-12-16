Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439376;
	b=2aTzS1PT07EN13/B5P4AZR2TFEVvBpDID+AP5y2yXnuPQRkSuCibSk+tIPl6W7j7ddQa
	 vpqOY4xrV0PML6CLWA5iqXSRGU+OQuz7BGz2qq4kYLWCzgkFigpN56mFNzwAOdxi/rwik
	 E8AbnsLEJs5omO6mps3Re3CrLGByyUoLRrV0rY4ILTXL2mCTLy0+55sTy+7HDldB3z6DM
	 bskgqVGwcIBlIhJrWLF/OO7G69BP18MSimAuDyX/tXu20eXAShOtlNwZpPiFT9/x2jDij
	 eZDOuZrxchw+njnjpC29hj78n3NN+Zmrp38CDgo4UOSwcMb/aqKtU3jOZhnFAxUUhVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439376;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4FzrQpJm3RbSRq4ulVlFEN1+DAt2WK6rFVKxSts2vcw=;
	b=W4I11Qf6ufmydVCE9JEvfquYfs2pPYjxdsSr2QSvZD6TCva/JrsSTeVj1So25imJvRo6
	 iMkJLuqeef2zK3elbHjp8fDjLlS3GRAqen9BcnRdCUDQbxxQ5t5W+HnMlRc8Z1bVXQFNw
	 MOr2UfHAq1HMUlN/HsfvtHVFAiav24BpT+7SEuhbRKxeMUFQDaLl0bN7jm9xNrwT3lj0L
	 xmUNtxNApDw8QQNh1ZSgaBjpsM+d3b6jm1LqmccOzhhk1khlS1qbGikvn0jNFBy/5CLex
	 bXTBkioxB0i2fqOf426Q7XLO394roNzXKvY6+m9rDJpBYkEmS4yI22Ujm/3K5rWmE4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CenHgbrt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A07B606A322;
	Wed, 16 Dec 2026 16:42:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CenHgbrt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6ED561F00936;
	Wed, 16 Dec 2026 16:42:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439376;
	bh=4FzrQpJm3RbSRq4ulVlFEN1+DAt2WK6rFVKxSts2vcw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CenHgbrt6bJWiqFk7ISsIeQTapH4nxhJvrz4KQGsGeYvDrFGmaxTP7/1FhHi/v4x+
	 3C9I34oS0lFja+kCvBZfXt2Z9Tsa3jtuwz43SQB5XmR/9whm3RO21EPqflZU2F9RS/
	 lc5s3b3R9Q0GCdIRKuh9sv7ttGw5tQNnbODnKMMU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Xinsheng Zhu <xinsheng.zhu.ny@gmail.com>
Subject: [PATCH 6.18 638/986] usb: gadget: f_ncm: prevent double-free of OS descriptor table
Date: Wed, 16 Dec 2026 15:48:17 +0100
Message-ID: <20261216145344.190331858@linuxfoundation.org>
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


