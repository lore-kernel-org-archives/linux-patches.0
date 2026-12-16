Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439767;
	b=hm3aLmDhzdkjnwaupN8x8YJjSyYjlLoR8uWk9O5Hf1HfzBPqbYFTGdmzSVDi3NuBIk1v
	 g5vkuTqPJRxYzyWTEa5gKyCoXKSzwzFUsVuJgWgWTHV8kfoz7NxUNr8wX9IjA+Cvc8ZVG
	 rC4xKs/BP+LfNrxGXISziJJ1kHqwCBldidm4tZ0oGHZt3kS4v8CXI6E1otCLwwnFXqbVd
	 IcQdMigHOJ5T4qKRJCC2NUUOieevRz7aNklRvfkuGi3mMnaVkPrKzOaleC20OZGsyVC1p
	 o540XJgYqlgpzQfEI3Fh+PmFhc8QSO4uAKrhicL5O0Su9s2nme5JgfkIaj7WuyJGjng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439767;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CmN+m/2bchmvCY7eMpty7SJ+EUvIEOk2N/vwprzKuK4=;
	b=aJIXWkoNAzUL4sf174cdW398X4CeqI4230JLkQs/C7WRJyQ7p9adAcpIWRxvV/UY3YzL
	 UTJboisbiv+uHBXiCro235UPZ2bL3BcuNNcBovLe93glzUB5JoWvdRuSaEaBtB0EmHgvZ
	 S8DQXq9AFrDBGPi4F58aaQbDGZ51/i9vBAm0rBt7GvdPU1RRTB4aiNeBhBCnyIG4GEDGI
	 +pVxqSSiWHyZ9UlIB4j+3t8/XqYZaHGtmnFXqD540OMvAXgf5UtWgM0smchBhs4r4/kkd
	 9w4J3wcZ/7ZUXgjVrJEsgtL2mE0KyVsU3zs3bVNkgiF3ScxohhPsIEVPST7Ix141Xog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PcK28xM3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78B28606A31D;
	Wed, 16 Dec 2026 16:49:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=PcK28xM3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9656E1F00936;
	Wed, 16 Dec 2026 16:49:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439767;
	bh=CmN+m/2bchmvCY7eMpty7SJ+EUvIEOk2N/vwprzKuK4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PcK28xM36Y0kGx3KtGizZ4kOO93N2lmDp/PbYMaMRkeBIMokP9ky8zbFXZFw0n4t+
	 0WtyHDZUPL3ApSj1lgj/Moqspl7uNsZpOuS7RP9OxnpIfUoLaE6FgZ+3aRRHpiWIZi
	 EvfwWT/ppU74YGtXEZZfyXBsskJkKijY80c2R6yM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	James Buck <jbuck2005+linux@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 815/986] watchdog: sbsa_gwdt: restore WOR on resume
Date: Wed, 16 Dec 2026 15:51:14 +0100
Message-ID: <20261216145348.457930476@linuxfoundation.org>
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
@@ -412,11 +412,18 @@ static int __maybe_unused sbsa_gwdt_susp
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
 


