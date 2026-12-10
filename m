Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918017;
	b=ClfdFQjYiLcKP97fKuT1DIhGY27bbuPnjRWRJx8W0QkvvDdX2YeHO0dyItT6hDScNfpj
	 3ZloM6VfNkwNeqZr/ssoMB6cMnqmpZ2lLBVKPSBNdIz6gUetIhRa2K9Ijc8XXqL2FK0J7
	 rQhYQPNIcBp1MXgYXclDbiLeI8svAngyXvFi04cprYmMbzU7if+Dms3faJ4zxjBWA//eP
	 AWzxql86Otl2PP2EXDpm1opInb+HlPU0f2IqKjURpV2leg8JdCfCC6VwLy1MfmJ+eB7YR
	 KwCrr6fY7Y2dKbMjj1CETd+qvPibOC21IfixETLjimyHYspEGk2Cgk0TcAoDuLTIu2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918017;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mQbjKw5qCYWPGwC0cxbVYFM8+MK8zUXoMfwYYK55b68=;
	b=MGkchkIt3ln+nKc99L7g36EHmLPIZF+LF3AgUfwSkB2oWW3vgU3vHH7CX3uA+v57e9CW
	 Tp+VhydhV3OkiHDq/KXnTl2+1ONJL6+ZD53aejV6s7Axmffd0BV8p95bJsSfoi12jZvF/
	 CmA+pGx8AMN8xsSMk3CKE8MUdF3ol06yeHkADfin37LYmHXUzkj/45dzvthSDGZeDrs87
	 13BQpqg7USwF9NT55sSDnC8JeRZ1YlRC3GKfuTykVwi2orDXLvfvDM7BD38fz9H86fGN6
	 9qJLgOZd4S30/dda5cBZTEqeVCvo/Sob+H2xWBKU6TwM2FeGJWT2JXdt+8ORSh7omUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VflnSuft;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 116E2606A32E;
	Thu, 10 Dec 2026 15:53:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VflnSuft
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6557A1F00936;
	Thu, 10 Dec 2026 15:53:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796918016;
	bh=mQbjKw5qCYWPGwC0cxbVYFM8+MK8zUXoMfwYYK55b68=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VflnSuftmWn1GEO521JuJzdZnKc5MR7h2dUndNIlOtVJJQ0TvYeH45jI0CMjeO/Gf
	 BV70Kbe5p1iSuqxBextMXxwenpq9x9Jm9ajh8DS7MqkKflcwm5VFx2tzLTkgyew4rA
	 mhAmiSzDoxxjsdY9HgA2G9zo3CB0IHrsnXdSDmWI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Juergen Gross <jgross@suse.com>,
	Andrew Cooper <andrew.cooper3@citrix.com>
Subject: [PATCH 6.1 398/443] xen/events: take xenbus device reference for events
Date: Thu, 10 Dec 2026 14:40:01 +0100
Message-ID: <20261210134030.652205335@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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


