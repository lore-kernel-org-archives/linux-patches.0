Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441908;
	b=yjQsOQ73uhpLsTKDU/rx5ySv7Z3biY0Q13A5eIoHXaAR0ErqPyQ/7l6SQf5qvh2UCUnd
	 L4oXKkwlO01fP2fTBIq8wAhQYdT6kXNtQuW7ypsxqOf90DLuY6bjhobEsDORTdf7YNAba
	 tubIo/3DGvgfhgvgo4fznwJZpjFSG9CNUTSCE9m+cZjYJxamGXVSEKftfTn+U0rWBWiVM
	 NSMDKWAYNkYGV5TLqwGcf1vdQXBH0sJfbE07d8c+AfcVIPLwVHsGFeg25pG6FgyGRQUut
	 mjMBsCaPfPhSklYSR+9lAnJXIg5A8GGLE+xugNrh0TbX32q7O8I+/cFr2dOJhM2vCqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441908;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oCfPqQVGs8PbtsF513w1P7mHynHBKZkE3ltaMQ2rz7o=;
	b=yn76hNkehjxiFYukAN0k7pTqR6tMothlc1GuJlV9LX6fZFwgGL5iVh55Go1BrWuHWOVH
	 ta4y+4L7Zvmzi+zlLyx6Lkx8F7Zu0Mqi1aQAcgv9FcUySIXWv5u9Gp4vjnfhOP7vtaqqY
	 xF/oODHK1oCrZxFmSURUQqIAC0BfbZzNtyOjTcTgVFuiRxZz1m7RnWJHWZ6oFE/UNrCSi
	 z5BKcihy35yTndzUBMrqAG+Nx/y14kvijhbSPr2C215RX3zFZtLRw8H4bDpFfWpH1BqZ9
	 BnquZfjjt8uZ1fmmR5UhC5udAyjKvOmEiGaL6pheb7SfbcKF/JrI5pxgUhj9c7EK4pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yt0lBD+7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D6B606A31D;
	Wed, 16 Dec 2026 17:25:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Yt0lBD+7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C0CF1F01562;
	Wed, 16 Dec 2026 17:25:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441907;
	bh=oCfPqQVGs8PbtsF513w1P7mHynHBKZkE3ltaMQ2rz7o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Yt0lBD+7hbWhOoPzcMiN6ARqcjlnXkocBYi2Sq+EY0INp6W2XctdgjsBAGotQusyr
	 D13oCPaei7EVKJvI5z6QXJJyKfAgeUhXg1gmzS/vd3wAcYGQIZ4uGOrmjnVIo+XYna
	 XXkmNyzYIOrfGwbW9j/myWeJzaFtGGqJ+1v4di+w=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Takashi Iwai <tiwai@suse.de>,
	Yingjie Wang <x-professor@outlook.com>
Subject: [PATCH 6.12 555/747] usb: gadget: midi2: copy configfs strings for live functions
Date: Wed, 16 Dec 2026 15:50:25 +0100
Message-ID: <20261216145320.729185200@linuxfoundation.org>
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

From: Yingjie Wang <x-professor@outlook.com>

commit 5bca7b3fc800ebd33692b8b444ca134a3d1e6f08 upstream.

f_midi2_alloc() shallow-copies the card, endpoint, and block string
pointers from configfs.  Dynamic ep.* and block.* groups may be removed
after the function has been allocated.  Their release callbacks then free
strings still used by live USB string descriptors and UMP discovery
replies.

Copy the optional strings while opts->lock is held, so configfs release
cannot free the source strings during the copy.  Free the private copies
with the live function and build the USB string table from those copies.

On x86_64 with KASAN and dummy_hcd, USB string descriptor requests made
after removing a dynamic block and endpoint trigger two
slab-use-after-free reports on the unpatched kernel. With this change,
the same requests complete without a KASAN report.

Fixes: 29ee7a4dddd5 ("usb: gadget: midi2: Add configfs support")
Cc: stable <stable@kernel.org>
Reviewed-by: Takashi Iwai <tiwai@suse.de>
Signed-off-by: Yingjie Wang <x-professor@outlook.com>
Link: https://patch.msgid.link/279d2387232d774116d674f718f381438abc90fe.1794886308.git.x-professor@outlook.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_midi2.c |   57 +++++++++++++++++++++++++++++++---
 1 file changed, 53 insertions(+), 4 deletions(-)

--- a/drivers/usb/gadget/function/f_midi2.c
+++ b/drivers/usb/gadget/function/f_midi2.c
@@ -171,6 +171,31 @@ static const char *ump_fb_name(const str
 	return info->name ? info->name : "MIDI 2.0 Gadget I/O";
 }
 
