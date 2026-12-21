Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869440;
	b=QvSRr/ONQN3cAdPgkPiLdabDYvnw9VUMIJIrs0KLlz54+8JdDIw9wnpoVQEtL/cCQUA+
	 NOII9jLvKfmdKmSjCVszSYfLTH5k/QJJ+pZWotVbPBTQyvmawnqxDr3NO9mGlrVK8oVJE
	 vobwz1ognLVHpBTBdMLJXQ1UjEqA6ssiSfE9RrEuYvFfutjw+P54B/c4QTKPbAVDO4w3q
	 QeroZagAsiuS1eHV/p614s6Jj1qJnZRjZbjZv4WIvHBiJwrLxkr+s7SnD93gON1wZE/oU
	 E6jSnt0sgBmhAkbAHtQXn/nfl6leaKH3s1bucJKcMVeD9tJ/tZ0FTd9zI8Z351IRo/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869440;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eGnCA5E/glhOoCBfJZXaxcookVHgZPmth1MLhVxzB0E=;
	b=EtBPyRGcnLJj9M9tk2qTX9jjYN/1oMDLNGjgERyrOQJvoHNGXFbsVALUzxgCiQBqnoKc
	 d35L5UYIjZQwvZJb1DahauEojhxMry7GK2aDvBdaJphuM09QFA/72DmSluD5/HuCiB3sf
	 ekUoawpDn1dgXy6LmLZ4h/h/TGkcS/KC2ROfZlWfKs5oqYwGZsSLDbp9PF1+UqQ+7n2No
	 6At3MnX3Z1IMisdwOZAilKRwssx0RQGdACDWMAXHSz48YESKVqJz5ilFhIsdCLhABMsl3
	 2/xT6xPaDZKysKfDRMwcMoj/OdYZu+oHnLU+q/hHgc80uUhvTdPcUF7wRUEgvCF03Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nPXR3yZr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E4F0606A33E;
	Mon, 21 Dec 2026 16:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nPXR3yZr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E32901F000E4;
	Mon, 21 Dec 2026 16:10:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869440;
	bh=eGnCA5E/glhOoCBfJZXaxcookVHgZPmth1MLhVxzB0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nPXR3yZrrXlSwNRp9/J0QflclY6q/gaZAddHp7stmKoO5GGNxm30Oigs4r7lrPCXm
	 sKe8NLuXmSDxf6Pr6lIS76SFx8hbkJcVEZfxaZNTZth9mrUB1Of/khw9pZj4hsoNwn
	 IFbpyTwyPnFuMhMXWN3yKaFlbV+zSSqG7qsdE5aY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.18 038/336] hwmon: (lm93) fix out-of-bounds read of lm93_interval_map
Date: Mon, 21 Dec 2026 16:49:39 +0100
Message-ID: <20261221155104.210817156@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Ayush Kumar <ayushkumar2.0ds@gmail.com>

commit 06a514a3a8002195be545e99c5b9e9208a955e3e upstream.

LM93_INTERVAL_FROM_REG() indexes lm93_interval_map[], which has 10
entries, with a 4-bit field of the PROCHOT interval register. A value
of 10 to 15 reads past the table, and prochot1_interval and
prochot2_interval report whatever follows it in kernel memory:

  UBSAN: array-index-out-of-bounds in drivers/hwmon/lm93.c:706:26
  index 11 is out of range for type 'int [10]'

With the register at 0xfb the two files read 1685091679 and 7105653.

Report the longest interval for the values the table does not cover.

Found by running the driver against random register contents with
UBSAN enabled, and checked with the register set to 0xfb: 37200 for
both, and no UBSAN report.

Tested on Linux 6.8 with a simulated chip only, not on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: e46957edfb85 ("hwmon: Add LM93 support")
Cc: stable@vger.kernel.org
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
Link: https://patch.msgid.link/20261211202757.72180-1-ayushkumar2.0ds@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/lm93.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/hwmon/lm93.c
+++ b/drivers/hwmon/lm93.c
@@ -703,7 +703,8 @@ static int lm93_interval_map[10] = {
 
 static int LM93_INTERVAL_FROM_REG(u8 reg)
 {
-	return lm93_interval_map[reg & 0x0f];
+	return lm93_interval_map[min_t(u8, reg & 0x0f,
+				       ARRAY_SIZE(lm93_interval_map) - 1)];
 }
 
 /* round up to nearest match */


