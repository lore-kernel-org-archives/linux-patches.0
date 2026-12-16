Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438876;
	b=1aP3J4uTLponqZJy3DglYf2QEpUz0owNIBCYuF5nlnWUzYYe7xcse+ryMOg2zLkTwH9d
	 DWMFCBRjiBSevSaIt57w6eEs9rNTzn1zBrFMCqweDm743r2yaUaDnSCNB7DEoKp2f3JDA
	 MzUVXgYp6Hgx/0cWFcERhtBsYFj/E1mSDEdpJhCxJNWN+77324KL0aXO2dRjWXx3gQk7b
	 onDxm/on6EZMyte8JzWvzGzwn3ZykoeYwKbli1usihPvFw+OvvO5kMsXSUo1Ewyh8S8Gv
	 US2Tg7v/pKi+JWdj2hzUvEp3p0pBti8rMUTams8eltbEAMHduJXU4HWS3CAHA/F81lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438876;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=m3uasSzCnwVjOxfnFlOvmYeoz0TRjxfHWUfxKD9gGo4=;
	b=SNXo2M8eOMUNB5RINl1D4rIzb0e9b8E8Is0d6Vee+ALrI5Q/1S8GMfzz0RAPUCGALx9M
	 5xeVfwjIvZulfTS9tDRfPAVqX/1qyHk2lWHu7vj/WqFUnDyH5yznGI6yzaZvWO9Zl0HLz
	 DGBZ7NpFldNciqpDSJRjKF9kLnqJ1yXJwMTmGKYhXAK7Aq2JPeRoQlSQ+RgMc5hA4FU4v
	 C+ba7WscGCXE7W4vGixzGBKaKiPYyzMgMr3fjMLxHlfe0EZd586uz3VBojAngYHjIui3Z
	 rT1xkn4cJwXiynIqzXVm8VHHoJ0HluAvhoLAoOh3zc9huYynNBdZC2w+K4APG5E9MsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5AKtPls;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E06A606A320;
	Wed, 16 Dec 2026 16:34:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=k5AKtPls
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 931AD1F01562;
	Wed, 16 Dec 2026 16:34:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438876;
	bh=m3uasSzCnwVjOxfnFlOvmYeoz0TRjxfHWUfxKD9gGo4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=k5AKtPlsrIL+0LDxUOJgBd54q290xljRWqKj1H3xV4RPeW+oo9rm0JprEFF/cUqpZ
	 I5qJpZeSWh7N2mc8ZIrVi4jdvOoxL+28tYdbtyahV1fUoT1mlPcbbscIljyqIWzHqR
	 tI7jh1AA/jiqRj+hLoRygCKrFhFmSWJUFGBZCU4g=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Haocheng Yu <l1za0.sec@gmail.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 6.18 498/986] gpio: cdev: fix memory leak in lineinfo_changed_notify
Date: Wed, 16 Dec 2026 15:45:57 +0100
Message-ID: <20261216145340.956442516@linuxfoundation.org>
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

From: Haocheng Yu <l1za0.sec@gmail.com>

commit b7ec917b515d0d3cdafc248d7b823b408ee1181c upstream.

Commit 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to
user-space in error path") made gpio_desc_to_lineinfo() return an error
when the GPIO chip guard cannot be acquired, introducing a new error
path in lineinfo_changed_notify().

This error path can be reached when a watched line changes state while
its GPIO chip is being removed. The state-change path may decide to
emit a notification while the chip is still present, but before
gpio_desc_to_lineinfo() enters its own SRCU read-side critical section,
gpiochip_remove() may clear gdev->chip. The newly acquired chip guard
then observes a NULL chip and gpio_desc_to_lineinfo() returns -ENODEV.
Driver unbind, hot-unplug, or device-tree overlay removal can create
this race with line request, release, or configuration changes.

At this point lineinfo_changed_notify() drops the file reference and
returns, but it neither frees the newly allocated notification context
nor queues the work that normally takes ownership of and frees it.

Free the context before returning to avoid leaking it whenever the race
is hit.

Fixes: 1feb5d39b05a ("gpio: cdev: fix kernel stack leak to user-space in error path")
Cc: stable@vger.kernel.org
Signed-off-by: Haocheng Yu <l1za0.sec@gmail.com>
Link: https://patch.msgid.link/20261126124751.3184158-1-l1za0.sec@gmail.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpio/gpiolib-cdev.c |    1 +
 1 file changed, 1 insertion(+)

--- a/drivers/gpio/gpiolib-cdev.c
+++ b/drivers/gpio/gpiolib-cdev.c
@@ -2660,6 +2660,7 @@ static int lineinfo_changed_notify(struc
 	ret = gpio_desc_to_lineinfo(desc, &ctx->chg.info, true);
 	if (ret) {
 		fput(fp);
+		kfree(ctx);
 		return NOTIFY_DONE;
 	}
 


