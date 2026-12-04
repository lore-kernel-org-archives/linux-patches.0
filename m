Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388224;
	b=F+jcPzpCOCaNIjPaw9QK6M91fYdaQiqmavrKiuqcJnG3DLiSzVZvQVyhsRHVaJZbiPDy
	 Zw2UNGSukiq1AqJFY5RUHfe07VC7t6stgWfIywwpEJOhJTTgcks1wPSXNeBfRhUhN/EeH
	 EWItc9TLqnQA/R2JdwHzbcqkp5MCLaq4ROojlXWHUobl6CuXQkqm2p95TPI3xSQoZkiIE
	 cqZLcTVLKgQjqLgpxKVJP6pdElqLGin/Bdxw3GRaSOnKIjQaTLfXDgTyQ8Din8fU/SzbS
	 BB+zVTCuMEiezvNim9nFy1TXHY/4o8fS0cw+LOUQAi5RJ3t6/NbXIB4qZBHAwiNNpxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388224;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=stQXXsyvX2uFWX0RnXS8UnzepdtfT7qoD6wJvYq3Tyo=;
	b=dxkmUPkSwVC5a87C/olXOFocT+dJL2ocyoiBaSfGZEaOy/oYz6tDpSnDhDnDEAp5VKFu
	 qFjnt/C82DM7Byke2uEHtCLkMHAlS7ZdVsZq+zUBI4UIORGAu9AWnZsvjZgFOqVHweFOX
	 JIzY6R4X+WXDlWbVenLcwIlsfDkAk/a1q7k2YZK2pj7nIqFWWZx1dxQRgLxzMiU5/OZWS
	 kgstLsNwc2aScg8s5zlcobjW/SN508piAQ5llUnKzE36KiVC/tZJWmNerzzqCZDgCNF/i
	 hlZ6/wQ6kxjpzZnK0v4PbNJeZYwW1lENrriEm+IkkNA4Oezf+cNqXAMhXE9qm4Go+pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CmmZV4Ss;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6ADF606A322;
	Fri,  4 Dec 2026 12:43:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CmmZV4Ss
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A72F1F000CE;
	Fri,  4 Dec 2026 12:43:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388224;
	bh=stQXXsyvX2uFWX0RnXS8UnzepdtfT7qoD6wJvYq3Tyo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CmmZV4SsoVUA2ezJS1ov8ZK3Pjume+x+86jLUYi/vxuL0rpFynFxale+R2YhUmkqp
	 Rjd7PmeHXld8UUDnBlKVKXGxgbljmAq2k24a9rAMH81bfHAqeYQQQCkIwVZ7KoLAvO
	 czg8TguCS92lPd7UxyQbQOtV/LRK30ysKZ/S9WbI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 0531/1059] hwmon: (max31760) Fix the local temperature limit registers
Date: Fri,  4 Dec 2026 19:01:02 +0900
Message-ID: <20261204100657.970935167@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Stanislav Aleksandrov <lightofmysoul@gmail.com>

commit 028ed93145d9be88eee670088ef13482b5d36c1a upstream.

temp2_max and temp2_crit use each other's registers, so reading them
shows the local limits swapped and writing temp2_max changes the
overtemperature (SHDN) threshold.

Use the high limit (0x0C) for temp2_max and the overtemperature limit
(0x08) for temp2_crit.

Fixes: 38b04ad02d0d ("drivers: hwmon: Add max31760 fan speed controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Link: https://patch.msgid.link/20261108-max31760-fixes-v1-1-a61450463059@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/max31760.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/hwmon/max31760.c b/drivers/hwmon/max31760.c
index d88c1eff9146..c16066f72c86 100644
--- a/drivers/hwmon/max31760.c
+++ b/drivers/hwmon/max31760.c
@@ -27,8 +27,8 @@
 
 #define REG_TACH(ch)		(0x52 + (ch) * 2)
 #define REG_TEMP_INPUT(ch)	(0x56 + (ch) * 2)
-#define REG_TEMP_MAX(ch)	(0x06 + (ch) * 2)
-#define REG_TEMP_CRIT(ch)	(0x0A + (ch) * 2)
+#define REG_TEMP_MAX(ch)	((ch) ? 0x0C : 0x06)
+#define REG_TEMP_CRIT(ch)	((ch) ? 0x08 : 0x0A)
 
 #define TEMP11_FROM_REG(reg)	((reg) / 32 * 125)
 #define TEMP11_TO_REG(val)	(DIV_ROUND_CLOSEST(clamp_val((val), -128000, \
-- 
2.56.1



