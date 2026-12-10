Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913713;
	b=Kwe0kI+dOauN0C8ywaI9FnGBf7H4+PQt4qkoWW8lDkLQfOYvlr99qNGDrwiZXXH5uPfK
	 81kcAbHAncF14nF7pU/vNCdwp1KAFT0MnMP4M45R+qmvwG6sTsGApJvUdhVsoyp4ZVQUH
	 fXuI0UmNW3kOWFesOgNrqohFjnbgp79kSnSejqaUEfA8vFEEqedk04BhHR19FlcQSkyZ5
	 xpXs8qa4uW1eiyxXtL9K6bpS/dtj1RkwJou16IWIPc+k9ZBoZ6Qu0Oa0YjHYihWpiCzAa
	 CflxQfD3Z6xe1qx29AGwdUyPAhV6qVMM3UJtcrGoYrao9ttPcZ4AMXt/V7nX3ApFPsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+BkAz0C9cusnQP47PjMSZKbfmDd+CQIqhif8vk3Pcn4=;
	b=mSbh1GY8FOCnBqt8zFWwlHZ5ImcIKRe98J+sZKB/f6/MJynTuvwWHR8I6Lx5Vnh6Thdq
	 zxDTBnLX+SGLI1qJMAENfXej5pwFYzWDtwfECFQKjHTuJfUbD+RlTMdioeqy+ZvbCdaUg
	 1rTdiCvyRokUy50b+N9ACl9f0blrviT0aWGhZF3jgWm4ipiTpCalmXbi+h8IhpfxpTKrP
	 aVc+x4Chin7aMb/9qLw6aR7OY1mCMkLPL4Kzm7VKj64mjlcsYgeSgmACREyL8Qeh52nzr
	 vJxPMYw1cAY1w4ck2NSvhFrXdHVBRZcYZTqoVakdeHrNJiU47Q5BKvICMYrn2In/vUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kVvgVcCS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5AFAE606A31A;
	Thu, 10 Dec 2026 14:41:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kVvgVcCS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B04261F00936;
	Thu, 10 Dec 2026 14:41:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913713;
	bh=+BkAz0C9cusnQP47PjMSZKbfmDd+CQIqhif8vk3Pcn4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kVvgVcCSZL9eD0HidrcVTnUHnUnjGB8GLxcmLHwObdWGVGctJfDAwbGgmWGPbSXik
	 QjOSx0yOgBMrofuJczjzAhKgXq2IHK+z/Bbrv5Qv2axLr3miJ3w31GLvWwcUh1ohXQ
	 Wn1SqdU1FSYzM9hgWdD9GImDHvI/QS1abnF1aOZ0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	syzbot+4a5c87a01894ca37f25c@syzkaller.appspotmail.com,
	Rafael Alejandro Diaz Cruz <rafad900@gmail.com>,
	Alan Stern <stern@rowland.harvard.edu>
Subject: [PATCH 6.18 567/588] USB: gadget: Fix UAF in gadgetfs_fill_super()
Date: Thu, 10 Dec 2026 14:40:39 +0100
Message-ID: <20261210134046.261960945@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Rafael Alejandro Diaz Cruz <rafad900@gmail.com>

commit a784e99201af43d07fcd5cebd4ac00c1c7865443 upstream.

When gadgetfs_fill_super() fails, it's error path calls
put_dev() which drops refcount inside the_device to 0
and frees the objet. But the_device pointer is not
cleared, leading to point at freed memory.

VFS will then call gadgetfs_kill_sb() after mount
failure leading to put_dev() to be called on the
already freed pointer.

Fix by setting the_device = NULL during error path
before calling put_dev() inside gadgetfs_fill_super()
so that gadgetfs_kill_sb() skips put_dev().

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable <stable@kernel.org>
Reported-by: syzbot+4a5c87a01894ca37f25c@syzkaller.appspotmail.com
Link: https://syzkaller.appspot.com/bug?extid=4a5c87a01894ca37f25c
Signed-off-by: Rafael Alejandro Diaz Cruz <rafad900@gmail.com>
Reviewed-by: Alan Stern <stern@rowland.harvard.edu>
Link: https://patch.msgid.link/20260905003558.1686039-1-rafad900@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/legacy/inode.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/usb/gadget/legacy/inode.c
+++ b/drivers/usb/gadget/legacy/inode.c
@@ -2073,6 +2073,7 @@ gadgetfs_fill_super (struct super_block
 	dev->dentry = gadgetfs_create_file(sb, CHIP, dev, &ep0_operations);
 	if (!dev->dentry) {
 		put_dev(dev);
+		the_device = NULL;
 		goto Enomem;
 	}
 


