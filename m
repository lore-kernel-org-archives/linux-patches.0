Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385433;
	b=XdkisLNQlW5sJJ+qJOMxctoy7iU4MErfTkLZE2Kvs5VqHVtJ6r6jqHip0F6luJXzK1/8
	 bI6iFg4TC7UlRNVvNy3Q0tcfFB8HgJti4LcocuN3GI5QzKAQmK+9QqbUk11+ve58JKrMB
	 ASNd9gJkAmUkIzy6jWjBYgbQf+R14wtRpHITiE1I4wSgqy0icW1N+p9G0nbwoXcJufIDj
	 dxk9LOi84RjSIt2IaDWy0E2JS/F022q/MrsNXL6/i1eD2e6j94Hu9wTfKitAEFwhKJ05B
	 CD1/8Z7jIstEkIV4NcJFHFXH5LLwYQWik2x5VfO48gBLjFqK5INZXKAG5fiLIT4pRTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385433;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=vhuw9M3Io026+9y5QM3KpALf70wX7GQ1QhE8/wBeUxg=;
	b=01h+5A4dQHDrQB335+GbfPGslpKAbAJ4PRFKM2RPcWIlp6jR7yljyf+UTFD38z3C5vps
	 4EguFVWuarLIZdQIeMJ8tc0GlgGAOzMZXJaXuT2Md2YakR/1TpGvMl+BucI8pZQvtKsBG
	 QFwWKKJEoVa8u7Kqwe4nAM3QRW58RBtJ58QZjO+24BxTeQlBLVM/FHZGwEZUI5+4MxB2o
	 3pBXep9tJkZ8emyamU1JUsIf0C1aPRJKi8rBVY+xI7tWOAAKTveuMfRWLrld4/PnEo3Uk
	 r5Yv955fa0qofXF17NJhmuYnly23fIclfPgVzndZXiWeEQKD/39u/BagpabdQmzWu0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aUWYBSns;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B8E9606A337;
	Fri,  4 Dec 2026 11:57:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=aUWYBSns
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 72E791F000CE;
	Fri,  4 Dec 2026 11:57:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385432;
	bh=vhuw9M3Io026+9y5QM3KpALf70wX7GQ1QhE8/wBeUxg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aUWYBSnsLPi3nvgHeZUmLaems41emj/YToeW76kyNcYVeq5J+1TjvtIIoyk5iVmxb
	 B+uCGOKx/7NWtyjng1h2YhYPHrrxVYtwjcHcTo7oSndAMkAAkanec7LwZjj46BFvGL
	 1C+M8GY0Ou7n3WqFF4anDX/on3d40Xh2AeDLhIAQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 0556/1167] hwmon: (aht10) Fix update_interval overflow on 64-bit
Date: Fri,  4 Dec 2026 18:59:43 +0900
Message-ID: <20261204100716.534779320@linuxfoundation.org>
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

From: Rupesh Majhi <zoone.rupert@gmail.com>

commit b5c5b67e02406fb48acf57cf2c30a570230fd6aa upstream.

On 64-bit, update_interval writes are clamped to LONG_MAX ms, but
ms_to_ktime() overflows above 9223372036854 ms and the interval wraps.
LONG_MAX becomes -1 ms, so every read starts a new measurement and
update_interval reads back -1.

Clamp to INT_MAX like sht4x, so the limit is the same on all platforms.

Fixes: 8c78f0dee437 ("hwmon: Add AHT10 Temperature and Humidity Sensor Driver")
Cc: stable@vger.kernel.org
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
Link: https://patch.msgid.link/20261108172651.220121-1-zoone.rupert@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/aht10.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/hwmon/aht10.c
+++ b/drivers/hwmon/aht10.c
@@ -229,7 +229,7 @@ static int aht10_read_values(struct aht1
 static ssize_t aht10_interval_write(struct aht10_data *data,
 				    long val)
 {
-	data->min_poll_interval = ms_to_ktime(clamp_val(val, 2000, LONG_MAX));
+	data->min_poll_interval = ms_to_ktime(clamp_val(val, 2000, INT_MAX));
 	return 0;
 }
 


