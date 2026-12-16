Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436173;
	b=BJQtEqUKG1KD9WC9e6XhopHnnJlEOITqjFqAiPybtZQYZkSGSEeWNLFVFNXjmzyXp87R
	 LUWpEsdidjSudI/iKZZdmkxFkT3RgbyWcN+A73bsqYa+t74TJeNEs/lZgIilqDG1xHXcv
	 xuEegKKQ0ZlARbO2dtkmwSzY2gr/fMMr9I/LWx/ZuF/K/5pfVWNKzF9pMdE7sMWnVkb+1
	 LTc56R0oBQMF/h9+ruAODHPhzN9v/LQcpm4RmD9ZVdAS1Wn0u2zSk6Pr6DY7quYW6Gspu
	 uRvPdKScBwNAm7GpAQNAwEW03bUq/MgDyySOnFMcKzq/xVx0BpfPvXBLwc2gvHZSJ5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436173;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5iUjHbCZ/gPrETwsYJ7I5IzbKRYxdM9rVG/ntL3y3zU=;
	b=IVKkv62gLohfro1VNajJt/Qa9fScJ3lk/30FBVzyUFCDXqRCojvyKR3e/3G/NLI9D41p
	 PsIxJIRtVzWaFlh5Y1I+QqzL4UWR6O3Hv1RHaA2SeB0WdglYmIYxfUf8rvnIeHkG+V2j1
	 bn3ZCW6JM1RL2v0l08r2Y4vXLMqGrCdUFytErx3KWfRZahKMFQ9gw1YguyPfTskcl1tfn
	 qO3JPWV6id+fGMZWvHJ4Q7HGSQ3gqkxFqKG7A/cDUvSsg+7zvvR6zj22Pzv42rXQJWRS5
	 ACXMGO23UCUlVOdoEnuO8i4pYubsLv8BNNEViqU2KpN5v5Y5blv6I1NOZivXunZ8k5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tjn8ZBex;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2415606A680;
	Wed, 16 Dec 2026 15:49:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Tjn8ZBex
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0B4111F01568;
	Wed, 16 Dec 2026 15:49:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436173;
	bh=5iUjHbCZ/gPrETwsYJ7I5IzbKRYxdM9rVG/ntL3y3zU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Tjn8ZBexZZNwyvmKg6WAwj9uz1GQ7B8qbNP32KJkbLO6jd2gy/0gwooureMpYy0Th
	 h1P3hMvbE8zyPD+n8IpiQ9blEoU9kQroGPd1fqRENjAz6TpQbKo19CDxnYi+g47MYw
	 q+m80Zu2y5GMN5egJ8Nx3M4Ck1ZVUJrrLlf8uUTw=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Buck <jbuck2005+linux@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 7.3 0961/1124] watchdog: sbsa_gwdt: restore WOR on resume
Date: Wed, 16 Dec 2026 15:51:42 +0100
Message-ID: <20261216145406.889100848@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: James Buck <jbuck2005+linux@gmail.com>

commit 2c79eb9cc6b64bf7085c59290037adbc90336f94 upstream.

The driver programs the watchdog offset register (WOR) at probe and
when the timeout changes, and only toggles WCS.EN across system sleep.
It assumes that WOR keeps its value while the system is suspended.

The SBSA does not require firmware to preserve WOR across a system
suspend, and the firmware on the Orange Pi 6 (CIX Sky1, ACPI) does not:
after resuming from deep suspend (S3), both WCS and WOR read back as 0.
The watchdog is disabled at that point, so nothing happens until it is
next enabled. When systemd then opens /dev/watchdog to arm it for the
reboot, sbsa_gwdt_start() sets WCS.EN with WOR = 0, the watchdog
expires immediately and resets the system before the kernel has shut
down its devices. On this board that happens about 0.2 s after
reboot.target is reached, and the NVMe drive records an unsafe
shutdown for every reboot that follows a suspend.

Program WOR from the current timeout at resume, before the watchdog
can be enabled again. Writing WOR also refreshes the watchdog, so this
is safe whether or not it is running.

Tested on an Orange Pi 6 with firmware dated 2026-11-18: three cycles
of two deep suspends followed by a warm reboot. Before this change the
board was reset 0.2 s after reboot.target; with it, every reboot shuts
the NVMe drive down and restarts normally, and the drive's unsafe
shutdown count stays the same.

Fixes: 57d2caaabfc7 ("Watchdog: introduce ARM SBSA watchdog driver")
Cc: stable@vger.kernel.org
Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
Link: https://patch.msgid.link/20261208-sbsa-wor2-v1-1-d286d54fadd6@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/watchdog/sbsa_gwdt.c |    9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

--- a/drivers/watchdog/sbsa_gwdt.c
+++ b/drivers/watchdog/sbsa_gwdt.c
@@ -411,11 +411,18 @@ static int __maybe_unused sbsa_gwdt_susp
 	return 0;
 }
 
-/* Enable watchdog if necessary */
+/* Restore the timeout and enable watchdog if necessary */
 static int __maybe_unused sbsa_gwdt_resume(struct device *dev)
 {
 	struct sbsa_gwdt *gwdt = dev_get_drvdata(dev);
 
+	/*
+	 * Firmware is not required to preserve WOR across system sleep, and
+	 * some clear it. Enabling the watchdog with WOR = 0 makes it expire
+	 * at once, so program it again before it can be enabled.
+	 */
+	sbsa_gwdt_set_timeout(&gwdt->wdd, gwdt->wdd.timeout);
+
 	if (watchdog_hw_running(&gwdt->wdd))
 		sbsa_gwdt_start(&gwdt->wdd);
 


