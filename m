Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385448;
	b=1UTwi/BmkrwInfLZfhlPRi6fTMXyUPhPg0/N4Cwv0gakwgaNbLGGt6wOgupI7+V1pU3E
	 luFUXRjjJOSohhstuJEWXXFlW9+ohoZPIkSD95zGN4ozzKgx1sPogqPJqpP+SuNR+cMUT
	 +FBQwqavi/Cjs/mAW4ru8mJEC8OqrLNtI8ZVGtqaShWLEILTA9X0OAIMLsskL4C2ngnpB
	 HDZQq5nb2ZqoSXq8640daMUxIOolEPe6C6KzVTXTRkxqdo/G5TnYmWTOdoGPRW/anmXnt
	 1Zly4GNv4vSUF0OzsEez9Vu2szOVj64icXUrJfGeykBRvrbgaYUYDDKmtryfvkgIwHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385448;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O5BbvlODKCkwNJqQRfuf/fOSmKtEq7TIlzw3IKArqlw=;
	b=B9R4eOFoOrVq45+QOhy+vYrNy67YdgqV0eaf341vQxIBElupiuGyi/TK72A3TU4+qTa9
	 P8WH8yFnlAV3pB0B2UQ9wf3F2SYjMl8QcmdNtCoOq1S6MH7uoW9bzEnjnoFLAi39J4tWu
	 L3VnuYbgth/+q7VKnb3Zmr+vIiY92nkv+iYxGuZGRkfosISmaROc2Ypurc1YIoZni2DFf
	 gpN1otEO65RL9DtxgFWRB01f3fTa0w7l0LU95uIUNohxg5VqIzCtX67xkpLCGFpVyRyyX
	 P+RCkTrRBVE23dCMrjNDyQX6vKNWcPBkPFrnDfgMt8/JF0jJF+ZyXJpqq6mORp4tmAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o+DmqlI3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B39D606A322;
	Fri,  4 Dec 2026 11:57:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=o+DmqlI3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8363E1F000C2;
	Fri,  4 Dec 2026 11:57:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385448;
	bh=O5BbvlODKCkwNJqQRfuf/fOSmKtEq7TIlzw3IKArqlw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=o+DmqlI3uMHFAW3vyIyYlopfnB0HMecB4iWazhFOgVUrXWcFBf/NEvgcNr2ngzA3a
	 B01NsVI9atAEEd48Xidq+HybOyRTS/dPxJQ66vfYzQ7ooWY3fshjbINuvqVAK7ylLn
	 T5N9gxXYqH9l18agQxcRqdyPbuuDaWgx0K1MmFiA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 0561/1167] hwmon: (max31760) Leave standby mode at probe
Date: Fri,  4 Dec 2026 18:59:48 +0900
Message-ID: <20261204100716.662758577@linuxfoundation.org>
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

From: Stanislav Aleksandrov <lightofmysoul@gmail.com>

commit 95bddc5252a4c0a2ed9d62e7e53a3461265d9603 upstream.

The driver never clears the standby bit (CR2_STBY) during probe.
While max31760_resume() clears this bit on resume, probe only
configured CR2_ALERTS.

If the chip was left in standby (for example, by boot firmware or a
previously running OS before a warm reboot), it remains in standby:
temperature sensing, fan speed counting, and PWM output are halted.
This occurs on the Samsung Galaxy XR, where the bootloader places the
chip in standby during boot.

Clear CR2_STBY alongside setting CR2_ALERTS in probe.

Fixes: 38b04ad02d0d ("drivers: hwmon: Add max31760 fan speed controller driver")
Cc: stable@vger.kernel.org
Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
Link: https://patch.msgid.link/20261108-max31760-fixes-v1-2-a61450463059@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/max31760.c |    5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/max31760.c
+++ b/drivers/hwmon/max31760.c
@@ -533,8 +533,9 @@ static int max31760_probe(struct i2c_cli
 
 	dev_set_drvdata(dev, state);
 
-	/* Set alert output to comparator mode */
-	ret = regmap_set_bits(state->regmap, REG_CR2, CR2_ALERTS);
+	/* Leave standby mode, set alert output to comparator mode */
+	ret = regmap_update_bits(state->regmap, REG_CR2, CR2_STBY | CR2_ALERTS,
+				 CR2_ALERTS);
 	if (ret)
 		return dev_err_probe(dev, ret, "cannot write register\n");
 


