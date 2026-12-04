Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388217;
	b=Fpl1xrqlrdWAL6Qk6FOl35pDV2Y2zCXauhqNFMIM+Z94byw5HC6N+iskzlW9fb00u5GF
	 pzB/fyWvwmPXWj+Ecr2cBUc76mjPP1Xb+BQGxCM7vMyGzU32IPYxjoV8jTFHGkSnGY+29
	 t4QajZKRu2/saYpv2uS/nlznXoNPUi94/zOlM8LkyPmdcC9JTgTAwhxbrXdNfKcFG+kRU
	 Qz6s0JtjCkIP7Pt4lWmvLGVrg29n27qt8RpjBJm0CBKjMa5FN0uGMt9TUFOofefy1Czz3
	 ivnMc4A55iES3hHvHg6umYar2vda/l95MQVmXKLlKNDtZE2IZxbsDLVBV2R4qaZ1dfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388217;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jI8U1wNahaGwCLxIfzs/u1hrrVkyJMfCnE8P+ooFlw8=;
	b=1YbW/QT2Hk7imOo7eoUDvviynsAlPGZgA9LxxN5xoY6YJ5K9U3YdHGbASXqW7aGuHHnb
	 0MSB/Oz9Cs5eiILmWbnmJQMuMR+XEJP69WhUm93SVaHF0DJoHO1l1Klu4o1GzcD+e81yQ
	 KPUH4YljT7H6U3yKLQg7C7gfAD9LXdHRug9d5Aip2J7YYzTLvhqoJUpCwYjup8tUPFRwM
	 j16GbtYb2V+tlZ4t3dpVWrAV5M2Ml6bw4q/voXtGLU7P1SsFaFuoj/NYx+sRmqRH2jn5Y
	 KQ8PAJr072vo2FqkRtBBzfJjtAeVJr+5Xwks03mVLlAOjBvuZO406XcsPeL3P7umkJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hevr4rAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A42AB606A322;
	Fri,  4 Dec 2026 12:43:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=hevr4rAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1BEE71F000CE;
	Fri,  4 Dec 2026 12:43:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388217;
	bh=jI8U1wNahaGwCLxIfzs/u1hrrVkyJMfCnE8P+ooFlw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hevr4rAMXUvxPqx3TU2hcDtfYPRDP3GC2/pH/xZcTRpu+iU98I3HrYA9QQ9IQsNol
	 1BbKWBGyvV7X1EvjcHE+b9aYYyhSvrc4a9LvRmddP13Ec2u9hGjDKWtOELU1H8hLwv
	 vXRNTzLbqq6pq02HcHX7VMbJ1ru/nQBHPnJZf2QU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.1 0528/1059] hwmon: (aht10) Fix update_interval overflow on 64-bit
Date: Fri,  4 Dec 2026 19:00:59 +0900
Message-ID: <20261204100657.898639722@linuxfoundation.org>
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
@@ -182,7 +182,7 @@ static int aht10_read_values(struct aht1
 static ssize_t aht10_interval_write(struct aht10_data *data,
 				    long val)
 {
-	data->min_poll_interval = ms_to_ktime(clamp_val(val, 2000, LONG_MAX));
+	data->min_poll_interval = ms_to_ktime(clamp_val(val, 2000, INT_MAX));
 	return 0;
 }
 


