Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439247;
	b=wZQjul2q5/td+bK4vkCT+39IvJoJOYaSfnX2ckN/3XSKcawe2AOcO7g4C7/nE7LbyW/5
	 ODPC++q1eNkYCx3QT67aGj5U0Fsiemuf92vBQSlNOWh+kpM4FgSB7o1HUt8qKUerJCb6D
	 ++sgmqXL2LqaobkJo9lfu8jiEyrrCQcztocXxi0DYgKQLlham4EDNH5ql8oNMCOfaCmHY
	 TTUVQJ2UzNp3G9eqfgw3VfHSYEhj2sVWNXnUfoBRGslDyYkK+rQnKUnyXgbkN0qa+V8q/
	 A+Ye7ECs9u0ME3JkCqrATP2NJcI8Ya7NOVyxDh3MV36YprYnrlrDaegF14B9/C6L3aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439247;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vupMtOsmOoaQjL+APmcrL7sJDAlIDC8yPqxmvdu7rXg=;
	b=NKB163G8Nqjc0pdRzaTLu7JDDYA4Ee7rYxT+OVILxo4LwiniTxMUcfikqZ1Aj3TbMwss
	 u4z3MyJk3tz7bL76LcxqQEaETPnvCAmmLjhNkY0tJLkjyFPYgl4NPWgIJwWWStozm9W16
	 J6Pqk/a01+x/8hwa9NaC5b7YaRya7blEeCyJQ95eNM10EF3GF1PJ3d/0JqGhVNqon6DVs
	 cMS8Fu/OJ6rmjpyVjS2e5k+2V4MnXlLwA7jSj3mkhocR4opcG2nKvZs2u2HCL/WbccGdx
	 KLbMM/nU2n2BkfaH9LEpGRaXlGVBL3t0DtgS3BWAqzNrWqV+TGk0NDZDEdShIG3mNzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2VLq5DXX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F25D606A31D;
	Wed, 16 Dec 2026 16:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2VLq5DXX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4EFD1F01566;
	Wed, 16 Dec 2026 16:40:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439247;
	bh=vupMtOsmOoaQjL+APmcrL7sJDAlIDC8yPqxmvdu7rXg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2VLq5DXX/MbDp7VcwzNJ/klnFBSap8eVhYgvLRUSbZnFMkoPISAuRaJWlPVAx2P6T
	 96F6yYPtEGagk7W1zV+P/6tT5CmgPchkhtQ6PSVKFjLYvxuhLIul/ThHgt39Da7scw
	 gdGdBzXLylLiZRXN+cQI8xvWJBS3OuOtcVl9c0uk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Takashi Iwai <tiwai@suse.de>,
	Yingjie Wang <x-professor@outlook.com>
Subject: [PATCH 6.18 628/986] usb: gadget: midi2: copy configfs strings for live functions
Date: Wed, 16 Dec 2026 15:48:07 +0100
Message-ID: <20261216145343.955793496@linuxfoundation.org>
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
@@ -2702,6 +2727,7 @@ static void do_f_midi2_free(struct f_mid
 	--opts->refcnt;
 	mutex_unlock(&opts->lock);
 	kfree(midi2->string_defs);
+	f_midi2_free_strings(midi2);
 	kfree(midi2);
 }
 
@@ -2812,7 +2838,7 @@ static struct usb_function *f_midi2_allo
 	struct f_midi2_opts *opts;
 	struct f_midi2_ep *ep;
 	struct f_midi2_block *bp;
-	int i, num_eps, blk;
+	int i, num_eps, blk, ret;
 
 	midi2 = kzalloc(sizeof(*midi2), GFP_KERNEL);
 	if (!midi2)
@@ -2827,7 +2853,6 @@ static struct usb_function *f_midi2_allo
 		return ERR_PTR(num_eps);
 	}
 	++opts->refcnt;
-	mutex_unlock(&opts->lock);
 
 	spin_lock_init(&midi2->queue_lock);
 
@@ -2842,19 +2867,38 @@ static struct usb_function *f_midi2_allo
 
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
@@ -2863,8 +2907,8 @@ static struct usb_function *f_midi2_allo
 		return ERR_PTR(-ENOMEM);
 	}
 
-	if (opts->info.iface_name && *opts->info.iface_name)
-		midi2->string_defs[STR_IFACE].s = opts->info.iface_name;
+	if (midi2->info.iface_name && *midi2->info.iface_name)
+		midi2->string_defs[STR_IFACE].s = midi2->info.iface_name;
 	else
 		midi2->string_defs[STR_IFACE].s = ump_ep_name(&midi2->midi2_eps[0]);
 
@@ -2886,6 +2930,11 @@ static struct usb_function *f_midi2_allo
 	}
 
 	return &midi2->func;
+
+err_unlock:
+	mutex_unlock(&opts->lock);
+	do_f_midi2_free(midi2, opts);
+	return ERR_PTR(ret);
 }
 
 DECLARE_USB_FUNCTION_INIT(midi2, f_midi2_alloc_inst, f_midi2_alloc);


