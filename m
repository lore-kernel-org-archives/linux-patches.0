Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911185;
	b=Bs0nM8rP2wDbPOa3UDdLFqYfMs826hOvL/cWSoByLA5SKGFKiKhE2VA+WKH4pZ1bmWfm
	 Bf7ecIhG6Fawiz53YjnsCaJ+sk099Oa/MhjhAkXEl2cZer2i8WauWIuDv+wNga8FHujZx
	 1/5DJBCJkFxonYz3S/dG3Wg/HXHEFQon/zkb+b3Wh2YWB+YANmV/T5ZaJLPyARBSZtvG8
	 YDFhZHFf5wwseFU88Ed8e4CVyE3CWE8uRPDA6mJSdhFk24dR6GVSYye4Ahmq0QD2nWUdv
	 fZ0H20rbreGMzVEjdIEPH1azircZy2n1NXG/jwRRyoTxJb9AOYL+FbFqElJKXy8djAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911185;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Jwm9mDJvhC4kJc+UvHKaIzvp5I3UIkuh+KlN/f/m8og=;
	b=vqVg5B4AH9Q3MLVzN3UZ8gfFeJNfDn+5shGS+lLXjQVyeGWPInlj/IR9dxbafTalMk6f
	 ltqCHyarO34hqM/s0RqIhXdwT1no6yAUcQCiuE1EHU/JhMGzuiXYdA3j5+PO3awJvDlRp
	 NO3V7PJisVOJhI7OFRsM97wgxpWoz0qGxeDpKcHcTEh8qi+v/BzRwNPCg1R/g5Wt5Kabd
	 GKPrzGpn3kN2I75LjR/1j2/jV8J0vtIAN3KwngWOTKbVkj2UTC4nwse2s6MLGYAD+P0Rj
	 vdJ4CkHzybca77PZG30dJNHasJZR8Zxpcc6xUpDDoxLZguSb/dkODzcCTmwE+QqECQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yT7UFCnD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2F0606A31A;
	Thu, 10 Dec 2026 13:59:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yT7UFCnD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 076491F00936;
	Thu, 10 Dec 2026 13:59:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911185;
	bh=Jwm9mDJvhC4kJc+UvHKaIzvp5I3UIkuh+KlN/f/m8og=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yT7UFCnDwBXU0foLmSmb8yNSJkarcsiIV2WBVSDnWBcMLQpBf5bBBiNfa8Rp1BR0c
	 1ySS+aKXeyoE0VloQ/Ti3JDIe1ma4onlYdCbkFiiesnD6kLqt4tI2pmeS13cwxIsOS
	 aNeU8GClo5jQh84h9ZRYsyiWxLE7fLxPDwz3hoY4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juergen Gross <jgross@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>
Subject: [PATCH 7.3 378/509] xen/events: take xenbus device reference for events
Date: Thu, 10 Dec 2026 14:38:45 +0100
Message-ID: <20261210134033.378808261@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Juergen Gross <jgross@suse.com>

commit d03e35d8317a1bf2d8c0878472c37fb0aa181307 upstream.

A concurrent spurious event for a device which is just being torn down
might access the already freed per-device data when incrementing the
spurious event counter.

In order to avoid UAF, take a device reference when allocating a xenbus
event and put the reference only when freeing the event.

This is part of XSA-544.

Fixes: 06f45fe96fcd ("xen/events: add per-xenbus device event statistics and settings")
Signed-off-by: Juergen Gross <jgross@suse.com>
Reviewed-by: Andrew Cooper <andrew.cooper3@citrix.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/xen/events/events_base.c |   11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

--- a/drivers/xen/events/events_base.c
+++ b/drivers/xen/events/events_base.c
@@ -320,6 +320,13 @@ static void delayed_free_irq(struct work
 	/* Remove the info pointer only now, with no potential users left. */
 	set_info_for_irq(irq, NULL);
 
+	if (info->type == IRQT_EVTCHN) {
+		struct xenbus_device *dev = info->u.interdomain;
+
+		if (dev)
+			put_device(&dev->dev);
+	}
+
 	kfree(info);
 
 	xen_irq_free_desc(irq);
@@ -358,8 +365,10 @@ static int xen_irq_info_evtchn_setup(str
 
 	ret = xen_irq_info_common_setup(info, IRQT_EVTCHN, evtchn, 0);
 	info->u.interdomain = dev;
-	if (dev)
+	if (dev) {
 		atomic_inc(&dev->event_channels);
+		get_device(&dev->dev);
+	}
 
 	return ret;
 }


