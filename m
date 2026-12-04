Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381637;
	b=yacMqHj5XvokTfAcmUjtxiF3uU778qX6FWQY9Fdl5/W5MTKeAGkvjOH2vBFskl6neTGh
	 r/wetXpa7C44bU7dc+phQY/6/1PI1YH0pf5shHhDOJPytWO1ze23luxUo1bINUKfvz8PN
	 jETWd1iz3sE03nQKoXfBJdDYTFaEcWzpfF9DyPqMPHXijS641BSdrkFSEfiNuGPI7lUsR
	 hlXgWrdWv302jBJVd/0pXHe/RrS/XblNV7oV2GcfL2RvL6r6pBrtpEbDHzQTyQeE6K42r
	 OowDmqt5gunBHUOQlHRkMaaD0F4+EvVh9wqS1dcn+xuOiTiPHh/8C2QLEgQ2WXt5tew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JDok90U+8E8WaE7vMR04cYUtvjbh/VV3mJTEQihzFj4=;
	b=X5T3MMky55NtEg/NQX9f/1MQmHzwmDiI4OA0+zulTs/CerO0x0Lk9A0HggA1DCNPW+tV
	 hzD3VYfJfnToJyPhkrFWHcvHDv74Gp7x8O+qrRO8vG3wBJHMnY6v6+OnFotHlA8g9t/eZ
	 VUtfiwWbPs6Hac2563hQLDde7S2I51RrK1UJ8Hqu9crWoW8DoAhSlSxpxwTlHbS8fTV7D
	 pUAIURwwAUH8lMR2qWEb+2n7l1I4bGeSpVhMLNyDmnEvEg5an5vggRleboGITtnb1lrIy
	 rsgr9Jgpdik8LvI1JnCr0nCH7Gk2WDcKz4A1oG49S7bQae+o4wn67tBJMbpH5vDGylA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O14DWGBm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A396606A335;
	Fri,  4 Dec 2026 10:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=O14DWGBm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB5DA1F000CE;
	Fri,  4 Dec 2026 10:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381637;
	bh=JDok90U+8E8WaE7vMR04cYUtvjbh/VV3mJTEQihzFj4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=O14DWGBmdaYith/4w9Gaty2s8hxbc+cB+y9ogwaS3rFswOy1zzdMLayhEKAYowOs8
	 FRphqTnDc+pGWWWsInIFjQepeRIMoNoM645fG6FTZ7u29aknkAL9WzZ3QNC3Rra65S
	 S7ooWlkBZPOtTJ/7iKh1ebAz6Z4JbWe6ABavnyAg=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>,
	Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 110/703] iio: inv_sensors: fix estimated value larger than interrupt timestamp
Date: Fri,  4 Dec 2026 19:00:09 +0900
Message-ID: <20261204100630.732453057@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>

[ Upstream commit b1c3c51b0916f7d1b2dceffc0e48abe185958825 ]

When interrupt timestamp interval is not valid, we use an estimated value
that can in rare case be bigger than the interrupt timestamp. This is
obviously wrong, so better use interrupt timestamp in this case.

Fixes: 8f4b627656fa ("iio: inv_sensors: better timestamp alignment when using watermark")
Cc: stable@vger.kernel.org
Signed-off-by: Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 .../iio/common/inv_sensors/inv_sensors_timestamp.c    | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c b/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
index c6699fc9248ae..9040da80f0c73 100644
--- a/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
+++ b/drivers/iio/common/inv_sensors/inv_sensors_timestamp.c
@@ -172,11 +172,16 @@ void inv_sensors_timestamp_interrupt(struct inv_sensors_timestamp *ts,
 		valid = inv_validate_period(ts, period);
 	}
 
-	/* if interrupt interval is valid, sync with interrupt timestamp */
+	/*
+	 * If interrupt interval is valid, sync with interrupt timestamp.
+	 * Otherwise, use estimated value while ensuring interrupt timestamp
+	 * remains the maximum possible value.
+	 */
+	period = inv_align_timestamp_it(ts, sample_nb);
 	if (valid)
-		ts->period = inv_align_timestamp_it(ts, sample_nb);
+		ts->period = period;
 	else
-		ts->period = ts->mult * ts->chip_period.val;
+		ts->period = min(ts->mult * ts->chip_period.val, period);
 }
 EXPORT_SYMBOL_NS_GPL(inv_sensors_timestamp_interrupt, "IIO_INV_SENSORS_TIMESTAMP");
 
-- 
2.53.0



