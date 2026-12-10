Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916636;
	b=d6XHIHln2qlcUJc0+puXSZk5Yx8kGUpQiqMarGkc3f4jjcl+fO6R+VyLDqGzKImhSDo4
	 O2w18QBd9yKZm6AwKaHZxLnvyRc/3m7kim4g2DHAYGjMQ6CvbK3cZV2IJh003g5G7ouaR
	 S63vOYLalazDygieI8u8s8eS4BQwyej/s6KLjvxVdRaNbPFPdjEh3kNL1vr15nEYi7Yx6
	 1BSpdWt+9luE6QSZtMgUwOWSwlT5A1RpafAeKCopoif0R/JRWuhUD6szPiEqcjMgIveFH
	 YJRyNvccFZvYOoJVSxPpRu0tyN2AHQVDZ4b+EXEpxkPyYV5RKyjFVpda2jz9zvexvYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916636;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oLeDjDk9pJxhhjFO6Z0enCh9a6DwLboJnxLD9WRkqpQ=;
	b=ZT1KQx9sKzJgX+giCoW1xiMDft7eo1neUMRfUFLu1/NrAIE3EH9PAJd093sQcNvv4X3V
	 GCc+pvwwf2feKVoAx5fqqxR47rhQPbjuliiUMrrlTrz0Qij6/MfbTvz2rbW9cKUrsin8z
	 63OHPpYcYoRCf/XegIUYRpvdDh7MFHjvqfo5CodmKxtAc6qEupNNX3h7AroKxJMZK+1Eo
	 tKZXtZxbwoI9GF6Xxy0Uc30g2pTYB/W+bOBfluLWrn2wjI4IzpTzsqjhPhIT6pFPYorcJ
	 amp8zdgyWDKblGPGRFcLZ7+0Hd0h5CaejcHyUBNoff5EzZqVzLB6TI8FKBYZRYFIWZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nxVkielM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA2AE606A31A;
	Thu, 10 Dec 2026 15:30:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nxVkielM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 890081F0092B;
	Thu, 10 Dec 2026 15:30:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916635;
	bh=oLeDjDk9pJxhhjFO6Z0enCh9a6DwLboJnxLD9WRkqpQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nxVkielMOHOSv05CT5nXOT1ZMg/RHVRn71lWJIC/osX2j6D655pL33zAOf97pMwSl
	 r5yiCLQRFA/i5ALaB/l/djjv1W55f587iRSnrAIbcTe3ndkZAdS6I5dsLmdU3dTQnf
	 QL5FpZxvebkpjL+RsJVCF6ifzYqmlzMPHSTeHeFM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juergen Gross <jgross@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>
Subject: [PATCH 6.6 446/502] xen/events: take xenbus device reference for events
Date: Thu, 10 Dec 2026 14:39:54 +0100
Message-ID: <20261210134034.947168566@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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


