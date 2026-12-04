Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385445;
	b=4uh9KWtj36gn1VB2qIW1EfW7dA2Rl+WGSUmo8ASVUghPKM/kK5xftFRpLNxmedRLq4Ne
	 Ag7h2HGC/zJtJMSPR0qVxtYnGhtfbTBbvXJNpUetv5BE24M/K4RSmFLpLgeNk1UzNfbXD
	 q5RG0YHdXGS3yE34ITW55q4LlGsZ1QsiWxQ8b24KiHytTE1M9yH7EO48++tgSfEmIRNRe
	 N2N0FTUPXDvAOyxQF2iH22pLZhup41is29KJ5RI30GR1T2kzzpFpJQj2YWJSlMlTSNbwD
	 MtBxNSMfNpTSEFnQDxXHnqCAfy4uylJp7P50elJj4QSgsGdUOf/f6Zprus5kZ3aW/5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385445;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=FSV+NapLd564YKFOs1ZxARDGr3HXzWdRb1VSpAioJ2I=;
	b=QTNoFadG2VfCZlvQ0u5pXtdjgXw7xG5BpKLHi8sqlVForr6p3+8UKX1IYK1Bs+ATjcJZ
	 GFvCpkZBAVPc+sf7L3Myu3GDYf1YdV2ce7AboJT1QcZMP8TDlMH1xhf7YK0cdup1p2hqV
	 Ntcm8/Cwhcj8s015F6mFxE2A3dWQ24Em13iawq8cUJJBqDrAgA46WezgNNlLkc50/SlM+
	 ddiDTa4QjjYGXn0CsRob54YRR51Rp6tJvSUYW+7oZhNG0cfLADdtlgdG9JzXzgG+9wZ1A
	 lOezhckVp7hJyyELkjCiwAkrFhQ1CkSQO7UqDoKYb/LOdjPTQsKDxFMIlXnddcCUksQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d69VykVc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C64606A322;
	Fri,  4 Dec 2026 11:57:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=d69VykVc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFD6D1F000C2;
	Fri,  4 Dec 2026 11:57:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385445;
	bh=FSV+NapLd564YKFOs1ZxARDGr3HXzWdRb1VSpAioJ2I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=d69VykVc0zBa2gNDRw7kQU+hhx542svZj1zEOzZb7mqeoAb46qAvcGggELTVGmFTR
	 O21uN7GCDDeG1+O2tVHmySMQ2URn9kzfo8GQuOktrNxpc9679pqDPNqm2c40lQnUg9
	 Gs9OxRDKAZVmF2p3A44dvXsM0rT+Z2th+ZWFiH7I=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stanislav Aleksandrov <lightofmysoul@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 0560/1167] hwmon: (max31760) Fix the local temperature limit registers
Date: Fri,  4 Dec 2026 18:59:47 +0900
Message-ID: <20261204100716.637777933@linuxfoundation.org>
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
 drivers/hwmon/max31760.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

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


