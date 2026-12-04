Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385713;
	b=zrJ7Awq8G0nKlYZM45j+cfZqnW2lU1jdoc81Tc7fBz6sww/2959jDwwqFaCgkhSpP0cP
	 mDglXE4EoPgtoO34FQox0pHrxFZ+Z+MfaqwIleqsbIZBfUwsRaAHVa3av6jeclSnLfuCm
	 wz9DRleXZA3OHZkf5s313lWPyHADKCrTFiu86yVbRLUKJnDqX8tsco/0fra7Wo0khQ9hn
	 caoJoLGtcDjpzBeZPGwybJ10k+J8DR5M2M/zZrwlEO4DXa9Z5dyfpjPvaGg2ig+O2gATZ
	 Q/PkoV0++0S38cBVpHHPKm0cU7jaAwmMEtxxXOR1XcLaEro3b3WaMrZQahn12AJfUrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qZWetLOGjjj5d6L5Rbl2GQaT0NgP9wKr7PjQYYOzcY0=;
	b=4HolSE1rcgXbMlYvsIuG+lFhrj+RbhH/qHRXbv9zIxv/f8eCrdghX/tijltc6iA/2ngm
	 sFlCKcFtqgTMtdNm4a6GbF1OIvTP0Lu9kXuhPZv0/easgrdZzqlQpQtOZRTimk+5cE9qj
	 4XqqcpYumdGN1LKPjP8o5/7cdEU/wXg6TjP5lGcUlGADAafU8zlAet4+maDrG3s/MXuFO
	 BNidgha/7EvJtqVKI+QkcHeBORuRr0pMcgWKWZnFy7XYH6KaPcJ1Yrj8qWySSvCBLuTgn
	 Xn6yHx/FXlKU7eWKjfy4o6ktZKZyeKtyz27tqu4UlCZI0lsoveNvulbaNm0UtOrFolg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="zWj+BH/y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B1B2606A322;
	Fri,  4 Dec 2026 12:01:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zWj+BH/y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BEADC1F000C2;
	Fri,  4 Dec 2026 12:01:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385713;
	bh=qZWetLOGjjj5d6L5Rbl2GQaT0NgP9wKr7PjQYYOzcY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zWj+BH/yXVLm2Im+TP1JjuClO50nZNKVSHCtVbIC2uvEvR3cOiOMy7xFG4zxRZOwt
	 wiF7/D/KZ7FpHGk+e0YF2qYvHt60osY3rTgkzoTggTMg6d+2wxpl9ldICGh991Ryh/
	 rNez0iRPkrH1CezqSA9yG818fJENV2JARWjU2Eio=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH 6.6 0662/1167] w1: ds2805: use the bus mutex to talk on the bus
Date: Fri,  4 Dec 2026 19:01:29 +0900
Message-ID: <20261204100719.300755313@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit a2e52ccce044e13d2695bb1bbdc07942727f28dd upstream.

Since commit b02f8bede217 ("W1: split master mutex to avoid deadlocks.")
the slave drivers serialise their accesses to the bus with bus_mutex.
This driver takes the mutex of the master in the callbacks of its eeprom
file instead.

That mutex is held while a slave which has disappeared from the bus is
removed, which waits for the sysfs callbacks of the slave to return.  A
callback which is waiting for the mutex at that moment never does: both
tasks are stuck, and with them the thread of the bus master.

Besides, it does not keep the other slave drivers off the bus, so that two
transactions can get mixed up on the wire.

Fixes: f6887531c0c6 ("drivers: w1: Add 1w slave driver for DS28E05 EEPROM")
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Link: https://patch.msgid.link/20261027-llm-char-misc-w1-v1-5-d2e6bfafb6a4@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/w1/slaves/w1_ds2805.c |    8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

--- a/drivers/w1/slaves/w1_ds2805.c
+++ b/drivers/w1/slaves/w1_ds2805.c
@@ -102,7 +102,7 @@ static ssize_t w1_f0d_read_bin(struct fi
 	if (count == 0)
 		return 0;
 
-	mutex_lock(&sl->master->mutex);
+	mutex_lock(&sl->master->bus_mutex);
 
 	/* read directly from the EEPROM in chunks of W1_F0D_READ_MAXLEN */
 	while (todo > 0) {
@@ -123,7 +123,7 @@ static ssize_t w1_f0d_read_bin(struct fi
 		off += W1_F0D_READ_MAXLEN;
 	}
 
-	mutex_unlock(&sl->master->mutex);
+	mutex_unlock(&sl->master->bus_mutex);
 
 	return count;
 }
@@ -211,7 +211,7 @@ static ssize_t w1_f0d_write_bin(struct f
 	if (count == 0)
 		return 0;
 
-	mutex_lock(&sl->master->mutex);
+	mutex_lock(&sl->master->bus_mutex);
 
 	/* Can only write data in blocks of the size of the scratchpad */
 	addr = off;
@@ -256,7 +256,7 @@ static ssize_t w1_f0d_write_bin(struct f
 	}
 
 out_up:
-	mutex_unlock(&sl->master->mutex);
+	mutex_unlock(&sl->master->bus_mutex);
 
 	return count;
 }


