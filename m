Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869516;
	b=AbAdINd/dTWpS7cYhrd+s6OajE4aoO0Hh90M4ZHALe5LxAeDmUaAdyF8ISTlbWrz/VuA
	 ZmrMqbO+oxAj6VS3LxL0OKnOZ393KRSyhb8Kz0kUF8QY19fWnnHRNepSM7L36GmMHsrlU
	 Bbkeq673msxe4AXXnzrQod6Wx+e0q/R1PSten8e2VIRyFsibWC5IBqaQJAJ69Pf3jG8p6
	 +VeIqz+gQaFppcQ0NFtFuzIJegtxAbI6M+lDd6t69orUk8dgjBry02lyC8lLIu/laI7C1
	 X58qBgD1xoZu77ESfgbIwF3GEHa7jJZo45OgMQI07wiyHf/CapVFTGRd+YoCcn22JHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869516;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zqkoT+z1JKIF7o/KH1FcccizRuACB95e+qxM4H08m94=;
	b=PKYnAcdBAlDQLe5xsv1SbGXo9p/hmlu22eljhXsGQDMQrQk1r718SHH77O3d3oA9hVA1
	 RjadR8WCCQQ1Xc9kpnzHsYaagZpq0tcNZ5Fd2bu9SyU13xU20cirAilctv3OlMpSg2diW
	 Hbowh50slQaew6xf0Z85HothuZ2vJGMZ5lf93W5p7b/PpCM3+wqu177Yz6HxqvRsx38/T
	 hBCkEfW1jwW1Y5oLgsQlEW4q4V7Yber5yWV+oLcLP6t8JUaWV+jKFxNAjj8DQiNjwqJJs
	 oio4TwV46Ap5nmkAdAtXcZlzTb3RIwh7bb+vXc4UtMLwMmwlvkl6NEARq8bfUBMWdNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="H+GCz3z/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA63C606A334;
	Mon, 21 Dec 2026 16:11:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=H+GCz3z/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5674A1F000D9;
	Mon, 21 Dec 2026 16:11:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869515;
	bh=zqkoT+z1JKIF7o/KH1FcccizRuACB95e+qxM4H08m94=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H+GCz3z/049dcYivw4gQ/PeYrkavd7Pq4xE3UQXmqnKTYH6IsVTvi3bTQcjPVJ0yN
	 8u3JCdAxcqEh85RWwpPwuFvqOegCHPwJvn+m5eiTBJ9Ok7CoS5frGdUi8WHyk1qOvy
	 i7VCTKnWgKb2y45iGQqNbx4NOTbgr8k+678ewIuc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tristan Madani <tristan@talencesecurity.com>,
	=?UTF-8?q?Jan=20H=C3=B6ppner?= <hoeppner@linux.ibm.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>
Subject: [PATCH 6.18 066/336] s390/tape: Cancel delayed work on device removal
Date: Mon, 21 Dec 2026 16:50:07 +0100
Message-ID: <20261221155104.861187106@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -664,6 +664,7 @@ tape_generic_remove(struct ccw_device *c
 	if (device) {
 		sysfs_remove_group(&cdev->dev.kobj, &tape_attr_group);
 		dev_set_drvdata(&cdev->dev, NULL);
+		cancel_delayed_work_sync(&device->tape_dnr);
 		tape_put_device(device);
 	}
 }


