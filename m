Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439174;
	b=fLwHXCE7agw003wzeiCtgvCD6+ZHXcK75yClICUKT8D8BDS2QhsoTfsjF8UeR8evjTcs
	 iIZgx5aKww5jgh+5mq2BumnzJqFyP08h/92NMG264BbQxjeWc4m6SAyF/9Sg/RAcS7xop
	 rOQoxCvfdUSdTESKBNJOEda9uvFHXDj6n2BgBxzh/cKFYCwzEf3JoiHGJn7IbCZB7FsBU
	 QuH4jp/xxHrxa61/q6lMWXnwp8fJN7eo8nqbBcXWHupZ3tsBKQWc6gOqfacnu31/Puczw
	 I2qH005MQhrn9uWhM8bLLC+fOroa2cyU9oHkfmbrkR/AN1Pi+SvYpEiTDSKsrO8MhDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439174;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=pWJT0N6A9FzZPnNhRnB8y/javmFR0rIXDKfziOQ0kHc=;
	b=j7L/icS69T/LSSZl1G6+xMpiKuEOUbJ086FQzUCNXWPmHAhka3kbKcWC2b9F/t3mQo+g
	 tf5/+XrXfSHfz9O2mjpTq9nIOQU16be6CpVUDldRb3tM6MAvO+HQbybY1KD9G8Vkio+dG
	 lHqHON/WrFASxUXjwjGpLKw1NJgX+BDLcBeSgL7tHEZBvQWO+Bwa7LMZWd/F9ulmhGRTm
	 8qEbGO/VzTVbsOQ3pumdl6RW6mznjEYilgcGl5kq/3F5CmvCrkJZUWyCBplW1e2zrA6u7
	 RmfBG5x/hToqb+AKcX9uCMgHh1xdLPttqifq5cKzm4Sys+16DJy3BrxyK7r+YVhW27Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SkTUQ8E6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FF1606A31D;
	Wed, 16 Dec 2026 16:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=SkTUQ8E6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6CCB21F01562;
	Wed, 16 Dec 2026 16:39:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439174;
	bh=pWJT0N6A9FzZPnNhRnB8y/javmFR0rIXDKfziOQ0kHc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=SkTUQ8E65S2QlHUiW0Ha/y3N/LjPL5D+dt5AR/ivR4mYQlkbaFIvNy23shg70j0WE
	 xlziJBicMpAN0y7KX0uULIoDEtZ0E57PfDIgHvw0xas9Auy58XNZQqFTlvpwjkJlGT
	 /d1fg36hiSl4G7ZvNDMrllA+npS/YAm7nPpJKlWo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+f093afc4e90b1908abdc@syzkaller.appspotmail.com,
	stable <stable@kernel.org>,
	Anuj Bolewar <bolewara@gmail.com>
Subject: [PATCH 6.18 604/986] usb: gadget: uvc: fix use-after-free in uvcg_extension_drop
Date: Wed, 16 Dec 2026 15:47:43 +0100
Message-ID: <20261216145343.382516091@linuxfoundation.org>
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

From: Anuj Bolewar <bolewara@gmail.com>

commit 640c2b7b2d5f215d76a670048ab1dc174400097f upstream.

uvcg_extension_drop() releases the configfs item reference with
config_item_put() and then removes the extension unit from the list and
frees its dynamic descriptor fields. When the put is the last reference,
config_item_cleanup() runs uvcg_extension_release(), which kfree()s the
struct uvcg_extension, so the subsequent list_del() and kfree() calls
dereference freed memory.

The configfs mkdir error path calls drop_item() on an item whose only
reference is the one held by the configfs hierarchy, so the put inside
drop_item() frees the unit synchronously and list_del() reads freed
memory (KASAN: slab-use-after-free Read in uvcg_extension_drop).

Do all the list and field cleanup while the item is still alive, and
release the reference as the last step.

Reported-by: syzbot+f093afc4e90b1908abdc@syzkaller.appspotmail.com
Cc: stable <stable@kernel.org>
Closes: https://syzkaller.appspot.com/bug?extid=f093afc4e90b1908abdc
Fixes: 0525210c9840 ("usb: gadget: uvc: Allow definition of XUs in configfs")
Assisted-by: deepseek:v4-pro
Signed-off-by: Anuj Bolewar <bolewara@gmail.com>
Link: https://patch.msgid.link/20260804-uvc-extension-drop-uaf-v1-1-4a5db42150af@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/uvc_configfs.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/usb/gadget/function/uvc_configfs.c
+++ b/drivers/usb/gadget/function/uvc_configfs.c
@@ -1255,11 +1255,12 @@ static void uvcg_extension_drop(struct c
 
 	mutex_lock(&opts->lock);
 
-	config_item_put(item);
 	list_del(&xu->list);
 	kfree(xu->desc.baSourceID);
 	kfree(xu->desc.bmControls);
 
+	config_item_put(item);
+
 	mutex_unlock(&opts->lock);
 }
 


