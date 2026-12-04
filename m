Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386640;
	b=kUUk5uLLOhUDvVvskiBk3N8jW7zMQ8RruZ3PZBq8/ZOkWj06IiWo6e4TE4QoAz893cP+
	 1b0KkEMBze4jyEJ7ZyK1N4cr1raHyGjs4U0CELdA2Plog8KpOvRRitxu/9rVyt6tqF3sL
	 pWvtnzlXwoHpJdn2RXVOiYN/KFJj338xpzb2m/evJBkICquGOWAYgyA2wLIuxWozD+MWf
	 FmiUTKO9zckzJ2+V5Q7q9yiuDGL/TjHPDZqiShZk3IKkFMZ0BM7lw50YEjJaBaFyjo7g9
	 5z9sWDd4Q5n1ls/vTDv3zntaMmuXUF9bGgz6KuwX7ev/fQIFksiYeWplig1ZnkfBREw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386640;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=1snLq+Id0LE5w2OX8+avwlvjmmNzXc1PBrl2e9bKCUE=;
	b=ldye60O579ALonraRDezQzu9x4qSiU6TFTTwM7vha0XS4o6ylRZM4Lw9mfS4PD88CrUK
	 v8MH0Eq3/5q8qOTHIU27CCoqyIhrkN/O7lUy2IkwVE3RBmugN16CSqXv/ove2u5rj4FbY
	 3ZT2eT6nt9lgQUxgna0KJpYtWVuz2dnRyrr1h306XzMJeHGrHdHycHrDIk6OE6xNXdxx1
	 p+kCQtgT6F6RmMYgk/n3lckpwzhQbBkalYW0oYC17olsfYIdyhL84ilI0kOu5LlUdelte
	 kBdGpUceg9ca0NlIFoy+bZTKeGobN8Vc4qZ6ttikcfodUnwWN256HcTwhJkqwGzi0KQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PFhq6wNo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A22BF606A333;
	Fri,  4 Dec 2026 12:17:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PFhq6wNo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E71D1F000CE;
	Fri,  4 Dec 2026 12:17:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386640;
	bh=1snLq+Id0LE5w2OX8+avwlvjmmNzXc1PBrl2e9bKCUE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PFhq6wNoKm2rYFDSscl2v7tI8b4OLirO62uBTFHEkvw901wXbKNGGmJhfpVYs1Ecu
	 i4qXZXwtuniT+pKd2ixPOFPJVLQlJGY9M4MMPv6/Xhs+XLa1XHbiOCdUfB5UJzPEci
	 ckhE9PiJ+teO4qJA5xuFNieLkHEiPYX3mg2woOEE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Subject: [PATCH 6.6 1050/1167] Input: cyapa - fix runtime PM leak in cyapa_update_rt_suspend_scanrate()
Date: Fri,  4 Dec 2026 19:07:57 +0900
Message-ID: <20261204100729.545246793@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Wentao Liang <vulab@iscas.ac.cn>

commit f5f8cc539f8b2bd5324c03dfce8cca57284653e6 upstream.

pm_runtime_get_sync() unconditionally increments the runtime PM usage
counter. If mutex_lock_interruptible() is interrupted, the function
returns without dropping that reference, so the usage count stays
elevated for as long as the driver is bound and the device can no longer
be autosuspended. Drop the reference on the error path.

Use pm_runtime_put_autosuspend() rather than the synchronous variant
there: nothing has been done to the device on this path, so there is
nothing to wait for, and with the 2 s autosuspend delay the driver
configures the put only arms the autosuspend timer instead of suspending
the device.

Fixes: 672865080a8f ("Input: cyapa - add runtime power management support")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Link: https://patch.msgid.link/1794120347.2701234.vulab@iscas.ac.cn
Signed-off-by: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/input/mouse/cyapa.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/input/mouse/cyapa.c
+++ b/drivers/input/mouse/cyapa.c
@@ -904,8 +904,10 @@ static ssize_t cyapa_update_rt_suspend_s
 	pm_runtime_get_sync(dev);
 
 	error = mutex_lock_interruptible(&cyapa->state_sync_lock);
-	if (error)
+	if (error) {
+		pm_runtime_put_autosuspend(dev);
 		return error;
+	}
 
 	cyapa->runtime_suspend_sleep_time = min_t(u16, time, 1000);
 	cyapa->runtime_suspend_power_mode =


