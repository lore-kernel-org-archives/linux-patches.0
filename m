Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915252;
	b=okcncUuFbWLdHGLKlDumGp4KjH7b4As7UtR0DUUDIMoROdUWMKXKgP9xwg9xbziWnbmD
	 n9cJWU2H14CAqz3sYK/5sLXpM5sNRCNisTBZRRTiIz09pSvPb+nY2JneR8TWCv/LC0x4n
	 h15i8UV7KETie6VOWUG8BW9tZ9M6cAaaG3NaMv4LlxevzqCrCLbvnOitjt9cdgsJVGRxh
	 nLGxdDVZ8agHgYLfBu6UO+N4AxCgRAgAK72qUSRBCIUZ19ViUKu5wYC8WkWmn5dZN7/8q
	 zKhEbuB9Bd72nzEQZ6AEJG1UOND/88UdAFMNJGRuQSNihG9MeT4BvUCs8t3EA9R+SCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915252;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=2O8ExuRG6ljK08+G9rE3LEehJu6pZ1bvc8y6Fvsk50I=;
	b=gdmJx3ZqN7uZ9if/CZPbMC/UJcZyg1oy5yN/DdE5jjl4DmFRB9cxUpXc8KYh33Vz/MAB
	 kGd1ButIBzvoMIj8XzPkyb/dwgdGb8n7oUMQFVKopyrV/pin3tXQD0LHAf85ZaIgnKRDC
	 Ro/n22FIW+a2sG4pncQok84zfGefTNfuhoCT06io3tFj90gkW87yerXJC9RG9r2KIaDPc
	 TMT1bq5nbunHDpzPnztg0flOQDG5vhUSu3wA9WayhSPMc+REHw+MI1WRKsLIlMuAlLd00
	 x49CM0L1BNI/Y3up9LWo6A6iBd/iI0SP3ULUB4Vv1Dof2/4QjQSroOmhKwQX+NIGNPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gxqdPui0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74325606A31D;
	Thu, 10 Dec 2026 15:07:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=gxqdPui0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8D8331F0092B;
	Thu, 10 Dec 2026 15:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915252;
	bh=2O8ExuRG6ljK08+G9rE3LEehJu6pZ1bvc8y6Fvsk50I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gxqdPui09CDuqBypiab1ZlwHgMmZ/LrCPUlo6SrN65V6zOEtuXJsfSHwfmW3MZz9l
	 +0TbbN3HKLiX1GOixI+3EFlAU4gSoAiOO9JTp/5v04AEHmOCeO68aQUYp1BbG4+xYN
	 WHNGT4fVrrfbR6dPiiZDtpMrIDtsHF74/6mcXUiQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juergen Gross <jgross@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>
Subject: [PATCH 6.12 519/592] xen/events: take xenbus device reference for events
Date: Thu, 10 Dec 2026 14:39:50 +0100
Message-ID: <20261210134045.380983404@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
@@ -319,6 +319,13 @@ static void delayed_free_irq(struct work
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
@@ -357,8 +364,10 @@ static int xen_irq_info_evtchn_setup(str
 
 	ret = xen_irq_info_common_setup(info, IRQT_EVTCHN, evtchn, 0);
 	info->u.interdomain = dev;
-	if (dev)
+	if (dev) {
 		atomic_inc(&dev->event_channels);
+		get_device(&dev->dev);
+	}
 
 	return ret;
 }