+static int f_midi2_copy_string(const char **dst, const char *src)
+{
+	*dst = NULL;
+	if (!src)
+		return 0;
+
+	*dst = kstrdup(src, GFP_KERNEL);
+	return *dst ? 0 : -ENOMEM;
+}
+
+static void f_midi2_free_strings(struct f_midi2 *midi2)
+{
+	int i, blk;
+
+	kfree(midi2->info.iface_name);
+	for (i = 0; i < midi2->num_eps; i++) {
+		struct f_midi2_ep *ep = &midi2->midi2_eps[i];
+
+		kfree(ep->info.ep_name);
+		kfree(ep->info.product_id);
+		for (blk = 0; blk < ep->num_blks; blk++)
+			kfree(ep->blks[blk].info.name);
+	}
+}
+
 /*
  * USB Descriptor Definitions
  */
@@ -2704,6 +2729,7 @@ static void do_f_midi2_free(struct f_mid
 	--opts->refcnt;
 	mutex_unlock(&opts->lock);
 	kfree(midi2->string_defs);
+	f_midi2_free_strings(midi2);
 	kfree(midi2);
 }
 
@@ -2814,7 +2840,7 @@ static struct usb_function *f_midi2_allo
 	struct f_midi2_opts *opts;
 	struct f_midi2_ep *ep;
 	struct f_midi2_block *bp;
-	int i, num_eps, blk;
+	int i, num_eps, blk, ret;
 
 	midi2 = kzalloc(sizeof(*midi2), GFP_KERNEL);
 	if (!midi2)
@@ -2829,7 +2855,6 @@ static struct usb_function *f_midi2_allo
 		return ERR_PTR(num_eps);
 	}
 	++opts->refcnt;
-	mutex_unlock(&opts->lock);
 
 	spin_lock_init(&midi2->queue_lock);
 
@@ -2844,19 +2869,38 @@ static struct usb_function *f_midi2_allo
 
 	midi2->info = opts->info;
 	midi2->num_eps = num_eps;
+	ret = f_midi2_copy_string(&midi2->info.iface_name,
+				  opts->info.iface_name);
+	if (ret)
+		goto err_unlock;
 
 	for (i = 0; i < num_eps; i++) {
 		ep = &midi2->midi2_eps[i];
 		ep->info = opts->eps[i]->info;
+		ep->info.ep_name = NULL;
+		ep->info.product_id = NULL;
+		ret = f_midi2_copy_string(&ep->info.ep_name,
+					  opts->eps[i]->info.ep_name);
+		if (ret)
+			goto err_unlock;
+		ret = f_midi2_copy_string(&ep->info.product_id,
+					  opts->eps[i]->info.product_id);
+		if (ret)
+			goto err_unlock;
 		ep->card = midi2;
 		for (blk = 0; blk < SNDRV_UMP_MAX_BLOCKS &&
 			     opts->eps[i]->blks[blk]; blk++) {
 			bp = &ep->blks[blk];
 			ep->num_blks++;
 			bp->info = opts->eps[i]->blks[blk]->info;
+			ret = f_midi2_copy_string(&bp->info.name,
+						  opts->eps[i]->blks[blk]->info.name);
+			if (ret)
+				goto err_unlock;
 			bp->gtb_id = ++midi2->total_blocks;
 		}
 	}
+	mutex_unlock(&opts->lock);
 
 	midi2->string_defs = kcalloc(midi2->total_blocks + 1,
 				     sizeof(*midi2->string_defs), GFP_KERNEL);
@@ -2865,8 +2909,8 @@ static struct usb_function *f_midi2_allo
 		return ERR_PTR(-ENOMEM);
 	}
 
-	if (opts->info.iface_name && *opts->info.iface_name)
-		midi2->string_defs[STR_IFACE].s = opts->info.iface_name;
+	if (midi2->info.iface_name && *midi2->info.iface_name)
+		midi2->string_defs[STR_IFACE].s = midi2->info.iface_name;
 	else
 		midi2->string_defs[STR_IFACE].s = ump_ep_name(&midi2->midi2_eps[0]);
 
@@ -2888,6 +2932,11 @@ static struct usb_function *f_midi2_allo
 	}
 
 	return &midi2->func;
+
+err_unlock:
+	mutex_unlock(&opts->lock);
+	do_f_midi2_free(midi2, opts);
+	return ERR_PTR(ret);
 }
 
 DECLARE_USB_FUNCTION_INIT(midi2, f_midi2_alloc_inst, f_midi2_alloc);


