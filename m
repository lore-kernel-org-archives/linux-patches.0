Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435487;
	b=FWE0Jxqz1+ExNFVyj8XDJEb5SbpkjpVWusrEjp/0077dRwdgyxtcvB1D/REwAPlSMN2J
	 X25FKScGSniwynR/DvPuyf+49l2xolpj8k66m3jJcaq9mRgneIdpoRCPmzRwAEVMBoqnb
	 au5gek49zxtaMJg/JEPVmFRDsAqfcg2Pm4z543/GJ1ra2TAWQRkKG1QI3YEzOT1wm4t3n
	 TWRhHf7X53/ptfnEzd8Y01XGeg/3SOB7DbB4nXHLwB5nBvokLQXMB+MtcxUHGhyyk7opS
	 86oMb/lf0kALKtz0shV9HeJuDxsXhsT/WkjxShjQu5TwE6OZ1TciX6mCPqLP3BMfHMw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435487;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Dm85Hx3LC9oZDAgWPzaNhiHhS9m4YR/A2t6bxl/T630=;
	b=eGc/yvVBXKfM8gX7//M7gG9Sw0ivq+nbl7747JWqn5qthSzOdmhVqpSBERddcsReXUXH
	 QqHjdzChyo1HEdwpjH6lCsikISy542IQNZJwW8EYWyWffZGb4g3yZD+mhvnd176S91Qx+
	 9YSyZHG2Jtm5W0x411l1t4bs3kIsUW+1EYDREiBQMzv6SH9dppLT2TKCJ9BZ42uKObhx9
	 xfl3hV7FnxbN62dgBb15g6zC+me4X5MiZTO2t42XnVRaww82IrzxzNVJl0oUo1O/3hre7
	 H1NBg51BBjap98XKMtXwGKl7xKgbfk2LXnHjskoMZ1NeASmhQyC8/7jwzfwqKs5472Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xKk9ciZs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A2EF606A31D;
	Wed, 16 Dec 2026 15:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xKk9ciZs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F23E1F00936;
	Wed, 16 Dec 2026 15:38:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435487;
	bh=Dm85Hx3LC9oZDAgWPzaNhiHhS9m4YR/A2t6bxl/T630=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xKk9ciZsutJnqrjcO86eZPn9cpW5awhM/Pwm0EMratsrsKqMHmhDUv1bJDSp59jWj
	 MouIxsDgouOgsUC498MZgpjr7ksQz9snYiba6dT4Vf3U84QFFg6uqmjjXD2f2wgQlU
	 PBHZP/yrO1P9aHBvAFEZ5vfoGdjIwP/zlYsxUHZA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	syzbot+f093afc4e90b1908abdc@syzkaller.appspotmail.com,
	stable <stable@kernel.org>,
	Anuj Bolewar <bolewara@gmail.com>
Subject: [PATCH 7.3 0717/1124] usb: gadget: uvc: fix use-after-free in uvcg_extension_drop
Date: Wed, 16 Dec 2026 15:47:38 +0100
Message-ID: <20261216145400.738809644@linuxfoundation.org>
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
@@ -1256,11 +1256,12 @@ static void uvcg_extension_drop(struct c
 
 	mutex_lock(&opts->lock);
 
-	config_item_put(item);
 	list_del(&xu->list);
 	kfree(xu->desc.baSourceID);
 	kfree(xu->desc.bmControls);
 
+	config_item_put(item);
+
 	mutex_unlock(&opts->lock);
 }
 


