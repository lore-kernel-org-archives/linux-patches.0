Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388432;
	b=NfZVaE5HttYzoAr8z9+7TdWp+zUwrGNt5YggMWZymlaHkAAKwWTSrnM1r778t6+/2G1A
	 lTMwSuNQLlKLGaHcvdEEHZfQz+VPncROAF3rpcBLyuP6nsGmKxZX/42bZe5CRulxQVoAn
	 G4A2wB0RH3FKDwFq0GIWtTlsSuG38/XkTDjBWXbz65yeRcjEUfpzEmPe87IJ3e3RUYjNZ
	 cmCzFwfgi+bLOb/qxXyTjxUQqB8UYQDjZGfNvB1JV9TbRvKnhbEjN3Bi+TILMRJTbq2dF
	 yChK2iEzIFi7YVjjr6CZ+5RMBuQZurPAoDTdQB/fHr+7aWijhzVTwWCBTLeiKH0qdfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388432;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O63INy4MsFgsR8EWY6cP6O7eW7mgUs0WvoRWcymxBwY=;
	b=zylKnPseYfR8xIoJx6WmoiTalH/eWTUkqiCx8tqJCTv0akWuF3XGy7A/Apqyz9GaGbfW
	 NBkVcbyEDBoSWSAJkI40ttqW0InLLJHMQRR5cxXZr7F3cNpCycbspehvvXt4fqdz1f03+
	 zFU8ekSOerkGok6J4+5AtYjSK0DeuAWuBU0eB4Q/vKVtY5hkcG4j6dm7cafewSkgNbm8b
	 jQuKsvJGEwQrLSkV7PwUVI3mgFsGqy4vcr96lBr5OIVgtqLQjT/hlkf8TtJ6P6BLqo9re
	 CBHkidOlDcVnHxK/SalU0IAx2hfiKT+OxqNg00lpIffr+Qtq1G9X5iZh9UUAHiUIqig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jt+uennB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA186606A334;
	Fri,  4 Dec 2026 12:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jt+uennB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 597CA1F00897;
	Fri,  4 Dec 2026 12:47:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388431;
	bh=O63INy4MsFgsR8EWY6cP6O7eW7mgUs0WvoRWcymxBwY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jt+uennBJNgSlPbtXZOOPZbPThiL2bXhKk/mmG/QNH7pyafBIjdHVCgZcZFZ2/BF/
	 oUKDAKhWdfbAZYHrWRx/lTiz1/23VtHapBOrZrxQ5HmhaADEtzzdMDWNbezK4Kr9Zm
	 LXWLDqf9Ux22geERBikQLFmaQAJZOtsK7sDj5+UE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH 6.1 0610/1059] w1: ds2805: use the bus mutex to talk on the bus
Date: Fri,  4 Dec 2026 19:02:21 +0900
Message-ID: <20261204100659.919823095@linuxfoundation.org>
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


