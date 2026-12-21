Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868723;
	b=xuIl/obx7/wwS4KmLb0oeUuun7G0BwLy/ePDDA63WgJ7xbOTC5MHYY0qOGfv1CN9mMzM
	 5597glVIrs/S5qW4mhYK9uzu4FAP/v04ksAdE08LLN/OLCH4Mk62Bv4ifWwOdCnfF3WQd
	 3BM+ME5a0Ac+5jEd27/xr9nkNcductEkggqluaDEn03HfU+hRq3Zhc18U/gykU8dn5ww7
	 p9haFsekxilZHW6yERum4TAhviYnu5//E2HQTtC2TPSEeLl8QaLVi7wdFOQlo790SVBm0
	 DPB5uiFollORjZLzXbytMIL2OQHO4QRMgc2k4Ma7sAkEOuJNnEhpXXFWugWi3KMfNWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868723;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zsL3Q0gDiUHfg2eWUrxhRCkeTr8qIkqOUXjVmVnr+Kg=;
	b=KzPqjH3hPlQx4WFFRIcrNF0oGwXBRLY4dZZC00i5LqEYP06a4BcJf2kDcsX9irm9BRnv
	 /s1j4YHqcUrmH40oHI5zZsHmPWvsxYjslYDgxv0McWQ8ZlRGIfYwWrEyhp9cd0yeKoY06
	 mNQBRGcWxkG7mNfdsuKrvfSK5JOCiR9DMAgC/Z+Rkgd/JEWBKa/hTLmQOVbtWfPjHsT/e
	 QM7vG+rrC5SOmsSUCfBQgKF/Y0A/F+reeO8xoEVv5qK4AKk6cgiGQfpASsz2aZb6C1B7R
	 IMwBzGum287T+yWPfAJ2AvmoxEPeEmM25y2AsjUwlYXH+7fDitERbJ25hkIxYs62XwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WjcwZRr2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89CA606A31A;
	Mon, 21 Dec 2026 15:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=WjcwZRr2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E57A1F000D9;
	Mon, 21 Dec 2026 15:58:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868723;
	bh=zsL3Q0gDiUHfg2eWUrxhRCkeTr8qIkqOUXjVmVnr+Kg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WjcwZRr2yMLtZZQWma6XsAAlEXENHLYE5WV+lwhENkPjSQjwZWHmBzupmUEa93y6P
	 bY+64OuTQZT5lmQolYGyH2Yjj/4+5L6Jv57GDse5UWnr8wjZ3Wst45TERRwQD1DapD
	 cuhWN8nBjGHK6P7GA+NLfhu2ns84AFW9m43b1s3k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Madani <tristan@talencesecurity.com>,
	=?UTF-8?q?Jan=20H=C3=B6ppner?= <hoeppner@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 7.3 110/359] s390/tape: Cancel delayed work on device removal
Date: Mon, 21 Dec 2026 16:50:10 +0100
Message-ID: <20261221155108.621860325@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Tristan Madani <tristan@talencesecurity.com>

commit ba86e97e95bef022fc3a63a1abfed6c4d7599dac upstream.

tape_generic_remove() drops the device reference without cancelling
the pending delayed work tape_dnr. If tape_delayed_next_request() is
still scheduled or running when the struct is freed on the final
reference drop, the work function dereferences freed memory.

The cancel cannot go in tape_put_device() because that function is
called from atomic context (under get_ccwdev_lock with interrupts
disabled) and from within the work function itself, both of which
would deadlock or sleep in atomic context with cancel_delayed_work_sync().

Add cancel_delayed_work_sync() in tape_generic_remove() after
dev_set_drvdata() clears the device pointer and before dropping the
final reference. At this point the spinlock is not held and the device
is no longer reachable for new operations.

Fixes: 4111796d89b8c ("[PATCH] s390: channel tape fixes")
Cc: stable@vger.kernel.org
Signed-off-by: Tristan Madani <tristan@talencesecurity.com>
Reviewed-by: Jan Höppner <hoeppner@linux.ibm.com>
Signed-off-by: Alexander Gordeev <agordeev@linux.ibm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/s390/char/tape_core.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/s390/char/tape_core.c
+++ b/drivers/s390/char/tape_core.c
@@ -662,6 +662,7 @@ tape_generic_remove(struct ccw_device *c
 	if (device) {
 		sysfs_remove_group(&cdev->dev.kobj, &tape_attr_group);
 		dev_set_drvdata(&cdev->dev, NULL);
+		cancel_delayed_work_sync(&device->tape_dnr);
 		tape_put_device(device);
 	}
 }


